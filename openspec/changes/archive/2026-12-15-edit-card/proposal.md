# Proposal

## Why

Existujúcu kartu dnes nejde upraviť. Preklep vo fráze alebo v preklade sa dá opraviť len tak, že používateľ kartu zmaže a pridá znova. Sample sa navyše v zozname kariet nezobrazuje, takže používateľ ho mimo widgetu nikde nevidí.

## What Changes

- Ťuk na kartu v detaile decku otvorí náhľad karty, ktorý ju ukáže v štýle widgetu aj so sample. Pod náhľadom je deck karty, ďalšie decky s rovnakou frázou a tlačidlo „Delete Card“.
- Tlačidlo „Edit“ v náhľade otvorí formulár „Edit Card“ predvyplnený hodnotami karty. Platia v ňom rovnaké limity a pravidlá ako pri pridaní karty.
- Uložená úprava ponechá kartu na jej mieste v decku. Save je neaktívny, kým sa nič nezmení.
- Zrušenie formulára po zmene, aj stiahnutím sheetu, sa najprv spýta, či zmeny zahodiť.
- Warning „Already in“ pri úprave nezapočíta upravovanú kartu.
- Úprava karty v aktívnom decku widget iba obnoví. Cyklus striedania pokračuje.
- Kartu bude možné zmazať iba cez „Delete Card“ v náhľade, po potvrdení. Appka sa potom vráti do zoznamu kariet.
- **BREAKING**: Ruší sa mazanie kariet potiahnutím (swipe) aj cez režim úprav. Z detailu decku zmizne tlačidlo „Edit“.
- Mimo rozsahu: presun karty do iného decku, zmena poradia kariet, hromadné mazanie a úprava karty priamo z widgetu.

## Capabilities

### New Capabilities

_Žiadne._

### Modified Capabilities

- `card-management`:
  - pribúda náhľad karty a úprava karty
  - mazanie sa presúva do náhľadu a vyžaduje potvrdenie
  - warning o duplicite pri úprave vynecháva upravovanú kartu
  - widget sa po úprave karty iba obnoví

## Impact

- `LinguaDrill/Views/DeckDetailView.swift`: riadky budú navigovať na náhľad, odpadne `onDelete` aj `EditButton`.
- Nový view s náhľadom karty v priečinku `LinguaDrill/Views/`.
- `LinguaDrill/Views/AddEditCardView.swift`: pribudne režim úpravy (predvyplnenie, titulok „Edit Card“, uloženie na mieste, potvrdenie zahodenia zmien).
- `Shared/Storage/DeckStore.swift`: hľadanie duplicít s vynechaním jednej karty.
- `LinguaDrill/Localizable.xcstrings`: nové texty v en, sk a cs.
- Rýchle pridanie (`QuickAddCardView`) sa správa ako doteraz.
- Dátový model ani formát uložených dát sa nemení. Widget extension sa nemení.
