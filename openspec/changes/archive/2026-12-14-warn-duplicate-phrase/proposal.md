# Proposal

## Why

Používateľ si dnes môže to isté slovíčko nevedomky pridať do viacerých deckov (alebo dvakrát do toho istého) a potom sa ho učí zbytočne opakovane. Pri pridávaní karty nedostane žiadnu informáciu o tom, že slovíčko už v appke má.

## What Changes

- Formulár novej karty priebežne kontroluje, či zadaná fráza už existuje v niektorom decku — vrátane decku, do ktorého sa karta práve pridáva.
- Ak fráza existuje, pod poľom frázy sa zobrazí inline warning s názvami deckov, v ktorých sa nachádza.
- Warning je len informatívny: tlačidlo Save zostáva aktívne a používateľ môže kartu uložiť aj napriek nemu.
- Porovnanie frázy ignoruje veľkosť písmen a medzery na začiatku a na konci; diakritika sa rozlišuje.
- Kontrola platí pre každé otvorenie formulára novej karty — z detailu decku aj z rýchleho pridania (Action Button, Skratky, Siri, Control Center), keďže oba používajú ten istý formulár.
- Mimo rozsahu: import decku zo súboru JSON (duplicity pri importe sa nekontrolujú), kontrola prekladu, zlučovanie či mazanie existujúcich duplicít.

## Capabilities

### New Capabilities

_Žiadne._

### Modified Capabilities

- `card-management`: pridáva sa požiadavka na upozornenie na duplicitnú frázu pri pridávaní karty.

## Impact

- `LinguaDrill/Views/AddEditCardView.swift` — výpočet zhody a zobrazenie warningu pod poľom frázy.
- `Shared/Storage/DeckStore.swift` (alebo `Shared/Models`) — pomocná funkcia na vyhľadanie deckov obsahujúcich danú frázu.
- `LinguaDrill/Localizable.xcstrings` — nový text warningu v angličtine, slovenčine a češtine.
- Žiadne zmeny dátového modelu ani formátu uložených dát; widget nie je dotknutý.
