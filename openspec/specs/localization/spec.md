# localization Specification

## Purpose

Zobrazuje rozhranie aplikácie v jazyku používateľa. Predvolená a záložná je angličtina, podporovaná je aj slovenčina a čeština. Týka sa to len jazyka rozhrania, nie jazykov slovíčok v decku.

## Requirements

### Requirement: Podporované jazyky rozhrania
Appka a jej widgety MUST mať rozhranie v angličtine, slovenčine a češtine. Angličtina MUST byť vývojový jazyk a záložný jazyk pre každý iný jazyk zariadenia.

#### Scenario: Zariadenie v nepodporovanom jazyku
- **GIVEN** jazyk zariadenia je nemčina
- **WHEN** používateľ otvorí appku
- **THEN** rozhranie je v angličtine

#### Scenario: Zariadenie v slovenčine
- **GIVEN** jazyk zariadenia je slovenčina a jazyk appky je „System Default“
- **WHEN** používateľ otvorí appku
- **THEN** rozhranie je v slovenčine

### Requirement: Voľba jazyka v appke
V Settings v sekcii „Language“ MUST používateľ vedieť zvoliť jazyk appky: „System Default“ (predvolené), English, Slovenčina alebo Čeština. Každý jazyk je uvedený vlastným názvom. Voľba MUST pretrvať po reštarte a na obrazovky appky sa MUST prejaviť okamžite.

#### Scenario: Prepnutie na češtinu
- **GIVEN** jazyk zariadenia je angličtina
- **WHEN** používateľ zvolí ako jazyk appky „Čeština“
- **THEN** obrazovky appky sa prepnú do češtiny bez reštartu

#### Scenario: Voľba pretrvá
- **WHEN** používateľ zvolí „Slovenčina“, ukončí appku a znovu ju otvorí
- **THEN** appka sa otvorí v slovenčine

### Requirement: Widgety a systémové prvky sa riadia jazykom zariadenia
Voľba jazyka v appke MUST platiť len pre vlastné obrazovky appky. Widgety, galéria widgetov, skratka a ovládací prvok Add Card a správy zostavené mimo textov obrazoviek (napríklad chyby importu) sa MUST riadiť jazykom zariadenia.

#### Scenario: Widget pri inom jazyku appky
- **GIVEN** jazyk zariadenia je angličtina a jazyk appky je nastavený na slovenčinu
- **WHEN** nie je aktívny žiadny deck a widget ukazuje prázdny stav
- **THEN** správa widgetu je v angličtine

### Requirement: Obsah kariet sa neprekladá
Frázy a preklady, ktoré zadal používateľ, sa MUST zobraziť presne tak, ako boli zadané (okrem malého prvého písmena), bez ohľadu na jazyk rozhrania.

#### Scenario: Zmena jazyka rozhrania
- **WHEN** používateľ prepne jazyk appky z angličtiny na slovenčinu
- **THEN** frázy a preklady kariet zostanú nezmenené
