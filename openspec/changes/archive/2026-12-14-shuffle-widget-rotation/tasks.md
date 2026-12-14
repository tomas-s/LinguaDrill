# Tasks

## 1. Plán rotácie

- [x] 1.1 Pridať `Shared/Models/RotationSchedule.swift`: SplitMix64, seedované Fisher–Yates zamiešanie, iteratívny výpočet poradia cyklov s podmienkami hranice (home aj lock), funkcia karty pre (n, seed, start, interval, now, plocha, sync); overiť skriptom cez `swiftc` v scratchpade: každý cyklus je permutácia, žiadne opakovanie za sebou pre n = 2, 3, 4, 10 (home aj lock), lock ≠ home pri vypnutej synchronizácii, n = 1 vždy tá istá karta, čas pred `start` = slot 0, rovnaké vstupy = rovnaký výsledok
- [x] 1.2 Regenerovať `LinguaDrill.xcodeproj` cez `xcodegen generate` (`Shared/` je v `project.yml` zdroj appky aj extension, nový súbor sa tak dostane do oboch targetov) a overiť `xcodebuild -scheme LinguaDrill -destination 'generic/platform=iOS Simulator' build`

## 2. Zdieľané nastavenia

- [x] 2.1 V `Shared/Storage/WidgetSettings.swift` pridať `rotationSeed`, `rotationStart`, `syncLockAndHome` (default `true`) a `startNewRotation()`, odstrániť `currentCardIndex`; overiť build
- [x] 2.2 Nahradiť nulovanie indexu volaním `startNewRotation()` v `SettingsView` (zmena decku aj intervalu), `AddEditCardView`, `DeckDetailView` a `DeckListView`; pri štarte appky vytvoriť stav rotácie, ak chýba; overiť build a že `grep -rn currentCardIndex` nič nenájde

## 3. Widget

- [x] 3.1 Prepísať `LinguaDrillExtension/Provider.swift` na `RotationSchedule` (plocha podľa `context.family`, položky na hraniciach slotov, `min(n, 48)` položiek, politika `.after`); overiť v simulátore, že po zmene aktívneho decku widget neukazuje vždy prvú kartu decku a pri 1h intervale sa karty v cykle neopakujú (posunom systémového času alebo krátkym dočasným intervalom len lokálne, necommitovať)
- [x] 3.2 Overiť v simulátore, že reload widgetu bez zmeny (napr. znovu otvorenie appky bez úprav) nemení zobrazenú kartu

## 4. Prepínač synchronizácie

- [x] 4.1 V `SettingsView` pridať `Toggle("Sync Lock & Home Screen")` do sekcie „Widget“, ukladať `syncLockAndHome` a obnoviť widgety bez nového cyklu; overiť v simulátore, že pri vypnutí ukazuje lock screen inú kartu než home a home kartu nezmení
- [x] 4.2 V `LinguaDrill/Localizable.xcstrings` doplniť „Sync Lock & Home Screen“ v sk („Synchronizovať lock a home screen“) a cs („Synchronizovat zamčenou a domovskou obrazovku“); overiť prepnutím jazyka appky
