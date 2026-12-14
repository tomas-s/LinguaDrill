# Spec Delta

## MODIFIED Requirements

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

## ADDED Requirements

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
