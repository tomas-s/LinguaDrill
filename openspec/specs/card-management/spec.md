# card-management Specification

## Purpose

Umožňuje používateľovi naplniť deck vlastnými kartami so slovíčkami. Každá karta spája frázu s jej prekladom alebo definíciou.

## Requirements

### Requirement: Pridanie karty do decku
Z detailu decku MUST používateľ vedieť pridať kartu s frázou a prekladom alebo definíciou. Nová karta sa MUST zaradiť na koniec decku. Obe polia sú povinné.

#### Scenario: Karta pridaná
- **WHEN** používateľ zadá frázu „abandon“ a preklad „opustiť“ a ťukne na Save
- **THEN** karta sa zobrazí ako posledná v zozname kariet decku

#### Scenario: Chýbajúce pole bráni uloženiu
- **WHEN** fráza alebo preklad je prázdny alebo obsahuje len medzery
- **THEN** akcia Save je neaktívna

#### Scenario: Fokus na fráze po otvorení
- **WHEN** sa otvorí formulár novej karty
- **THEN** pole frázy má fokus klávesnice

### Requirement: Limity dĺžky polí karty
Fráza MUST mať najviac 40 znakov a preklad najviac 80 znakov. Text nad limit sa odreže. Každé pole MUST zobrazovať priebežné počítadlo „počet/limit“, ktoré sa po dosiahnutí limitu zvýrazní.

#### Scenario: Písanie nad limit frázy
- **WHEN** používateľ napíše alebo vloží frázu so 45 znakmi
- **THEN** v poli zostane prvých 40 znakov a počítadlo zvýraznene ukazuje 40/40

#### Scenario: Počítadlo prekladu
- **WHEN** preklad má 12 znakov
- **THEN** počítadlo ukazuje 12/80 v bežnom štýle

### Requirement: Malé prvé písmeno
Prvé písmeno frázy aj prekladu MUST byť uložené ako malé, či už bola karta zadaná ručne alebo importovaná. Automatické veľké písmená MUST byť vo formulári karty vypnuté.

#### Scenario: Vstup s veľkým písmenom
- **WHEN** sa uloží karta s frázou „Abandon“ a prekladom „Opustiť“
- **THEN** uloží sa a zobrazí ako „abandon“ / „opustiť“

### Requirement: Zoznam kariet v decku
Detail decku MUST zobraziť karty v uloženom poradí. Fráza je zvýraznená a preklad je pod ňou v sekundárnom štýle. Deck bez kariet MUST zobraziť prázdny stav s výzvou pridať prvú kartu tlačidlom +.

#### Scenario: Deck s kartami
- **WHEN** používateľ otvorí deck s kartami
- **THEN** každá karta je zobrazená s frázou a prekladom

#### Scenario: Prázdny deck
- **WHEN** používateľ otvorí deck bez kariet
- **THEN** zobrazí sa „No Cards“ s nápovedou „Add your first card using +“

### Requirement: Mazanie kariet
Používateľ MUST vedieť zmazať kartu z decku potiahnutím alebo v režime úprav.

#### Scenario: Zmazanie karty
- **WHEN** používateľ zmaže kartu z decku
- **THEN** karta je z decku odstránená

### Requirement: Obnovenie widgetu pri zmene aktívneho decku
Keď sa do aktívneho decku pridá karta alebo sa z neho zmaže, widget sa MUST obnoviť a začať striedanie od prvej karty. Zmeny v neaktívnych deckoch MUST NOT ovplyvniť widget.

#### Scenario: Karta pridaná do aktívneho decku
- **WHEN** používateľ pridá kartu do aktívneho decku
- **THEN** widget sa znovu načíta a zobrazí prvú kartu decku

#### Scenario: Karta pridaná do neaktívneho decku
- **WHEN** používateľ pridá kartu do neaktívneho decku
- **THEN** widget sa neobnoví
