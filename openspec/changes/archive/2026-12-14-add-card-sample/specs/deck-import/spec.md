# Spec Delta

## MODIFIED Requirements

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
