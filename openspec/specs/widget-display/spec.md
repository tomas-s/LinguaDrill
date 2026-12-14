# widget-display Specification

## Purpose

Pasívne ukazuje používateľovi slovíčka počas dňa cez widgety na lock screen a home screen. Je to hlavná funkcia aplikácie.

## Requirements

### Requirement: Podporované veľkosti widgetu
Appka MUST poskytovať dva widgety s kartou, oba v galérii widgetov uvedené ako „Flash Card“ s popisom „Shows the current card from your deck.“. Home screen widget MUST byť dostupný v malej a strednej veľkosti. Lock screen widget MUST byť dostupný ako obdĺžnik na lock screen.

#### Scenario: Pridanie widgetu na lock screen
- **WHEN** používateľ upravuje lock screen a prechádza widgety LinguaDrill
- **THEN** ponúkne sa obdĺžnikový widget „Flash Card“

#### Scenario: Pridanie widgetu na home screen
- **WHEN** používateľ pridáva widget LinguaDrill na home screen
- **THEN** ponúknu sa veľkosti „Flash Card“ malý a stredný

#### Scenario: Lock screen widget bez voľby štýlu
- **WHEN** používateľ upravuje widget „Flash Card“ na lock screene
- **THEN** nezobrazí sa žiadna voľba „Style“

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
Widgety na home screen MUST zobraziť kartu vycentrovanú, s pozadím a farbou textu podľa zvoleného štýlu. Fráza je veľkými písmenami v hrubej kurzíve a preklad pod ňou v bežnej kurzíve. Text sa zmenší, aby sa zmestil. Fráza MUST mať najviac 3 riadky v malom a najviac 2 riadky v strednom widgete. Prázdny stav MUST použiť farby zvoleného štýlu.

#### Scenario: Karta na home screen
- **GIVEN** widget má štýl „Classic“
- **WHEN** aktuálna karta je „abandon“ / „opustiť“
- **THEN** widget na home screen ukazuje „ABANDON“ a pod ním „opustiť“ svetlosivým textom, vycentrované na čiernom pozadí

#### Scenario: Karta na home screen v inom štýle
- **GIVEN** widget má štýl „Ivory & Ink“
- **WHEN** aktuálna karta je „abandon“ / „opustiť“
- **THEN** widget ukazuje „ABANDON“ a pod ním „opustiť“ tmavomodrým textom na krémovom pozadí, rovnakým písmom a rozložením ako „Classic“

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

### Requirement: Voľba farebného štýlu home widgetu
Každý home screen widget MUST mať v „Edit Widget“ voľbu „Style“ s variantmi „Classic“, „Ivory & Ink“, „Forest & Sand“, „Terracotta“, „Navy & Gold“, „Blush & Burgundy“, „Sage & Charcoal“, „Mocha Mousse“, „Klein Blue“ a „Lavender & Plum“. Predvolený MUST byť „Classic“. Voľba MUST platiť len pre daný widget a MUST pretrvať.

#### Scenario: Nový widget
- **WHEN** používateľ pridá home screen widget
- **THEN** widget má štýl „Classic“

#### Scenario: Zmena štýlu jedného widgetu
- **GIVEN** používateľ má na home screene dva widgety „Flash Card“ so štýlom „Classic“
- **WHEN** jednému z nich zvolí v „Edit Widget“ štýl „Navy & Gold“
- **THEN** tento widget má tmavomodré pozadie so zlatým textom a druhý ostáva „Classic“

#### Scenario: Widget umiestnený pred aktualizáciou
- **GIVEN** používateľ mal home screen widget pred zavedením štýlov
- **WHEN** aktualizuje appku
- **THEN** widget ostane na home screene so štýlom „Classic“

### Requirement: Čitateľnosť farebných štýlov
Každý farebný štýl MUST mať pevnú farbu pozadia a textu s kontrastom aspoň 4,5:1 podľa WCAG. Fráza aj preklad MUST používať tú istú farbu textu.

#### Scenario: Svetlý štýl
- **GIVEN** widget má štýl „Lavender & Plum“
- **WHEN** sa zobrazí karta
- **THEN** text je tmavofialový na svetlofialovom pozadí a je čitateľný

### Requirement: Názvy štýlov podľa jazyka zariadenia
Názvy štýlov a voľba „Style“ v „Edit Widget“ MUST byť v jazyku zariadenia (angličtina, slovenčina alebo čeština, inak angličtina), nie podľa voľby jazyka v appke.

#### Scenario: Zariadenie v slovenčine
- **GIVEN** jazyk zariadenia je slovenčina
- **WHEN** používateľ otvorí „Edit Widget“ na home screen widgete
- **THEN** voľba štýlu a názvy štýlov sú v slovenčine
