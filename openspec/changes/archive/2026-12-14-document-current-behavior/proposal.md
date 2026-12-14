# Proposal

## Why

LinguaDrill už má hlavnú funkcionalitu: decky, karty, widgety na lock screen aj home screen, rýchle pridanie karty, import z JSON a lokalizáciu. Priečinok `openspec/specs/` je však prázdny. Budúce zmeny, napríklad jazykový pár decku, napojenie na slovník alebo drill so spaced repetition, tak nemajú voči čomu písať delta specs.

## What Changes

- Zdokumentujeme **súčasné** pozorovateľné správanie aplikácie ako baseline specs. Kód sa nemení.
- Správanie zachytíme také, aké je, vrátane známych slabín, napríklad že widget po každom reloade začína od prvej karty. Ich oprava sem nepatrí a bude predmetom ďalších zmien.
- Nezachytávame to, čo aplikácia dnes nerobí: úpravu existujúcich kariet, premenovanie a preusporiadanie deckov, vlastný deck pre každý widget, jazykový pár decku, slovník ani spaced repetition.

## Capabilities

### New Capabilities
- `deck-management`: Vytvorenie, zobrazenie a mazanie deckov, odlíšenie aktívneho decku od neaktívnych a ukladanie deckov do zdieľaného úložiska.
- `card-management`: Pridávanie a mazanie kariet v decku, normalizácia vstupu a limity dĺžky.
- `widget-display`: Veľkosti widgetu (lock screen obdĺžnik, home screen malý a stredný), vzhľad karty a prázdny stav.
- `widget-rotation`: Výber aktívneho decku a intervalu, poradie striedania kariet a situácie, keď sa timeline widgetu znovu načíta.
- `quick-add-card`: App Intent „Add Card“ dostupný zo Skratiek, Siri, Action Buttonu a z ovládacieho prvku v Control Center (iOS 18+), a to, ako ho appka nasmeruje do formulára karty.
- `deck-import`: Import decku zo súboru JSON, jeho formát a validácia.
- `localization`: Voľba jazyka rozhrania (podľa systému, angličtina, slovenčina, čeština), pričom vývojovým jazykom je angličtina.

### Modified Capabilities
<!-- Žiadne: zatiaľ neexistujú žiadne specs. -->

## Impact

- Pribudnú len súbory v `openspec/`. Kód aplikácie, widget extension ani konfigurácia projektu sa nemenia.
- Po archivácii budú tieto specs baseline v `openspec/specs/` pre ďalšie zmeny.
