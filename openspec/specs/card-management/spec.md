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
Keď sa do aktívneho decku pridá karta alebo sa z neho zmaže, widget sa MUST obnoviť a začať nový náhodný cyklus striedania. Zmeny v neaktívnych deckoch MUST NOT ovplyvniť widget.

#### Scenario: Karta pridaná do aktívneho decku
- **WHEN** používateľ pridá kartu do aktívneho decku
- **THEN** widget sa znovu načíta a začne nový náhodný cyklus, ktorý obsahuje aj novú kartu

#### Scenario: Karta pridaná do neaktívneho decku
- **WHEN** používateľ pridá kartu do neaktívneho decku
- **THEN** widget sa neobnoví

### Requirement: Upozornenie na existujúce slovíčko
Pri pridávaní karty MUST formulár priebežne overovať, či zadaná fráza už existuje v niektorom decku, vrátane decku, do ktorého sa karta pridáva. Ak áno, pod poľom frázy MUST byť zobrazený warning „Already in: <decky>“ s názvami týchto deckov v poradí zoznamu deckov, každý najviac raz. Warning MUST NOT blokovať uloženie karty.

#### Scenario: Fráza existuje v inom decku
- **GIVEN** deck „English Vocabulary“ obsahuje kartu s frázou „abandon“
- **WHEN** používateľ vo formulári novej karty decku „Phrasal Verbs“ zadá frázu „abandon“
- **THEN** pod poľom frázy sa zobrazí warning „Already in: English Vocabulary“

#### Scenario: Fráza existuje v tom istom decku
- **GIVEN** deck „English Vocabulary“ obsahuje kartu s frázou „abandon“
- **WHEN** používateľ vo formulári novej karty decku „English Vocabulary“ zadá frázu „abandon“
- **THEN** pod poľom frázy sa zobrazí warning „Already in: English Vocabulary“

#### Scenario: Fráza existuje vo viacerých deckoch
- **GIVEN** frázu „abandon“ obsahujú decky „English Vocabulary“ a „B2 Exam“, v tomto poradí v zozname deckov
- **WHEN** používateľ zadá frázu „abandon“
- **THEN** zobrazí sa warning „Already in: English Vocabulary, B2 Exam“

#### Scenario: Uloženie napriek warningu
- **GIVEN** pod poľom frázy je zobrazený warning o existujúcom slovíčku
- **WHEN** používateľ vyplní preklad a ťukne na Save
- **THEN** karta sa uloží na koniec decku a formulár sa zatvorí

#### Scenario: Nová fráza
- **GIVEN** žiadny deck neobsahuje frázu „abandon“
- **WHEN** používateľ zadá frázu „abandon“
- **THEN** žiadny warning sa nezobrazí

#### Scenario: Warning zmizne po zmene frázy
- **GIVEN** pod poľom frázy je zobrazený warning pre frázu „abandon“
- **WHEN** používateľ frázu zmení na „abandoned“, ktorú žiadny deck neobsahuje
- **THEN** warning zmizne

### Requirement: Pravidlá zhody frázy
Pri hľadaní existujúceho slovíčka sa MUST porovnávať len fráza, nie preklad. Porovnanie MUST ignorovať veľkosť písmen a medzery na začiatku a na konci frázy. Diakritika sa MUST rozlišovať. Prázdna fráza alebo fráza len z medzier MUST NOT zobraziť warning.

#### Scenario: Iná veľkosť písmen a medzery
- **GIVEN** deck obsahuje kartu s frázou „take off“
- **WHEN** používateľ zadá frázu „take OFF “
- **THEN** zobrazí sa warning o existujúcom slovíčku

#### Scenario: Iná diakritika
- **GIVEN** deck obsahuje kartu s frázou „byt“
- **WHEN** používateľ zadá frázu „být“
- **THEN** žiadny warning sa nezobrazí

#### Scenario: Zhoda iba v preklade
- **GIVEN** deck obsahuje kartu „abandon“ / „opustiť“
- **WHEN** používateľ zadá frázu „opustiť“
- **THEN** žiadny warning sa nezobrazí

#### Scenario: Prázdna fráza
- **WHEN** pole frázy je prázdne alebo obsahuje len medzery
- **THEN** žiadny warning sa nezobrazí
