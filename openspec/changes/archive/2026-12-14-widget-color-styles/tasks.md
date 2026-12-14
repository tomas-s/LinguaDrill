# Tasks

## 1. iOS 17

- [x] 1.1 V `project.yml` zvýšiť `deploymentTarget` na iOS 17.0, regenerovať `LinguaDrill.xcodeproj` cez `xcodegen generate` a overiť `xcodebuild -scheme LinguaDrill -destination 'generic/platform=iOS Simulator' build`
- [x] 1.2 Odstrániť vetvy `#available(iOS 17, *)` a záložné kódy pre iOS 16 v extension (`widgetBackground`); overiť build

## 2. Štýly a konfigurácia

- [x] 2.1 Pridať do extension `WidgetStyle` (`AppEnum`, 10 prípadov, hex farby z design.md, `caseDisplayRepresentations`) a `StyleConfigurationIntent` s parametrom „Style“ (default Classic); overiť build a kontrast všetkých dvojíc skriptom (≥ 4,5:1)
- [x] 2.2 Rozdeliť widget v `LinguaDrillBundle.swift`: home kind `"LinguaDrill"` s `AppIntentConfiguration` (`.systemSmall`, `.systemMedium`) a lock kind `"LinguaDrillLock"` so `StaticConfiguration` (`.accessoryRectangular`); home provider ako `AppIntentTimelineProvider`, výpočet karty zdieľaný s lock providerom; overiť v simulátore, že galéria ponúka „Flash Card“ na home (malý, stredný) aj na lock screene a lock widget nemá voľbu „Style“
- [x] 2.3 V `LinguaDrillEntryView.swift` použiť farby zo štýlu pre pozadie aj text (karta aj prázdny stav), písmo a rozloženie nemeniť; overiť v simulátore, že „Classic“ vyzerá rovnako ako pred zmenou a každý z 10 štýlov sa po zvolení v „Edit Widget“ prejaví iba na danom widgete
- [x] 2.4 Overiť v simulátore prechod: s nainštalovanou predošlou verziou umiestniť home aj lock widget, nainštalovať novú verziu a skontrolovať, že home widget ostal so štýlom Classic

## 3. Lokalizácia

- [x] 3.1 Doplniť do `LinguaDrillExtension/Localizable.xcstrings` „Style“ a 10 názvov štýlov s prekladmi sk a cs z design.md; overiť v simulátore s jazykom zariadenia slovenčina a čeština, že „Edit Widget“ ukazuje preložené názvy
