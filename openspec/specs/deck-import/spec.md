# deck-import Specification

## Purpose

Umožňuje používateľovi naraz pridať celý pripravený zoznam slovíčok importom decku zo súboru JSON namiesto ručného písania každej karty.

## Requirements

### Requirement: Import decku zo súboru JSON
V Settings v sekcii „Import“ MUST používateľ vedieť vybrať súbor JSON cez systémový výber súborov. Platný súbor sa MUST pridať ako nový deck s kartami v poradí zo súboru. Import MUST NOT zmeniť, ktorý deck je aktívny.

#### Scenario: Úspešný import
- **WHEN** používateľ importuje platný súbor s názvom „English Vocabulary“ a 7 kartami
- **THEN** do zoznamu pribudne nový deck „English Vocabulary“ s týmito 7 kartami

#### Scenario: Opakovaný import toho istého súboru
- **WHEN** používateľ importuje ten istý súbor znovu
- **THEN** pribudne druhý, samostatný deck s rovnakým názvom a kartami

### Requirement: Formát importovaného súboru
Súbor na import MUST byť JSON objekt s textovým poľom `name` a poľom `cards`. Každá karta MUST byť objekt s textovými poľami `phrase` a `translation` a MAY mať voliteľné textové pole `sample` s ukážkovou vetou. Ostatné polia sa ignorujú.

#### Scenario: Ukážkový súbor
- **GIVEN** súbor obsahuje `{"name": "English Vocabulary", "cards": [{"phrase": "Abandon", "translation": "opustiť, vzdať sa"}]}`
- **WHEN** sa importuje
- **THEN** vytvorí sa deck „English Vocabulary“ s kartou „abandon“ / „opustiť, vzdať sa“

#### Scenario: Karta so sample
- **GIVEN** súbor obsahuje kartu `{"phrase": "abandon", "translation": "opustiť", "sample": "She abandoned her car."}`
- **WHEN** sa importuje
- **THEN** vytvorená karta má sample „She abandoned her car.“ s nezmeneným prvým písmenom

#### Scenario: Karta bez sample
- **GIVEN** karta v súbore nemá pole `sample`, má ho prázdne alebo len z medzier
- **WHEN** sa importuje
- **THEN** vytvorená karta je bez sample

### Requirement: Importované karty dodržiavajú pravidlá kariet
Importované karty MUST dodržiavať rovnaké pravidlá ako ručne zadané karty. Prvé písmeno frázy aj prekladu sa zmení na malé. Fráza dlhšia ako 40 znakov, preklad dlhší ako 80 znakov alebo sample dlhší ako 100 znakov MUST zamietnuť celý import.

#### Scenario: Príliš dlhá fráza
- **WHEN** súbor obsahuje kartu s frázou dlhou 41 znakov
- **THEN** žiadny deck sa nevytvorí a upozornenie „Import Error“ hovorí, že fráza prekračuje limit 40 znakov

#### Scenario: Príliš dlhý preklad
- **WHEN** súbor obsahuje kartu s prekladom dlhým 81 znakov
- **THEN** žiadny deck sa nevytvorí a upozornenie „Import Error“ hovorí, že preklad danej frázy prekračuje limit 80 znakov

#### Scenario: Príliš dlhý sample
- **WHEN** súbor obsahuje kartu so sample dlhým 101 znakov
- **THEN** žiadny deck sa nevytvorí a upozornenie „Import Error“ hovorí, že sample danej frázy prekračuje limit 100 znakov

### Requirement: Hlásenie chýb importu
Keď import zlyhá, MUST NOT sa vytvoriť žiadny deck a upozornenie „Import Error“ MUST vysvetliť dôvod. Dôvodom môže byť neplatná alebo nerozpoznaná štruktúra JSON, chýbajúci prístup k vybranému súboru alebo chyba systémového výberu súborov.

#### Scenario: Poškodený JSON
- **WHEN** používateľ importuje súbor, ktorý nie je platný JSON alebo mu chýba `name` či `cards`
- **THEN** žiadny deck sa nevytvorí a upozornenie hovorí „Invalid JSON format. Please check the file structure.“
