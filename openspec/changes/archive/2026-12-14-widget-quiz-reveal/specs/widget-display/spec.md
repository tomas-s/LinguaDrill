## MODIFIED Requirements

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

## ADDED Requirements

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
V režime „Hide translation“ MUST byť skrytý preklad a v režime „Hide phrase“ fráza. Kým odpoveď nie je odkrytá, widget MUST na jej mieste ukázať znak „?“ písmom odpovede a farbou textu zvoleného štýlu. Otázka ostáva hore a skrytý text sa MUST NOT dať z widgetu nijako vyčítať, ani z jeho dĺžky.

#### Scenario: Skrytý preklad
- **GIVEN** widget má režim „Hide translation“
- **WHEN** aktuálna karta je „abandon“ / „opustiť“ a nie je odkrytá
- **THEN** widget ukazuje hore „ABANDON“ a pod ním „?“

#### Scenario: Skrytá fráza
- **GIVEN** widget má režim „Hide phrase“
- **WHEN** aktuálna karta je „abandon“ / „opustiť“ a nie je odkrytá
- **THEN** widget ukazuje hore „OPUSTIŤ“ a pod ním „?“

### Requirement: Smer otázky v režime Random
V režime „Random“ MUST mať každá karta náhodne skrytý buď preklad, alebo frázu. Voľba MUST byť nezávislá pre každý interval striedania a MUST byť určená aktuálnym cyklom a intervalom, takže reload widgetu ju MUST NOT zmeniť. Všetky widgety v režime „Random“ MUST mať v tom istom intervale skrytú tú istú časť karty.

#### Scenario: Reload nezmení smer
- **GIVEN** widget v režime „Random“ ukazuje „OPUSTIŤ“ a „?“
- **WHEN** systém widget obnoví v tom istom intervale
- **THEN** widget naďalej ukazuje „OPUSTIŤ“ a „?“

#### Scenario: Dva widgety v režime Random
- **GIVEN** používateľ má na home screene dva widgety v režime „Random“
- **WHEN** sa zobrazí ďalšia karta
- **THEN** oba widgety majú skrytú tú istú časť karty

#### Scenario: Oba smery sa vyskytujú
- **GIVEN** widget má režim „Random“ a aktívny deck má aspoň 20 kariet
- **WHEN** uplynie 20 intervalov
- **THEN** widget za ten čas mal skrytý preklad aj frázu

### Requirement: Odkrytie odpovede ťuknutím
Kým je odpoveď skrytá, ťuknutie kdekoľvek na widget MUST odkryť odpoveď na mieste znaku „?“ bez otvorenia appky a bez zmeny rozloženia. Odkrytie MUST NOT zmeniť zobrazenú kartu ani striedanie kariet. Odkrytú odpoveď MUST NOT byť možné znova skryť. Ťuknutie na widget s odkrytou odpoveďou alebo v režime „Show all“ MUST otvoriť appku ako doteraz.

#### Scenario: Odkrytie prekladu
- **GIVEN** widget v režime „Hide translation“ ukazuje „ABANDON“ a „?“
- **WHEN** používateľ ťukne na widget
- **THEN** widget ukazuje „ABANDON“ a pod ním „opustiť“ a appka sa neotvorí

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
- **THEN** nová karta má na mieste prekladu „?“

#### Scenario: Nový cyklus po zmene decku
- **GIVEN** widget v režime „Hide translation“ má odkrytú odpoveď
- **WHEN** používateľ zmení aktívny deck
- **THEN** widget ukazuje kartu z nového decku s „?“ na mieste prekladu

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
