# Spec Delta

## ADDED Requirements

### Requirement: Náhľad karty
Ťuk na kartu v detaile decku MUST otvoriť náhľad karty. Náhľad MUST ukázať frázu, preklad a sample, ak ho karta má, v štýle home screen widgetu. Pod kartou MUST byť riadok „Deck“ s názvom decku a riadok „Also in“ s ďalšími deckami, ktoré obsahujú inú kartu so zhodnou frázou. Riadky zoznamu kariet MUST ukazovať, že sa dajú otvoriť.

#### Scenario: Otvorenie náhľadu
- **GIVEN** deck „English Vocabulary“ obsahuje kartu „take off“ / „vzlietnuť“ so sample „The plane took off at noon.“
- **WHEN** používateľ ťukne na túto kartu v detaile decku
- **THEN** otvorí sa náhľad s frázou „take off“, prekladom „vzlietnuť“ a sample „The plane took off at noon.“ a riadok „Deck“ ukazuje „English Vocabulary“

#### Scenario: Karta bez sample
- **GIVEN** karta nemá sample
- **WHEN** používateľ otvorí jej náhľad
- **THEN** náhľad ukazuje len frázu a preklad

#### Scenario: Fráza aj v inom decku
- **GIVEN** frázu „take off“ obsahuje aj deck „Phrasal Verbs“
- **WHEN** používateľ otvorí náhľad karty „take off“ v decku „English Vocabulary“
- **THEN** riadok „Also in“ ukazuje „Phrasal Verbs“

#### Scenario: Fráza nie je inde
- **GIVEN** žiadna iná karta nemá frázu „take off“
- **WHEN** používateľ otvorí náhľad karty „take off“
- **THEN** riadok „Also in“ sa nezobrazí

#### Scenario: Návrat do zoznamu
- **WHEN** sa používateľ z náhľadu vráti späť
- **THEN** zobrazí sa detail decku so zoznamom kariet

### Requirement: Úprava karty
Tlačidlo „Edit“ v náhľade karty MUST otvoriť formulár „Edit Card“ s poliami frázy, prekladu a sample predvyplnenými hodnotami karty. Pre formulár MUST platiť rovnaké limity, počítadlá, pravidlá malého prvého písmena, placeholder a pravidlá sample ako pre formulár novej karty. Save MUST uložiť zmeny do tej istej karty na jej doterajšom mieste v decku, zavrieť formulár a náhľad MUST ukázať nové hodnoty.

#### Scenario: Otvorenie úpravy
- **GIVEN** je otvorený náhľad karty „take off“ / „vzlietnuť“ so sample „The plane took off at noon.“
- **WHEN** používateľ ťukne na „Edit“
- **THEN** otvorí sa formulár „Edit Card“ s frázou „take off“, prekladom „vzlietnuť“ a sample „The plane took off at noon.“

#### Scenario: Uloženie úpravy
- **GIVEN** karta „take off“ je tretia v decku
- **WHEN** používateľ zmení preklad na „vzlietnuť, odštartovať“ a ťukne na Save
- **THEN** formulár sa zavrie, náhľad ukazuje preklad „vzlietnuť, odštartovať“ a karta je naďalej tretia v decku

#### Scenario: Odstránenie sample
- **GIVEN** karta má sample
- **WHEN** používateľ vymaže pole „Sample“ a ťukne na Save
- **THEN** karta sa uloží bez sample a náhľad sample neukazuje

#### Scenario: Prázdne povinné pole
- **WHEN** používateľ vo formulári „Edit Card“ vymaže frázu alebo preklad
- **THEN** akcia Save je neaktívna

#### Scenario: Malé prvé písmeno pri úprave
- **WHEN** používateľ zmení frázu na „Take off“ a ťukne na Save
- **THEN** fráza sa uloží ako „take off“

### Requirement: Uloženie úpravy len po zmene
Vo formulári „Edit Card“ MUST byť akcia Save neaktívna, kým sa hodnota niektorého poľa nelíši od uloženej karty.

#### Scenario: Bez zmeny
- **WHEN** sa otvorí formulár „Edit Card“
- **THEN** akcia Save je neaktívna

#### Scenario: Po zmene
- **GIVEN** je otvorený formulár „Edit Card“
- **WHEN** používateľ zmení sample
- **THEN** akcia Save je aktívna

#### Scenario: Zmena vrátená späť
- **GIVEN** používateľ zmenil preklad
- **WHEN** preklad prepíše späť na pôvodnú hodnotu
- **THEN** akcia Save je neaktívna

### Requirement: Zahodenie neuložených zmien
Keď formulár „Edit Card“ obsahuje neuložené zmeny, Cancel aj stiahnutie formulára MUST najprv zobraziť otázku „Discard changes to this card?“ s akciami „Discard Changes“ a „Keep Editing“. Bez zmien sa formulár MUST zavrieť hneď.

#### Scenario: Cancel bez zmien
- **WHEN** používateľ ťukne na Cancel vo formulári bez zmien
- **THEN** formulár sa zavrie a karta ostane nezmenená

#### Scenario: Zahodenie zmien
- **GIVEN** používateľ zmenil preklad
- **WHEN** ťukne na Cancel a potom na „Discard Changes“
- **THEN** formulár sa zavrie a karta ostane s pôvodným prekladom

#### Scenario: Pokračovanie v úprave
- **GIVEN** používateľ zmenil preklad
- **WHEN** ťukne na Cancel a potom na „Keep Editing“
- **THEN** formulár ostane otvorený so zmeneným prekladom

#### Scenario: Stiahnutie formulára so zmenami
- **GIVEN** používateľ zmenil frázu
- **WHEN** sa pokúsi formulár stiahnuť prstom nadol
- **THEN** formulár ostane otvorený a zobrazí sa otázka „Discard changes to this card?“

### Requirement: Upozornenie na existujúce slovíčko pri úprave
Formulár „Edit Card“ MUST zobrazovať warning „Already in: <decky>“ podľa rovnakých pravidiel ako formulár novej karty, ale upravovaná karta sa MUST NOT započítať. Deck MUST byť vo warningu, len ak obsahuje inú kartu so zhodnou frázou.

#### Scenario: Neupravená fráza
- **GIVEN** frázu „take off“ má len upravovaná karta
- **WHEN** sa otvorí formulár „Edit Card“ tejto karty
- **THEN** žiadny warning sa nezobrazí

#### Scenario: Fráza aj v inom decku
- **GIVEN** frázu „take off“ obsahuje aj deck „Phrasal Verbs“
- **WHEN** sa otvorí formulár „Edit Card“ karty „take off“ v decku „English Vocabulary“
- **THEN** zobrazí sa warning „Already in: Phrasal Verbs“

#### Scenario: Zmena na existujúcu frázu
- **GIVEN** deck „English Vocabulary“ obsahuje aj kartu „abandon“
- **WHEN** používateľ v úprave inej karty toho istého decku zmení frázu na „abandon“
- **THEN** zobrazí sa warning „Already in: English Vocabulary“

## MODIFIED Requirements

### Requirement: Mazanie kariet
Používateľ MUST vedieť zmazať kartu tlačidlom „Delete Card“ v náhľade karty. Zmazanie MUST najprv potvrdiť v otázke „Delete this card?“ s akciami „Delete“ a „Cancel“. Po zmazaní sa MUST zobraziť detail decku. Zoznam kariet MUST NOT ponúkať mazanie potiahnutím ani režim úprav.

#### Scenario: Zmazanie karty
- **GIVEN** je otvorený náhľad karty
- **WHEN** používateľ ťukne na „Delete Card“ a potvrdí „Delete“
- **THEN** karta je z decku odstránená a zobrazí sa detail decku

#### Scenario: Zrušenie mazania
- **GIVEN** je otvorený náhľad karty
- **WHEN** používateľ ťukne na „Delete Card“ a potom na „Cancel“
- **THEN** karta ostane v decku a náhľad ostane otvorený

#### Scenario: Bez potiahnutia a režimu úprav
- **WHEN** používateľ otvorí detail decku s kartami
- **THEN** potiahnutie riadku karty neponúkne mazanie a v detaile decku nie je tlačidlo „Edit“

### Requirement: Obnovenie widgetu pri zmene aktívneho decku
Keď sa do aktívneho decku pridá karta alebo sa z neho zmaže, widget sa MUST obnoviť a začať nový náhodný cyklus striedania. Keď sa karta v aktívnom decku upraví, widget sa MUST obnoviť, ale MUST NOT začať nový cyklus. Zmeny v neaktívnych deckoch MUST NOT ovplyvniť widget.

#### Scenario: Karta pridaná do aktívneho decku
- **WHEN** používateľ pridá kartu do aktívneho decku
- **THEN** widget sa znovu načíta a začne nový náhodný cyklus, ktorý obsahuje aj novú kartu

#### Scenario: Karta pridaná do neaktívneho decku
- **WHEN** používateľ pridá kartu do neaktívneho decku
- **THEN** widget sa neobnoví

#### Scenario: Karta upravená v aktívnom decku
- **GIVEN** widget ukazuje piatu kartu cyklu aktívneho decku
- **WHEN** používateľ upraví preklad tejto karty
- **THEN** widget sa znovu načíta, ukazuje tú istú kartu s novým prekladom a cyklus pokračuje

#### Scenario: Karta upravená v neaktívnom decku
- **WHEN** používateľ upraví kartu v neaktívnom decku
- **THEN** widget sa neobnoví
