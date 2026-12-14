# widget-rotation Specification

## Purpose

Určuje, ktorý deck napĺňa widgety a ako sa jeho karty v čase striedajú, aby sa používateľ so slovíčkami opakovane stretával vo zvolenom tempe.

## Requirements

### Requirement: Výber aktívneho decku
V Settings v sekcii „Widget“ MUST používateľ vedieť vybrať jeden deck ako aktívny, alebo možnosť „None“. Naraz MUST byť aktívny najviac jeden deck. Zmena výberu MUST okamžite obnoviť widgety a začať striedanie od prvej karty.

#### Scenario: Aktivácia decku
- **WHEN** používateľ vyberie deck „German Verbs“ ako aktívny
- **THEN** „German Verbs“ sa stane aktívnym deckom a widgety ukážu jeho prvú kartu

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

### Requirement: Postupné striedanie kariet
Widgety MUST zobrazovať karty aktívneho decku po jednej v poradí decku a po každom intervale prejsť na ďalšiu. Po poslednej karte MUST pokračovať znovu od prvej. Presný čas prepnutia závisí od toho, kedy systém widgety obnoví.

#### Scenario: Striedanie v rámci decku
- **GIVEN** aktívny deck má karty C1, C2, C3 a interval je 1 hodina
- **WHEN** timeline widgetu začne v čase T
- **THEN** C1 sa zobrazuje od T, C2 od T+1h, C3 od T+2h a po T+3h znovu C1

### Requirement: Striedanie sa po reloade začína odznova
Pri každom znovuzostavení timeline widgetu MUST striedanie začať od prvej karty aktívneho decku. Deje sa to po dokončení celého cyklu, pri zmene aktívneho decku alebo intervalu a pri pridaní či zmazaní karty v aktívnom decku. Ak reload príde skôr, než cyklus skončí, karty na konci veľkého decku sa preto zobrazujú menej často.

#### Scenario: Úprava uprostred cyklu
- **GIVEN** widget ukazuje piatu kartu aktívneho decku
- **WHEN** používateľ pridá do aktívneho decku novú kartu
- **THEN** widget znovu ukazuje prvú kartu a striedanie pokračuje od nej
