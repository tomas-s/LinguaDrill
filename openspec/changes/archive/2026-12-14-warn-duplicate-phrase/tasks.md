# Tasks

## 1. Logika zhody frázy

- [x] 1.1 V `Shared/Models/Card.swift` pridať `String` helper na zhodu frázy (orezanie `.whitespaces`, `.caseInsensitive`, citlivé na diakritiku, prázdny vstup nikdy nezhoduje); overiť, že `xcodebuild -scheme LinguaDrill -destination 'generic/platform=iOS Simulator' build` prejde
- [x] 1.2 V `Shared/Storage/DeckStore.swift` pridať `decksContaining(phrase:) -> [Deck]` (poradie podľa `decks`, každý deck najviac raz); overiť build ako v 1.1 a že sa extension target `LinguaDrillExtension` stále skompiluje

## 2. Warning vo formulári karty

- [x] 2.1 V `LinguaDrill/Views/AddEditCardView.swift` pridať computed `duplicateDecks` a footer sekcie „Phrase“ s ikonou `exclamationmark.triangle.fill` a textom „Already in: <decky>“ (oranžová), Save podmienku nemeniť; overiť v simulátore scenáre „Fráza existuje v inom decku“, „… v tom istom decku“, „… vo viacerých deckoch“, „Nová fráza“ a „Warning zmizne po zmene frázy“
- [x] 2.2 Overiť v simulátore pravidlá zhody: „take OFF “ vs. „take off“ (warning), „být“ vs. „byt“ (bez warningu), zhoda len v preklade (bez warningu), prázdna fráza (bez warningu)
- [x] 2.3 Overiť v simulátore uloženie napriek warningu: karta sa uloží na koniec decku, formulár sa zatvorí a pri aktívnom decku sa widget obnoví ako doteraz
- [x] 2.4 Overiť, že warning funguje aj pri rýchlom pridaní (spustenie akcie Add Card, napr. cez Skratky v simulátore), keďže používa ten istý formulár

## 3. Lokalizácia

- [x] 3.1 V `LinguaDrill/Localizable.xcstrings` doplniť kľúč `Already in: %@` s prekladmi sk „Už je v: %@“ a cs „Už je v: %@“ (stav `translated`); overiť prepnutím jazyka appky v Settings na Slovenčinu a Češtinu, že sa warning zobrazí preložene a názvy deckov zostanú nezmenené
