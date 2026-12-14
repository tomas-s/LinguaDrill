# quick-add-card Specification

## Purpose

Umožňuje používateľovi zapísať nové slovíčko hneď, keď na neho narazí, zo systémových vstupných bodov ako Action Button, Skratky, Siri alebo Control Center, bez prechádzania appkou.

## Requirements

### Requirement: Systémová akcia Add Card
Appka MUST systému poskytnúť akciu „Add Card“, ktorá otvorí appku na pridanie karty. Akcia MUST byť dostupná ako App Shortcut pre Skratky, Siri a Action Button s frázami „Add card in LinguaDrill“ a „New LinguaDrill card“.

#### Scenario: Action Button s akciou Add Card
- **GIVEN** používateľ priradil Action Buttonu skratku LinguaDrill „Add Card“
- **WHEN** používateľ stlačí Action Button
- **THEN** otvorí sa LinguaDrill s pridávaním karty

#### Scenario: Fráza pre Siri
- **WHEN** používateľ povie „New LinguaDrill card“
- **THEN** otvorí sa LinguaDrill s pridávaním karty

### Requirement: Ovládací prvok v Control Center
Na iOS 18 a novšom MUST appka poskytovať ovládací prvok „Add Card“ pre Control Center a lock screen, ktorý spustí tú istú akciu pridania karty.

#### Scenario: Ťuknutie na ovládací prvok
- **GIVEN** zariadenie má iOS 18 alebo novší a používateľ si pridal ovládací prvok „Add Card“
- **WHEN** používateľ naň ťukne
- **THEN** otvorí sa LinguaDrill s pridávaním karty

### Requirement: Spoľahlivé otvorenie pridávania karty
Pridávanie karty sa MUST otvoriť, či appka nebežala, bola na pozadí alebo už bola v popredí. Jedna požiadavka MUST pridávanie otvoriť len raz.

#### Scenario: Studený štart
- **GIVEN** LinguaDrill nebeží
- **WHEN** sa spustí akcia pridania karty
- **THEN** appka sa spustí a zobrazí pridávanie karty

#### Scenario: Appka je už otvorená
- **GIVEN** LinguaDrill je v popredí
- **WHEN** sa spustí akcia pridania karty
- **THEN** pridávanie karty sa zobrazí nad aktuálnou obrazovkou

#### Scenario: Pri ďalšom otvorení sa neopakuje
- **GIVEN** pridávanie karty už bolo pre požiadavku zobrazené
- **WHEN** sa používateľ neskôr vráti do appky
- **THEN** pridávanie karty sa znovu neotvorí

### Requirement: Výber cieľového decku
Ak existuje aktívny deck, pridávanie karty MUST rovno otvoriť formulár novej karty pre tento deck. Inak MUST najprv nechať používateľa vybrať deck zo všetkých deckov. Ak neexistuje žiadny deck, MUST zobraziť „Create a deck first to add cards.“. Používateľ MUST vedieť kedykoľvek zrušiť.

#### Scenario: Aktívny deck existuje
- **GIVEN** aktívny deck je „German Verbs“
- **WHEN** sa otvorí pridávanie karty
- **THEN** zobrazí sa formulár novej karty pre „German Verbs“

#### Scenario: Žiadny aktívny deck
- **GIVEN** decky existujú, ale žiadny nie je aktívny
- **WHEN** sa otvorí pridávanie karty
- **THEN** zobrazí sa zoznam „Choose Deck“ a výber decku otvorí jeho formulár novej karty

#### Scenario: Žiadne decky
- **GIVEN** neexistuje žiadny deck
- **WHEN** sa otvorí pridávanie karty
- **THEN** používateľ vidí „No Decks“ s nápovedou „Create a deck first to add cards.“
