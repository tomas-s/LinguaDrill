# Tasks

## 1. Model karty

- [x] 1.1 V `Shared/Models/Card.swift` pridať `var sample: String?` a parameter `sample: String? = nil` do `init`: orezať medzery a nové riadky na začiatku a na konci, prázdny výsledok uložiť ako `nil`, nevolať `lowercasingFirstLetter()`. Overiť, že `xcodebuild -scheme LinguaDrill -destination 'generic/platform=iOS Simulator' build` prejde vrátane targetu `LinguaDrillExtension`.
- [x] 1.2 Overiť spätnú kompatibilitu: do App Group v simulátore vložiť `decks.json` vo formáte bez `sample`, spustiť novú verziu a skontrolovať, že sa deck načíta (scenár „Staré karty“).

## 2. Formulár karty

- [x] 2.1 V `LinguaDrill/Views/AddEditCardView.swift` pridať sekciu „Sample“ pod prekladom: `TextField(axis: .vertical)` s `lineLimit(3)`, autokapitalizáciou `.sentences`, placeholderom „She abandoned her car.“ cez `Text(verbatim:)`, orezaním na 100 znakov a počítadlom „počet/100“ zvýrazneným na limite. Pri Save odovzdať `sample` do `Card`. Overiť v simulátore scenáre „Karta so sample“, „Karta bez sample“, „Sample len z medzier“, „Písanie nad limit sample“, „Veľké prvé písmeno ostane“ a „Placeholder“.
- [x] 2.2 Overiť, že detail decku pri karte so sample ukazuje len frázu a preklad (scenár „Zoznam kariet bez sample“) a že quick add cez akciu „Add Card“ ukazuje pole „Sample“ (scenár „Quick add“).
- [x] 2.3 V `LinguaDrill/Localizable.xcstrings` doplniť „Sample“ s prekladmi sk a cs (stav `translated`). Overiť prepnutím jazyka appky na Slovenčinu a Češtinu, že nadpis je preložený a placeholder ostane anglicky.

## 3. Import

- [x] 3.1 V `LinguaDrill/Views/SettingsView.swift` pridať `let sample: String?` do `ImportedCard`, kontrolu dĺžky nad 100 znakov so správou „Sample for '%@' exceeds the 100 character limit“ a odovzdanie `sample` do `Card`. Overiť importom súborov v simulátore scenáre „Karta so sample“, „Karta bez sample“ (chýbajúci kľúč, `""`, `"   "`, `null`) a „Príliš dlhý sample“.
- [x] 3.2 Doplniť správu „Sample for '%@' exceeds the 100 character limit“ do `LinguaDrill/Localizable.xcstrings` s prekladmi sk a cs. Overiť importom príliš dlhého sample pri slovenskom jazyku zariadenia.
- [x] 3.3 Doplniť pole `sample` k niekoľkým kartám v `samples/english-vocab.json`, aspoň jednu nechať bez sample. Overiť, že sa súbor v simulátore importuje bez chyby.

## 4. Widget

- [x] 4.1 V `LinguaDrillExtension/Provider.swift` pridať `var sample: String?` do `FlashEntry` a v `CardTimeline.entry(for:)` ho nastaviť na `isHidden ? nil : card.sample` (design, rozhodnutie 2). Placeholder a prázdny stav ostanú bez sample. Overiť buildom ako v 1.1.
- [x] 4.2 V `LinguaDrillExtension/LinguaDrillEntryView.swift` pridať pod odpoveď v `HomeScreenView` riadok sample pre malý aj stredný widget, ak sample existuje, s rozložením podľa design, rozhodnutie 3. Overiť v simulátore scenáre „Stredný widget v režime Show all“, „Malý widget v režime Show all“, „Lock screen“, „Karta bez sample“ a „Ukážková karta v galérii“.
- [x] 4.3 Overiť v simulátore kvízové scenáre na malom aj strednom widgete: „Skrytý preklad“, „Skrytá fráza“, „Random“, „Odkrytie prekladu“ a „Odkrytie frázy“.
- [x] 4.4 Doladiť veľkosti písma a medzery malého aj stredného widgetu. Overiť na najmenšom podporovanom iPhone s kartou s frázou 40 znakov, prekladom 80 znakov a sample 100 znakov, že sa v oboch veľkostiach všetky tri bloky zmestia a sú čitateľné vo štýloch „Classic“ a „Ivory & Ink“.

## Workflow follow-up

- Po implementácii a review spustiť `openspec validate add-card-sample --strict` a change archivovať.
