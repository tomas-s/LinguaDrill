# widget-display Specification

## Purpose

Pasívne ukazuje používateľovi slovíčka počas dňa cez widgety na lock screen a home screen. Je to hlavná funkcia aplikácie.

## Requirements

### Requirement: Podporované veľkosti widgetu
Appka MUST poskytovať jeden widget s kartou, ktorý je v galérii widgetov uvedený ako „Flash Card“ s popisom „Shows the current card from your deck.“. Widget MUST byť dostupný v troch veľkostiach: obdĺžnik na lock screen, malý a stredný na home screen.

#### Scenario: Pridanie widgetu na lock screen
- **WHEN** používateľ upravuje lock screen a prechádza widgety LinguaDrill
- **THEN** ponúkne sa obdĺžnikový widget „Flash Card“

#### Scenario: Pridanie widgetu na home screen
- **WHEN** používateľ pridáva widget LinguaDrill na home screen
- **THEN** ponúknu sa veľkosti „Flash Card“ malý a stredný

### Requirement: Všetky widgety ukazujú tú istú kartu
Každá umiestnená inštancia widgetu MUST ukazovať kartu z jediného aktívneho decku. Inštancie widgetu MUST NOT mať vlastný výber decku. Pri zapnutej synchronizácii lock a home screenu MUST všetky inštancie ukazovať tú istú kartu. Pri vypnutej MUST všetky inštancie na home screene ukazovať tú istú kartu a všetky inštancie na lock screene tú istú kartu.

#### Scenario: Widget na lock screen aj home screen
- **GIVEN** používateľ má widget na lock screen aj na home screen a synchronizácia je zapnutá
- **WHEN** má byť zobrazená ďalšia karta
- **THEN** oba widgety ukazujú tú istú kartu z aktívneho decku

#### Scenario: Malý a stredný widget na home screene
- **GIVEN** používateľ má na home screene malý aj stredný widget a synchronizácia je vypnutá
- **WHEN** má byť zobrazená ďalšia karta
- **THEN** oba widgety na home screene ukazujú tú istú kartu

### Requirement: Vzhľad karty na lock screen
Widget na lock screen MUST zobraziť frázu na jednom riadku veľkým tučným písmom, ktoré sa podľa potreby zmenší. Pod frázou MUST byť preklad menším sekundárnym písmom, najviac na dvoch riadkoch, zarovnaný doľava na systémovom pozadí lock screenu.

#### Scenario: Karta na lock screen
- **WHEN** aktuálna karta je „abandon“ / „opustiť“
- **THEN** widget na lock screen ukazuje veľké „abandon“ a pod ním „opustiť“

### Requirement: Vzhľad karty na home screen
Widgety na home screen MUST zobraziť kartu vycentrovanú na čiernom pozadí svetlosivým textom. Fráza je veľkými písmenami v hrubej kurzíve a preklad pod ňou v bežnej kurzíve. Text sa zmenší, aby sa zmestil. Fráza MUST mať najviac 3 riadky v malom a najviac 2 riadky v strednom widgete.

#### Scenario: Karta na home screen
- **WHEN** aktuálna karta je „abandon“ / „opustiť“
- **THEN** widget na home screen ukazuje „ABANDON“ a pod ním „opustiť“, vycentrované na čiernom pozadí

### Requirement: Prázdny stav widgetu
Ak nie je aktívny žiadny deck, aktívny deck už neexistuje alebo nemá karty, každá veľkosť widgetu MUST namiesto karty zobraziť správu „Select a deck in the app“.

#### Scenario: Žiadny aktívny deck
- **GIVEN** pre widget nie je vybraný žiadny deck
- **WHEN** sa widget zobrazí
- **THEN** ukazuje „Select a deck in the app“

#### Scenario: Aktívny deck je prázdny
- **GIVEN** aktívny deck nemá žiadne karty
- **WHEN** sa widget zobrazí
- **THEN** ukazuje „Select a deck in the app“

### Requirement: Náhľad v galérii widgetov
Kým sa nenačítajú skutočné dáta, widget MUST v galérii zobraziť ukážkovú kartu „hands-on“ / „praktický“.

#### Scenario: Zástupný obsah v galérii
- **WHEN** systém potrebuje zástupný obsah widgetu
- **THEN** widget zobrazí ukážkovú kartu „hands-on“ / „praktický“
