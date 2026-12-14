# widget-rotation Specification

## Purpose

Určuje, ktorý deck napĺňa widgety a ako sa jeho karty v čase striedajú, aby sa používateľ so slovíčkami opakovane stretával vo zvolenom tempe.

## Requirements

### Requirement: Výber aktívneho decku
V Settings v sekcii „Widget“ MUST používateľ vedieť vybrať jeden deck ako aktívny, alebo možnosť „None“. Naraz MUST byť aktívny najviac jeden deck. Zmena výberu MUST okamžite obnoviť widgety a začať nový náhodný cyklus striedania.

#### Scenario: Aktivácia decku
- **WHEN** používateľ vyberie deck „German Verbs“ ako aktívny
- **THEN** „German Verbs“ sa stane aktívnym deckom a widgety ukážu niektorú jeho kartu ako začiatok nového náhodného cyklu

#### Scenario: Deaktivácia všetkých deckov
- **WHEN** používateľ vyberie „None“ ako aktívny deck
- **THEN** žiadny deck nie je aktívny a widgety ukazujú prázdny stav

### Requirement: Interval striedania
V Settings MUST používateľ vedieť zvoliť, ako dlho zostane každá karta na widgete: 1 hodina, 2 hodiny, 4 hodiny, 8 hodín, 24 hodín alebo 2 dni. Predvolený MUST byť 1 hodina. Zmena intervalu MUST obnoviť widgety.

#### Scenario: Predvolený interval
- **GIVEN** používateľ nikdy nemenil interval
- **WHEN** widget strieda karty
- **THEN** každá karta sa zobrazuje 1 hodinu

#### Scenario: Zmena intervalu
- **WHEN** používateľ vyberie „8 hours“
- **THEN** widgety sa znovu načítajú a každá karta sa zobrazuje 8 hodín

### Requirement: Náhodné striedanie kariet bez opakovania
Widgety MUST zobrazovať karty aktívneho decku po jednej a po každom intervale prejsť na ďalšiu. Karty MUST ísť v cykloch: v každom cykle sa každá karta zobrazí práve raz v náhodnom poradí a ďalší cyklus má nové náhodné poradie. Ak má deck aspoň 2 karty, tá istá karta sa MUST NOT zobraziť v dvoch po sebe idúcich intervaloch, ani na prechode medzi cyklami. Presný čas prepnutia závisí od toho, kedy systém widgety obnoví.

#### Scenario: Jeden cyklus
- **GIVEN** aktívny deck má karty C1 až C5 a interval je 1 hodina
- **WHEN** uplynie 5 hodín od začiatku cyklu
- **THEN** widget za ten čas ukázal každú z kariet C1 až C5 práve raz

#### Scenario: Nové poradie v ďalšom cykle
- **GIVEN** aktívny deck má 10 kariet
- **WHEN** sa skončí cyklus a začne ďalší
- **THEN** karty v ďalšom cykle idú v novom náhodnom poradí

#### Scenario: Bez opakovania na prechode cyklov
- **GIVEN** aktívny deck má aspoň 2 karty
- **WHEN** posledná karta cyklu vystrieda prvú kartu nasledujúceho cyklu
- **THEN** sú to dve rôzne karty

#### Scenario: Deck s jednou kartou
- **GIVEN** aktívny deck má jedinú kartu
- **WHEN** uplynie ľubovoľný počet intervalov
- **THEN** widget stále ukazuje túto kartu

### Requirement: Karta je daná časom, nie reloadom
Ktorá karta sa práve zobrazuje, MUST byť určené časom uplynutým od začiatku aktuálneho cyklu a zvoleným intervalom. Keď systém widget obnoví bez zmeny decku, intervalu alebo synchronizácie, widget MUST pokračovať tou kartou, ktorá má platiť, a MUST NOT začať striedanie odznova.

#### Scenario: Systémový reload uprostred cyklu
- **GIVEN** widget ukazuje tretiu kartu aktuálneho cyklu
- **WHEN** systém widget obnoví bez akejkoľvek zmeny v appke
- **THEN** widget naďalej ukazuje tú istú tretiu kartu a striedanie pokračuje podľa plánu

### Requirement: Nový cyklus pri zmene decku alebo intervalu
Nový náhodný cyklus MUST začať pri zmene aktívneho decku, pri zmene intervalu a pri pridaní či zmazaní karty v aktívnom decku. Nový cyklus zahŕňa všetky aktuálne karty decku a MUST NOT sa začínať automaticky prvou kartou decku.

#### Scenario: Pridanie karty uprostred cyklu
- **GIVEN** widget ukazuje piatu kartu cyklu aktívneho decku
- **WHEN** používateľ pridá do aktívneho decku novú kartu
- **THEN** začne nový náhodný cyklus, ktorý obsahuje aj novú kartu

#### Scenario: Zmena intervalu
- **WHEN** používateľ zmení interval z „1 hour“ na „8 hours“
- **THEN** začne nový náhodný cyklus a každá karta sa zobrazuje 8 hodín

### Requirement: Synchronizácia lock a home screenu
V Settings v sekcii „Widget“ MUST byť prepínač „Sync Lock & Home Screen“, predvolene zapnutý. Pri zapnutom prepínači MUST widgety na lock screene aj home screene ukazovať tú istú kartu. Pri vypnutom MUST lock screen ukazovať inú kartu než home screen, ak má deck aspoň 2 karty, a aj lock screen MUST dodržať striedanie bez opakovaní. Voľba MUST pretrvať po reštarte a jej zmena MUST obnoviť widgety bez začatia nového cyklu.

#### Scenario: Predvolene zosynchronizované
- **GIVEN** používateľ nikdy nemenil prepínač „Sync Lock & Home Screen“
- **WHEN** má widget na lock screene aj home screene
- **THEN** oba widgety ukazujú tú istú kartu

#### Scenario: Vypnutá synchronizácia
- **GIVEN** aktívny deck má aspoň 2 karty
- **WHEN** používateľ vypne „Sync Lock & Home Screen“
- **THEN** widget na lock screene ukazuje inú kartu než widget na home screene

#### Scenario: Home screen pri prepnutí pokračuje
- **GIVEN** widget na home screene ukazuje kartu C4
- **WHEN** používateľ prepne „Sync Lock & Home Screen“
- **THEN** widget na home screene naďalej ukazuje C4

#### Scenario: Deck s jednou kartou bez synchronizácie
- **GIVEN** aktívny deck má jedinú kartu a synchronizácia je vypnutá
- **WHEN** sa widgety zobrazia
- **THEN** oba widgety ukazujú túto kartu
