# Spec Delta

## ADDED Requirements

### Requirement: Ukážková veta na home screen widgete
Ak má karta sample, malý aj stredný home screen widget MUST zobraziť ukážkovú vetu pod odpoveďou menším písmom ako odpoveď, v rovnakej farbe textu zvoleného štýlu. Sample MUST mať najviac 3 riadky v malom a najviac 2 riadky v strednom widgete. Text sa podľa potreby zmenší, aby sa otázka, odpoveď aj sample zmestili. Lock screen widget sample MUST NOT zobrazovať. Karta bez sample vyzerá ako doteraz.

#### Scenario: Stredný widget v režime Show all
- **GIVEN** stredný widget má režim „Show all“
- **WHEN** aktuálna karta je „abandon“ / „opustiť“ so sample „She abandoned her car.“
- **THEN** widget ukazuje „ABANDON“, pod ním „opustiť“ a pod tým „She abandoned her car.“

#### Scenario: Malý widget v režime Show all
- **GIVEN** malý widget má režim „Show all“
- **WHEN** aktuálna karta je „abandon“ / „opustiť“ so sample „She abandoned her car.“
- **THEN** widget ukazuje „ABANDON“, pod ním „opustiť“ a pod tým „She abandoned her car.“

#### Scenario: Lock screen
- **WHEN** aktuálna karta má sample
- **THEN** lock screen widget ukazuje len frázu a preklad

#### Scenario: Karta bez sample
- **GIVEN** malý alebo stredný widget má režim „Show all“
- **WHEN** aktuálna karta nemá sample
- **THEN** widget ukazuje otázku a odpoveď ako doteraz

#### Scenario: Ukážková karta v galérii
- **WHEN** systém potrebuje zástupný obsah home screen widgetu
- **THEN** ukážková karta „hands-on“ / „praktický“ sa zobrazí bez sample

### Requirement: Ukážková veta pri skrytej odpovedi
Kým je na home screen widgete odpoveď skrytá, sample MUST NOT byť zobrazený, či je skrytý preklad („Hide translation“) alebo fráza („Hide phrase“), aj v režime „Random“. Po odkrytí MUST widget zobraziť sample pod odpoveďou.

#### Scenario: Skrytý preklad
- **GIVEN** widget má režim „Hide translation“
- **WHEN** aktuálna karta je „abandon“ / „opustiť“ so sample „She abandoned her car.“ a nie je odkrytá
- **THEN** widget ukazuje „ABANDON“ a pod ním „?“ bez sample

#### Scenario: Skrytá fráza
- **GIVEN** widget má režim „Hide phrase“
- **WHEN** aktuálna karta je „abandon“ / „opustiť“ so sample „She abandoned her car.“ a nie je odkrytá
- **THEN** widget ukazuje „OPUSTIŤ“ a pod ním „?“ bez sample

#### Scenario: Random
- **GIVEN** widget má režim „Random“
- **WHEN** aktuálna karta má sample a nie je odkrytá
- **THEN** widget ukazuje otázku a „?“ bez sample, nech je skrytá ktorákoľvek časť karty

#### Scenario: Odkrytie prekladu
- **GIVEN** widget v režime „Hide translation“ ukazuje „ABANDON“ a „?“
- **WHEN** používateľ ťukne na widget
- **THEN** widget ukazuje „ABANDON“, „opustiť“ a „She abandoned her car.“

#### Scenario: Odkrytie frázy
- **GIVEN** widget v režime „Hide phrase“ ukazuje „OPUSTIŤ“ a „?“
- **WHEN** používateľ ťukne na widget
- **THEN** widget ukazuje „OPUSTIŤ“, „abandon“ a „She abandoned her car.“
