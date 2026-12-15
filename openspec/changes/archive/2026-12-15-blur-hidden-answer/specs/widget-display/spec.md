## MODIFIED Requirements

### Requirement: Skrytá odpoveď
V režime „Hide translation“ MUST byť skrytý preklad a v režime „Hide phrase“ fráza. Kým odpoveď nie je odkrytá, widget MUST na jej mieste ukázať zahalenú odpoveď: kapsulu s pevnou šírkou a výškou, v ktorej je rozmazaný pevný návnadový text, obe vo farbe textu zvoleného štýlu so zníženou opacitou. Otázka ostáva hore a skrytý text sa MUST NOT dať z widgetu nijako vyčítať, ani z jeho dĺžky.

#### Scenario: Skrytý preklad
- **GIVEN** widget má režim „Hide translation“
- **WHEN** aktuálna karta je „abandon“ / „opustiť“ a nie je odkrytá
- **THEN** widget ukazuje hore „ABANDON“ a pod ním zahalenú odpoveď

#### Scenario: Skrytá fráza
- **GIVEN** widget má režim „Hide phrase“
- **WHEN** aktuálna karta je „abandon“ / „opustiť“ a nie je odkrytá
- **THEN** widget ukazuje hore „OPUSTIŤ“ a pod ním zahalenú odpoveď

#### Scenario: Krátka a dlhá odpoveď vyzerajú rovnako
- **GIVEN** widget má režim „Hide translation“
- **WHEN** jedna karta je „go“ / „ísť“ a iná „nevertheless“ / „napriek tomu však“ a ani jedna nie je odkrytá
- **THEN** zahalená odpoveď má pri oboch kartách rovnakú veľkosť, tvar a rozmazaný text

#### Scenario: Zahalená odpoveď v inom štýle
- **GIVEN** widget má štýl „Klein Blue“ a režim „Hide translation“
- **WHEN** aktuálna karta nie je odkrytá
- **THEN** kapsula aj rozmazaný text majú krémovú farbu textu štýlu so zníženou opacitou na modrom pozadí

### Requirement: Smer otázky v režime Random
V režime „Random“ MUST mať každá karta náhodne skrytý buď preklad, alebo frázu. Voľba MUST byť nezávislá pre každý interval striedania a MUST byť určená aktuálnym cyklom a intervalom, takže reload widgetu ju MUST NOT zmeniť. Všetky widgety v režime „Random“ MUST mať v tom istom intervale skrytú tú istú časť karty.

#### Scenario: Reload nezmení smer
- **GIVEN** widget v režime „Random“ ukazuje „OPUSTIŤ“ a zahalenú odpoveď
- **WHEN** systém widget obnoví v tom istom intervale
- **THEN** widget naďalej ukazuje „OPUSTIŤ“ a zahalenú odpoveď

#### Scenario: Dva widgety v režime Random
- **GIVEN** používateľ má na home screene dva widgety v režime „Random“
- **WHEN** sa zobrazí ďalšia karta
- **THEN** oba widgety majú skrytú tú istú časť karty

#### Scenario: Oba smery sa vyskytujú
- **GIVEN** widget má režim „Random“ a aktívny deck má aspoň 20 kariet
- **WHEN** uplynie 20 intervalov
- **THEN** widget za ten čas mal skrytý preklad aj frázu

### Requirement: Odkrytie odpovede ťuknutím
Kým je odpoveď skrytá, ťuknutie kdekoľvek na widget MUST odkryť odpoveď na mieste zahalenej odpovede bez otvorenia appky a bez zmeny rozloženia. Odkrytie MUST NOT zmeniť zobrazenú kartu ani striedanie kariet. Odkrytú odpoveď MUST NOT byť možné znova skryť. Ťuknutie na widget s odkrytou odpoveďou alebo v režime „Show all“ MUST otvoriť appku ako doteraz.

#### Scenario: Odkrytie prekladu
- **GIVEN** widget v režime „Hide translation“ ukazuje „ABANDON“ a zahalenú odpoveď
- **WHEN** používateľ ťukne na widget
- **THEN** widget ukazuje „ABANDON“ a pod ním „opustiť“ a appka sa neotvorí

#### Scenario: Otázka sa pri odkrytí neposunie
- **GIVEN** widget v režime „Hide translation“ bez sample ukazuje „ABANDON“ a zahalenú odpoveď
- **WHEN** používateľ ťukne na widget
- **THEN** „ABANDON“ ostane na tom istom mieste a „opustiť“ sa objaví tam, kde bola zahalená odpoveď

#### Scenario: Ťuknutie po odkrytí
- **GIVEN** widget ukazuje odkrytú odpoveď
- **WHEN** používateľ ťukne na widget
- **THEN** otvorí sa appka a odpoveď ostane odkrytá

### Requirement: Odkrytie platí pre aktuálnu kartu na všetkých home widgetoch
Odkrytie MUST platiť pre aktuálnu kartu na všetkých home screen widgetoch v kvízovom režime naraz. Keď sa na widgete zobrazí ďalšia karta, MUST byť opäť skrytá. Karta MUST byť skrytá aj po začatí nového cyklu striedania, aj keby sa náhodou zhodovala s odkrytou kartou z predchádzajúceho cyklu.

#### Scenario: Dva kvízové widgety
- **GIVEN** jeden widget má režim „Hide translation“, druhý „Hide phrase“ a oba ukazujú skrytú kartu „abandon“ / „opustiť“
- **WHEN** používateľ ťukne na prvý widget
- **THEN** prvý widget ukazuje „ABANDON“ / „opustiť“ a druhý „OPUSTIŤ“ / „abandon“

#### Scenario: Ďalšia karta je skrytá
- **GIVEN** widget v režime „Hide translation“ má odkrytú odpoveď
- **WHEN** uplynie interval a zobrazí sa ďalšia karta
- **THEN** nová karta má na mieste prekladu zahalenú odpoveď

#### Scenario: Nový cyklus po zmene decku
- **GIVEN** widget v režime „Hide translation“ má odkrytú odpoveď
- **WHEN** používateľ zmení aktívny deck
- **THEN** widget ukazuje kartu z nového decku so zahalenou odpoveďou na mieste prekladu

### Requirement: Ukážková veta pri skrytej odpovedi
Kým je na home screen widgete odpoveď skrytá, sample MUST NOT byť zobrazený, či je skrytý preklad („Hide translation“) alebo fráza („Hide phrase“), aj v režime „Random“. Po odkrytí MUST widget zobraziť sample pod odpoveďou.

#### Scenario: Skrytý preklad
- **GIVEN** widget má režim „Hide translation“
- **WHEN** aktuálna karta je „abandon“ / „opustiť“ so sample „She abandoned her car.“ a nie je odkrytá
- **THEN** widget ukazuje „ABANDON“ a pod ním zahalenú odpoveď bez sample

#### Scenario: Skrytá fráza
- **GIVEN** widget má režim „Hide phrase“
- **WHEN** aktuálna karta je „abandon“ / „opustiť“ so sample „She abandoned her car.“ a nie je odkrytá
- **THEN** widget ukazuje „OPUSTIŤ“ a pod ním zahalenú odpoveď bez sample

#### Scenario: Random
- **GIVEN** widget má režim „Random“
- **WHEN** aktuálna karta má sample a nie je odkrytá
- **THEN** widget ukazuje otázku a zahalenú odpoveď bez sample, nech je skrytá ktorákoľvek časť karty

#### Scenario: Odkrytie prekladu
- **GIVEN** widget v režime „Hide translation“ ukazuje „ABANDON“ a zahalenú odpoveď
- **WHEN** používateľ ťukne na widget
- **THEN** widget ukazuje „ABANDON“, „opustiť“ a „She abandoned her car.“

#### Scenario: Odkrytie frázy
- **GIVEN** widget v režime „Hide phrase“ ukazuje „OPUSTIŤ“ a zahalenú odpoveď
- **WHEN** používateľ ťukne na widget
- **THEN** widget ukazuje „OPUSTIŤ“, „abandon“ a „She abandoned her car.“

## ADDED Requirements

### Requirement: Zahalená odpoveď v tónovanom zobrazení
Keď systém zobrazuje widgety tónovane, jednou farbou (napríklad tinted alebo clear vzhľad home screenu), widget MUST ukázať na mieste skrytej odpovede prázdnu kapsulu bez rozmazaného textu, s tou istou veľkosťou a tvarom ako zahalená odpoveď. V plnofarebnom zobrazení ostáva zahalená odpoveď s rozmazaným textom.

#### Scenario: Tónovaný home screen
- **GIVEN** používateľ má home screen v tónovanom vzhľade a widget v režime „Hide translation“
- **WHEN** aktuálna karta nie je odkrytá
- **THEN** widget ukazuje otázku a pod ňou prázdnu kapsulu bez rozmazaného textu

#### Scenario: Odkrytie v tónovanom zobrazení
- **GIVEN** používateľ má home screen v tónovanom vzhľade a widget ukazuje prázdnu kapsulu
- **WHEN** používateľ ťukne na widget
- **THEN** na mieste kapsuly sa ukáže odpoveď a appka sa neotvorí

### Requirement: Popis skrytej odpovede pre VoiceOver
VoiceOver MUST prečítať zahalenú odpoveď ako „Hidden answer“ v jazyku zariadenia (angličtina, slovenčina alebo čeština, inak angličtina). Návnadový text MUST NOT byť prečítaný.

#### Scenario: Zariadenie v slovenčine
- **GIVEN** jazyk zariadenia je slovenčina a widget v režime „Hide translation“ ukazuje „ABANDON“ a zahalenú odpoveď
- **WHEN** VoiceOver prechádza widget
- **THEN** prečíta „abandon“ a slovenský preklad „Hidden answer“, nie návnadový text

#### Scenario: Nepodporovaný jazyk zariadenia
- **GIVEN** jazyk zariadenia je nemčina
- **WHEN** VoiceOver prečíta zahalenú odpoveď
- **THEN** prečíta „Hidden answer“
