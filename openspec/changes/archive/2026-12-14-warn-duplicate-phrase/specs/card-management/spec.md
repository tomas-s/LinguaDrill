# Spec Delta

## ADDED Requirements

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
