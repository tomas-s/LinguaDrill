# Design

## Context

`Card` (`Shared/Models/Card.swift`) je `Codable` so syntetizovaným kódovaním a decky sa ukladajú ako JSON v App Group (`DeckStore`, `decks.json`). Ak sa súbor nepodarí dekódovať, `DeckStore.load()` vráti prázdny zoznam, preto musí nová verzia bezpečne čítať staré dáta. Kartu pre widget počíta `CardTimeline` (`LinguaDrillExtension/Provider.swift`), ktorý už podľa režimu a slotu určí otázku, odpoveď a `isHidden`. Odkrytie spustí `RevealCardIntent` a reload timeline, takže entry sa po odkrytí počíta znova. Formulár `AddEditCardView` slúži pre pridanie z detailu decku aj pre quick add (`QuickAddCardView`). Import je v `SettingsView.handleImport` s privátnymi typmi `ImportedDeck` a `ImportedCard`. Projekt nemá testovací target.

Požiadavky: `specs/card-management`, `specs/deck-import`, `specs/widget-display`. Motivácia: `proposal.md`.

## Goals / Non-Goals

**Goals:**
- Žiadna migrácia uložených dát. Staré karty sa načítajú bez zmeny.
- Widget view nerozhoduje o skrývaní. Dostane sample, ktorý má zobraziť, alebo nič.

**Non-Goals:**
- Špeciálny zápis vo vete (napr. označenie slovíčka). Sample je obyčajný text.
- Úprava existujúcich kariet a zobrazenie sample inde ako na home screen widgetoch.

## Decisions

### 1. `sample: String?` bez vlastného dekódovania
`Card` dostane `var sample: String?` a `init(..., sample: String? = nil)`. Syntetizovaný `Decodable` pre voliteľné vlastnosti používa `decodeIfPresent`, takže uložené karty bez kľúča `sample` sa načítajú s `nil` a vlastný `init(from:)` netreba. Init orezá medzery a nové riadky na začiatku a na konci a prázdny výsledok uloží ako `nil`. Na sample sa nevolá `lowercasingFirstLetter()`. Pri `encode` sa `nil` nezapisuje, takže staršia verzia appky dáta stále prečíta.

*Alternatíva:* `sample: String` s prázdnym reťazcom ako „bez sample“. Zamietnuté: vyžaduje vlastný `init(from:)` kvôli starým dátam a „žiadny sample“ sa horšie odlišuje.

### 2. Sample sa skrýva celý, spolu s odpoveďou
`FlashEntry` dostane `var sample: String?`. `CardTimeline.entry(for:)` ho nastaví na `isHidden ? nil : card.sample`. Ukážková veta takmer vždy obsahuje slovíčko a často naznačuje aj preklad, takže kým je odpoveď skrytá, ostane skrytý aj sample, bez ohľadu na smer otázky. Pravidlo zo spec, že skrytú odpoveď nejde z widgetu vyčítať, tak platí bez výnimky.

*Alternatíva:* označiť slovíčko vo vete hranatými zátvorkami a v „Hide phrase“ ho nahradiť „???“. Zamietnuté: pridáva zápis, ktorý si používateľ musí pamätať, neoznačené vety by odpoveď prezradili a požadovalo by to výnimku v spec.

Lock provider entry so sample dostane tiež, ale `LockScreenView` ho ignoruje. Placeholder a prázdny stav majú `sample = nil`.

### 3. Rozloženie home screen widgetov
V `HomeScreenView` pribudne pod odpoveďou tretí `Text`, ak `entry.sample != nil`, s písmom `AvenirNext-Italic`, `minimumScaleFactor(0.6)` a farbou `entry.style.text`. Ak je sample prítomný, obe veľkosti zmenšia otázku a medzery, aby sa tri bloky zmestili:

```
                       malý (bez / so sample)    stredný (bez / so sample)
  otázka               26 pt, 3 r. / 22 pt, 2 r.  34 pt, 2 r. / 28 pt, 2 r.
  odpoveď              15 pt, 2 r.               19 pt, 2 r.
  sample               - / 11 pt, 3 r.           - / 14 pt, 2 r.
  medzery              10 / 6                    14 / 8
```

Malý widget dá otázke o riadok menej, lebo 100 znakov vety pri jeho šírke potrebuje viac riadkov ako na strednom. Spec pre malý widget povoľuje najviac 3 riadky otázky, takže 2 sú v súlade. Presné hodnoty sa doladia na zariadení. Po odkrytí pribudne riadok sample a obsah sa znova vycentruje. Je to ten istý posun, aký dnes nastane, keď je odkrytá odpoveď dlhšia ako „?“. Štruktúra „otázka hore, odpoveď pod ňou“ sa nemení.

### 4. Formulár: tretia sekcia „Sample“
Nová `Section` pod prekladom obsahuje `TextField(axis: .vertical)` s `lineLimit(3)`, orezaním na 100 znakov rovnakým spôsobom ako ostatné polia a počítadlom. Placeholder je cez `prompt`. Autokapitalizácia bude `.sentences`, lebo ide o vetu a pravidlo malého písmena sa na ňu nevzťahuje. Save sa podmienkou na sample nemení.

Placeholder „She abandoned her car.“ sa **neprekladá** (`Text(verbatim:)`). Je to príklad obsahu karty v jazyku, ktorý sa používateľ učí, nie text rozhrania, rovnako ako ukážková karta „hands-on“ v galérii. Nadpis „Sample“ sa prekladá do sk a cs.

### 5. Import
`ImportedCard` dostane `let sample: String?`. Kontrola dĺžky pribudne do existujúcej slučky po kontrole prekladu so správou „Sample for '%@' exceeds the 100 character limit“ (lokalizovaná). Hodnota sa odovzdá do `Card(..., sample:)`, ktorý ju orezá a prázdnu zahodí. Kľúč `sample` s inou hodnotou ako text (napr. číslo) zlyhá pri dekódovaní a zobrazí existujúcu chybu „Invalid JSON format…“. `null` sa berie ako chýbajúci sample.

## Risks / Trade-offs

- [Dlhý preklad a dlhý sample sa nezmestia čitateľne, hlavne na malom widgete] → limity 80 a 100 znakov, obmedzenie riadkov a `minimumScaleFactor` na všetkých textoch. Overiť na najmenšom podporovanom iPhone s maximálnymi dĺžkami v oboch veľkostiach.
- [V kvízovom režime sample nepomáha ako nápoveda] → vedomá voľba: sample je kontext po odkrytí, nie nápoveda pred ním.
- [Odkrytie posunie obsah] → akceptované, rovnaké správanie ako pri dlhšej odpovedi (rozhodnutie 3).

## Migration Plan

Migrácia nie je potrebná. Nová verzia číta staré dáta (rozhodnutie 1) a existujúce widgety sa po aktualizácii zobrazia rovnako, kým karty nemajú sample. Rollback na starú verziu je bezpečný, lebo neznámy kľúč `sample` syntetizovaný `Decodable` ignoruje.
