# deck-management Specification

## Purpose

Umožňuje používateľovi triediť slovíčka do pomenovaných deckov, vidieť, ktorý deck práve napĺňa widget, a mať decky dostupné v appke aj vo widgete.

## Requirements

### Requirement: Vytvorenie decku
Appka MUST umožniť vytvoriť deck zadaním názvu. Medzery na začiatku a na konci názvu MUST byť odstránené a deck sa uloží bez kariet.

#### Scenario: Deck s platným názvom
- **WHEN** používateľ zadá vo formulári nového decku „  German Verbs “ a ťukne na Save
- **THEN** do zoznamu pribudne deck „German Verbs“ bez kariet

#### Scenario: Prázdny názov sa neprijme
- **WHEN** názov vo formulári je prázdny alebo obsahuje len medzery
- **THEN** akcia Save je neaktívna

#### Scenario: Zrušenie vytvárania
- **WHEN** používateľ vo formulári nového decku ťukne na Cancel
- **THEN** žiadny deck sa nevytvorí

### Requirement: Zoznam deckov rozdelený podľa aktivity
Záložka Decks MUST zobraziť aktívny deck (deck vybraný pre widget) v sekcii „Active Deck“ a všetky ostatné decky v sekcii „Inactive Decks“. Sekcia bez deckov sa MUST NOT zobraziť. Riadok aktívneho decku MUST byť vizuálne zvýraznený.

#### Scenario: Jeden aktívny deck z viacerých
- **GIVEN** existujú decky „A“, „B“ a „C“ a pre widget je vybraný „B“
- **WHEN** používateľ otvorí záložku Decks
- **THEN** „B“ je zvýraznený v sekcii „Active Deck“ a „A“ a „C“ sú v sekcii „Inactive Decks“

#### Scenario: Žiadny aktívny deck
- **GIVEN** decky existujú, ale žiadny nie je vybraný pre widget
- **WHEN** používateľ otvorí záložku Decks
- **THEN** zobrazí sa len sekcia „Inactive Decks“

### Requirement: Prázdny zoznam deckov
Ak neexistuje žiadny deck, záložka Decks MUST zobraziť prázdny stav s výzvou pridať prvý deck tlačidlom +.

#### Scenario: Prvé spustenie
- **GIVEN** neexistuje žiadny deck
- **WHEN** používateľ otvorí záložku Decks
- **THEN** zobrazí sa „No Decks“ s nápovedou „Add your first deck using +“

### Requirement: Otvorenie decku
Výber decku v zozname MUST otvoriť jeho detail s názvom decku v titulku a so zoznamom jeho kariet.

#### Scenario: Prechod do decku
- **WHEN** používateľ ťukne na deck v zozname
- **THEN** otvorí sa detail decku s jeho názvom v titulku

### Requirement: Zmazanie decku
Používateľ MUST vedieť zmazať deck zo zoznamu potiahnutím alebo v režime úprav. Zmazanie odstráni deck aj všetky jeho karty. Ak bol zmazaný deck aktívny, potom už žiadny deck nie je aktívny a widget sa MUST obnoviť.

#### Scenario: Zmazanie neaktívneho decku
- **WHEN** používateľ zmaže neaktívny deck
- **THEN** deck aj jeho karty sú odstránené a aktívny deck sa nemení

#### Scenario: Zmazanie aktívneho decku
- **WHEN** používateľ zmaže aktívny deck
- **THEN** deck je odstránený, žiadny deck nie je aktívny a widget zobrazí prázdny stav

### Requirement: Ukladanie deckov pre appku aj widget
Decky a ich karty MUST byť trvalo uložené v zariadení, v úložisku zdieľanom appkou a widget extension. Zmeny tak prežijú reštart appky a widget ich vidí.

#### Scenario: Dáta prežijú reštart
- **WHEN** používateľ vytvorí deck, ukončí appku a znovu ju otvorí
- **THEN** deck je v zozname aj s kartami

#### Scenario: Widget číta tie isté dáta
- **WHEN** používateľ v appke pridá kartu do aktívneho decku
- **THEN** widget ju môže zobraziť
