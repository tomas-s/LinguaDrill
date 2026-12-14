# Design

## Context

`FlashProvider.getTimeline` (`LinguaDrillExtension/Provider.swift`) sa volá zvlášť pre každý umiestnený widget. Každé volanie zostaví položky od `Date.now` počnúc indexom `WidgetSettings.currentCardIndex` a ten potom vynuluje na 0. Appka index nuluje na štyroch miestach (`SettingsView`, `AddEditCardView`, `DeckDetailView`, `DeckListView`) a následne volá `WidgetCenter.shared.reloadAllTimelines()`. Zdieľaný stav je v `UserDefaults` App Group (`WidgetSettings`), dáta deckov v `decks.json` (`DeckStore`). Projekt nemá testovací target.

Požiadavky: `specs/widget-rotation`, `specs/widget-display`, `specs/card-management`.

## Goals / Non-Goals

**Goals:**
- Plán rotácie je čistá, deterministická funkcia (karty, seed, začiatok, interval, čas, plocha). Žiadny widget počas behu nič nezapisuje, takže viac inštancií sa nemôže pobiť o zdieľaný index.
- Logika rotácie mimo WidgetKitu v `Shared/`, aby sa dala otestovať samostatne.

**Non-Goals:**
- Nastavenie pre každý widget zvlášť (to prinesie `widget-color-styles` iba pre štýl).
- Pamätanie si pozície cyklu cez zmenu decku: pri zmene sa začína nový cyklus.

## Decisions

### 1. Stav rotácie: seed + začiatok
`WidgetSettings` dostane `rotationSeed: UInt64` (uložený ako String, `UserDefaults` nemá UInt64) a `rotationStart: Date`, plus `syncLockAndHome: Bool` (predvolene `true`; chýbajúci kľúč = `true`). `currentCardIndex` sa odstráni. Nová funkcia `WidgetSettings.startNewRotation()` nastaví náhodný seed a začiatok na `Date.now`. Volá sa všade tam, kde sa dnes nuluje index, a pri zmene intervalu. Ak seed ešte neexistuje (prvé spustenie po aktualizácii), widget ho nevytvára sám, ale použije seed 0 a začiatok = epoch referenčný dátum; appka pri prvom štarte zavolá `startNewRotation()`, ak stav chýba.

*Alternatíva:* uložiť celé zamiešané poradie do App Group. Zamietnuté: pri každom cykle by ho musel niekto prepisovať a widget extension nemá spoľahlivú chvíľu, kedy zapisovať.

### 2. Deterministický plán `RotationSchedule` v `Shared/Models`
- `slot = floor((now - start) / interval)`, `cyklus = slot / n`, `pozícia = slot % n`.
- Poradie cyklu k vznikne Fisher–Yates zamiešaním indexov `0..<n` s vlastným seedovaným generátorom (SplitMix64, seed odvodený zo `seed` a `k`). Systémový `SystemRandomNumberGenerator` sa seedovať nedá.
- **Hranica cyklov:** poradie cyklu k MUST spĺňať `p_k[0] != p_{k-1}[n-1]` (home) a `p_k[n/2] != p_{k-1}[n/2-1]` (lock pri vypnutej synchronizácii). Generuje sa do 16 pokusov s odvodeným seedom; ak žiadny nevyhovie, použije sa `p_{k-1}` posunuté o 1 (pre n ≥ 3 spĺňa obe podmienky). Pre n = 2 je jediné vyhovujúce poradie `p_{k-1}` (striedanie A B A B). Podmienky sa kontrolujú vždy, nezávisle od prepínača, aby prepnutie synchronizácie nezmenilo home plán.
- Keďže p_k závisí od p_{k-1}, poradia sa počítajú iteratívne od cyklu 0. Cena je O(počet slotov od začiatku), pri 1h intervale ~8 760 krokov za rok, čo je zanedbateľné. Začiatok sa navyše resetuje pri každej zmene decku.
- **Plochy:** home ukazuje `p_k[pozícia]`. Lock ukazuje to isté pri zapnutej synchronizácii, inak `p_k[(pozícia + n/2) % n]`. V rámci jedného poradia sú to rôzne indexy (n ≥ 2), takže lock a home sa nikdy nezhodujú; podmienka hranice cyklov zaručuje, že ani lock neopakuje kartu za sebou.

*Alternatíva:* dve nezávislé zamiešania pre lock a home. Zamietnuté: občas by ukázali tú istú kartu naraz.

### 3. Timeline
`getTimeline` určí plochu podľa `context.family` (`.accessoryRectangular` = lock, inak home). Prvá položka má dátum `now` s kartou aktuálneho slotu, ďalšie sú na hraniciach slotov `start + (slot+i) * interval`. Položiek je `min(n, 48)` a politika `.after(dátum poslednej)`. `getSnapshot` vráti kartu aktuálneho slotu.

### 4. UI prepínača
V `SettingsView` v sekcii „Widget“ pribudne `Toggle("Sync Lock & Home Screen", …)` pod „Interval“. Zmena uloží `syncLockAndHome` a zavolá `reloadAllTimelines()` bez `startNewRotation()`.

## Risks / Trade-offs

- [Pridanie viacerých kariet za sebou opakovane zamieša cyklus] → Akceptované; karty z rozbehnutého cyklu sa môžu ukázať skôr znova.
- [Reload od systému príde neskoro] → Widget ukazuje poslednú položku timeline, kým ho systém neobnoví; pri ďalšom obnovení sa dorovná na správny slot.
- [Zmena hodín v zariadení dozadu pred `start`] → Záporný čas sa ošetrí ako slot 0.
- [Bez automatických testov] → `RotationSchedule` je čistá funkcia v `Shared/`; overí sa skriptom cez `swiftc` (ako pri `warn-duplicate-phrase`) a manuálne v simulátore.

## Migration Plan

Kľúč `currentCardIndex` sa prestane čítať. Po aktualizácii appka pri štarte vytvorí stav rotácie, ak chýba, a obnoví widgety. Rollback: predošlá verzia znova číta `currentCardIndex` (chýbajúci = 0), takže nič nespadne.
