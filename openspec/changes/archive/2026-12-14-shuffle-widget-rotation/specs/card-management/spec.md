# Spec Delta

## MODIFIED Requirements

### Requirement: Obnovenie widgetu pri zmene aktívneho decku
Keď sa do aktívneho decku pridá karta alebo sa z neho zmaže, widget sa MUST obnoviť a začať nový náhodný cyklus striedania. Zmeny v neaktívnych deckoch MUST NOT ovplyvniť widget.

#### Scenario: Karta pridaná do aktívneho decku
- **WHEN** používateľ pridá kartu do aktívneho decku
- **THEN** widget sa znovu načíta a začne nový náhodný cyklus, ktorý obsahuje aj novú kartu

#### Scenario: Karta pridaná do neaktívneho decku
- **WHEN** používateľ pridá kartu do neaktívneho decku
- **THEN** widget sa neobnoví
