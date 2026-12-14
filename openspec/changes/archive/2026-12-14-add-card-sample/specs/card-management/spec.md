# Spec Delta

## ADDED Requirements

### Requirement: Nepovinná ukážková veta
Formulár novej karty MUST obsahovať nepovinné pole „Sample“ pre ukážkovú vetu s najviac 100 znakmi. Text nad limit sa odreže a pole MUST zobrazovať počítadlo „počet/100“, ktoré sa po dosiahnutí limitu zvýrazní. Prázdne pole MUST ukazovať placeholder „She abandoned her car.“. Prázdny sample alebo sample len z medzier MUST NOT brániť uloženiu a karta sa uloží bez sample. Prvé písmeno sample sa MUST NOT meniť na malé.

#### Scenario: Karta so sample
- **WHEN** používateľ zadá frázu „abandon“, preklad „opustiť“ a sample „She abandoned her car.“ a ťukne na Save
- **THEN** karta sa uloží na koniec decku so sample „She abandoned her car.“

#### Scenario: Karta bez sample
- **WHEN** používateľ zadá frázu a preklad, pole „Sample“ nechá prázdne a ťukne na Save
- **THEN** karta sa uloží bez sample

#### Scenario: Sample len z medzier
- **WHEN** pole „Sample“ obsahuje len medzery a používateľ ťukne na Save
- **THEN** karta sa uloží bez sample

#### Scenario: Písanie nad limit sample
- **WHEN** používateľ napíše alebo vloží sample so 110 znakmi
- **THEN** v poli zostane prvých 100 znakov a počítadlo zvýraznene ukazuje 100/100

#### Scenario: Veľké prvé písmeno ostane
- **WHEN** sa uloží karta so sample „She abandoned her car.“
- **THEN** sample sa uloží so začiatočným „S“

#### Scenario: Placeholder
- **WHEN** sa otvorí formulár novej karty
- **THEN** prázdne pole „Sample“ ukazuje placeholder „She abandoned her car.“

#### Scenario: Quick add
- **GIVEN** používateľ otvorí pridávanie karty cez akciu „Add Card“
- **WHEN** sa zobrazí formulár novej karty
- **THEN** formulár obsahuje pole „Sample“

#### Scenario: Staré karty
- **GIVEN** používateľ má karty uložené pred zavedením sample
- **WHEN** aktualizuje appku a otvorí ich deck
- **THEN** všetky karty sa načítajú bez sample

### Requirement: Zoznam kariet bez ukážkovej vety
Zoznam kariet v detaile decku MUST NOT zobrazovať sample. Sample sa zobrazuje len na home screen widgete.

#### Scenario: Zoznam kariet bez sample
- **GIVEN** deck obsahuje kartu „abandon“ / „opustiť“ so sample
- **WHEN** používateľ otvorí detail decku
- **THEN** karta je zobrazená len s frázou a prekladom
