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
Widgety na home screen MUST zobraziť kartu vycentrovanú, s pozadím a farbou textu podľa zvoleného štýlu. Otázka je hore veľkými písmenami v hrubej kurzíve a odpoveď pod ňou v bežnej kurzíve. Otázkou je fráza a odpoveďou preklad, okrem karty, pri ktorej je skrytá fráza. Text sa zmenší, aby sa zmestil. Otázka MUST mať najviac 3 riadky v malom a najviac 2 riadky v strednom widgete. Prázdny stav MUST použiť farby zvoleného štýlu.

#### Scenario: Karta na home screen
- **GIVEN** widget má štýl „Classic“ a režim „Show all“
- **WHEN** aktuálna karta je „abandon“ / „opustiť“
- **THEN** widget na home screen ukazuje „ABANDON“ a pod ním „opustiť“ svetlosivým textom, vycentrované na čiernom pozadí

#### Scenario: Karta na home screen v inom štýle
- **GIVEN** widget má štýl „Ivory & Ink“ a režim „Show all“
- **WHEN** aktuálna karta je „abandon“ / „opustiť“
- **THEN** widget ukazuje „ABANDON“ a pod ním „opustiť“ tmavomodrým textom na krémovom pozadí, rovnakým písmom a rozložením ako „Classic“

#### Scenario: Otázkou je preklad
- **GIVEN** widget má režim „Hide phrase“ a odpoveď je odkrytá
- **WHEN** aktuálna karta je „abandon“ / „opustiť“
- **THEN** widget ukazuje hore „OPUSTIŤ“ a pod ním „abandon“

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

### Requirement: Voľba režimu home widgetu
Každý home screen widget MUST mať v „Edit Widget“ voľbu „Mode“ s hodnotami „Show all“, „Hide translation“, „Hide phrase“ a „Random“. Predvolená MUST byť „Show all“, pri ktorej widget ukazuje frázu aj preklad ako doteraz. Voľba MUST platiť len pre daný widget a MUST pretrvať. Lock screen widget MUST NOT mať voľbu „Mode“ a vždy ukazuje frázu aj preklad.

#### Scenario: Nový widget
- **WHEN** používateľ pridá home screen widget
- **THEN** widget má režim „Show all“ a ukazuje frázu aj preklad

#### Scenario: Widget umiestnený pred aktualizáciou
- **GIVEN** používateľ mal home screen widget pred zavedením režimov
- **WHEN** aktualizuje appku
- **THEN** widget ostane na home screene s režimom „Show all“ a so svojím štýlom

#### Scenario: Zmena režimu jedného widgetu
- **GIVEN** používateľ má na home screene dva widgety „Flash Card“ s režimom „Show all“
- **WHEN** jednému z nich zvolí v „Edit Widget“ režim „Hide translation“
- **THEN** tento widget skryje preklad a druhý ukazuje frázu aj preklad

#### Scenario: Lock screen bez režimu
- **WHEN** používateľ upravuje widget „Flash Card“ na lock screene
- **THEN** nezobrazí sa žiadna voľba „Mode“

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

### Requirement: Prázdny stav a náhľad v kvízových režimoch
Prázdny stav a ukážková karta v galérii widgetov MUST vyzerať rovnako vo všetkých režimoch: prázdny stav ukazuje „Select a deck in the app“ a ukážková karta frázu aj preklad. Ťuknutie na prázdny stav MUST otvoriť appku.

#### Scenario: Prázdny stav v kvízovom režime
- **GIVEN** widget má režim „Hide phrase“ a nie je vybraný žiadny deck
- **WHEN** používateľ ťukne na widget
- **THEN** widget ukazuje „Select a deck in the app“ a otvorí sa appka

### Requirement: Názvy režimov podľa jazyka zariadenia
Voľba „Mode“ a názvy režimov v „Edit Widget“ MUST byť v jazyku zariadenia (angličtina, slovenčina alebo čeština, inak angličtina), nie podľa voľby jazyka v appke.

#### Scenario: Zariadenie v češtine
- **GIVEN** jazyk zariadenia je čeština
- **WHEN** používateľ otvorí „Edit Widget“ na home screen widgete
- **THEN** voľba režimu a názvy režimov sú v češtine

### Requirement: Ukážková veta na home screen widgete
Ak má karta sample, malý aj stredný home screen widget MUST zobraziť ukážkovú vetu pod odpoveďou menším písmom ako odpoveď, v rovnakej farbe textu zvoleného štýlu. Sample MUST mať najviac 3 riadky v malom a najviac 2 riadky v strednom widgete. Text sa podľa potreby zmenší, aby sa otázka, odpoveď aj sample zmestili. Lock screen widget sample MUST NOT zobrazovať. Karta bez sample vyzerá ako doteraz.

#### Scenario: Stredný widget v režime Show all
- **GIVEN** stredný widget má režim „Show all“
- **WHEN** aktuálna karta je „abandon“ / „opustiť“ so sample „She abandoned her car.“
- **THEN** widget ukazuje „ABANDON“, pod ním „opustiť“ a pod tým „She abandoned her car.“

#### Scenario: Malý widget v režime Show all
- **GIVEN** malý widget má režim „Show all“
- **WHEN** aktuálna karta je „abandon“ / „opustiť“ so sample „She abandoned her car.“
- **THEN** widget ukazuje „ABANDON“, pod ním „opustiť“ a pod tým „She abandoned her car.“

#### Scenario: Lock screen
- **WHEN** aktuálna karta má sample
- **THEN** lock screen widget ukazuje len frázu a preklad

#### Scenario: Karta bez sample
- **GIVEN** malý alebo stredný widget má režim „Show all“
- **WHEN** aktuálna karta nemá sample
- **THEN** widget ukazuje otázku a odpoveď ako doteraz

#### Scenario: Ukážková karta v galérii
- **WHEN** systém potrebuje zástupný obsah home screen widgetu
- **THEN** ukážková karta „hands-on“ / „praktický“ sa zobrazí bez sample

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
