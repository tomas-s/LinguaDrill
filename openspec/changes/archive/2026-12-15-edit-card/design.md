# Design

## Context

Súčasný stav:
- `DeckDetailView` zobrazuje karty v `List` s `ForEach` a `onDelete`. Vľavo hore má `EditButton`. Riadky nikam nenavigujú.
- Detail decku je už vo vnútri `NavigationStack`, cez `NavigationLink` z `DeckListView`.
- `AddEditCardView(deckId:)` vie napriek názvu iba pridávať. Rovnaký formulár používa aj `QuickAddCardView`.
- Pole frázy aj prekladu má malé prvé písmeno a limity. Model `Card` normalizuje hodnoty v `init`.
- `DeckStore.decksContaining(phrase:)` vracia decky, ktoré obsahujú kartu so zhodnou frázou.
- Widget určuje aktuálnu kartu podľa `rotationSeed` a `rotationStart` a odhalené odpovede ukladá podľa slotu.
- Projekt nemá testovací target.

Požiadavky sú v `specs/card-management/spec.md`. Motivácia je v `proposal.md`.

## Goals / Non-Goals

**Goals:**
- Jeden formulár pre pridanie aj úpravu, aby limity, normalizácia a warning ostali na jednom mieste.
- Úprava nesmie zmeniť `id` karty ani jej poradie v decku.

**Non-Goals:**
- Pridanie testovacieho targetu.
- Zmeny vo widget extension. Widget po reloade načíta upravenú kartu sám.
- Zdieľaný komponent medzi náhľadom a widgetom. Náhľad iba napodobní vzhľad.

## Decisions

### 1. Režim formulára cez voliteľnú kartu
`AddEditCardView` dostane voliteľný parameter `card: Card?`:
- **Ak je `nil`:** formulár pridáva novú kartu ako doteraz.
- **Ak je zadaný:** formulár upravuje túto kartu:
  - stav sa inicializuje z jej hodnôt
  - titulok je „Edit Card“
  - Save nahradí kartu v `deck.cards` na jej indexe a ponechá jej `id`

`QuickAddCardView` a pridávanie z detailu decku sa nemenia.

*Alternatíva:* samostatný `EditCardView`. Zbytočne by duplikoval tri polia s limitmi, normalizáciou a warningom.

Fokus na poli frázy po otvorení ostáva aj v režime úpravy, aby sa formulár správal rovnako ako pri pridaní.

### 2. Detekcia zmeny
Pri otvorení si formulár zapamätá pôvodné hodnoty. Zmena sa porovnáva už po normalizácii, ktorú robí `Card.init`:
- fráza a preklad s malým prvým písmenom
- sample orezaný, prázdny sa berie ako `nil`

Z tohto porovnania vychádza `hasChanges`. Save je aktívny iba pri `hasChanges` a vyplnených povinných poliach. Vďaka tomu Save ostane neaktívny, ak používateľ zmenu vráti späť alebo pridá len medzery na koniec sample.

### 3. Zahodenie zmien
Pri `hasChanges` sa nastaví `.interactiveDismissDisabled(true)`. Cancel aj pokus o stiahnutie sheetu potom otvoria `confirmationDialog`. Pokus o stiahnutie sa rozpozná cez `UIAdaptivePresentationControllerDelegate.presentationControllerDidAttemptToDismiss(_:)`. Delegát sa na presentation controller sheetu napojí cez malý `UIViewControllerRepresentable`.

*Riziko:* SwiftUI nemá priame API na pokus o stiahnutie. Ak by delegát nebol spoľahlivý, záložné správanie je toto: stiahnutie je pri zmenách zablokované a sheet sa pri ňom iba „odpruží“. Dialóg potom ponúkne až Cancel.

### 4. Náhľad karty ako nový view
Nový `CardPreviewView(deckId:cardId:)` sa otvára cez `NavigationLink` z riadku v `DeckDetailView`. Šípku na riadku pridá `NavigationLink` sám.
- Kartu číta živo zo `store` podľa `cardId`, takže po uložení úpravy hneď ukáže nové hodnoty.
- Vzhľad karty napodobní widget so štýlom „Ivory & Ink“.
- Pod kartou je `List`/`Form` s riadkami „Deck“ a „Also in“ a s tlačidlom „Delete Card“ v role `.destructive`.
- Toolbar má tlačidlo „Edit“, ktoré otvorí `AddEditCardView(deckId:card:)` ako sheet.

Ak karta v `store` už neexistuje (napríklad sa zmazala), view sa zavrie.

*Alternatíva:* použiť aktuálny štýl widgetu z `WidgetSettings`. Pevný štýl je jednoduchší a náhľad nemá byť konfigurátor widgetu.

### 5. Mazanie
- „Delete Card“ otvorí `confirmationDialog` „Delete this card?“ s akciou „Delete“ v role `.destructive`.
- Po potvrdení sa karta odstráni z decku a `dismiss()` vráti používateľa do detailu decku.
- Obnovenie widgetu a nový cyklus pri aktívnom decku ostávajú ako pri doterajšom `deleteCards`.
- Z `DeckDetailView` sa odstráni `onDelete` aj `EditButton`.

### 6. Duplicity s vynechaním karty
`DeckStore.decksContaining(phrase:excluding:)` s voliteľným `excluding: UUID?` vynechá kartu s daným `id`. Pôvodná signatúra ostane ako volanie s `nil`.

Rovnakú funkciu použije:
- warning vo formulári úpravy
- riadok „Also in“ v náhľade, kde sa navyše odfiltruje deck samotnej karty, ak v ňom nie je iná karta s tou istou frázou

### 7. Widget po úprave
Ak je upravená karta v aktívnom decku, appka zavolá `WidgetCenter.shared.reloadAllTimelines()`, ale nezavolá `WidgetSettings.startNewRotation()`.

Keďže `seed`, `start` a poradie kariet ostanú, widget ukáže tú istú kartu v tom istom slote. Ostane aj odhalenie odpovede.

### 8. Lokalizácia
Nové texty v `Localizable.xcstrings` dostanú preklady do sk a cs:
- „Edit Card“
- „Delete Card“
- „Delete this card?“
- „Delete“
- „Discard changes to this card?“
- „Discard Changes“
- „Keep Editing“
- „Deck“
- „Also in“

Obsah karty sa neprekladá.

## Risks / Trade-offs

- [Rozpoznanie stiahnutia sheetu môže byť v SwiftUI krehké] → Ako záloha ostane zablokované stiahnutie a dialóg cez Cancel (rozhodnutie 3).
- [Bez swipe a režimu úprav je mazanie viacerých kariet pomalé] → Prijaté zámerne. Hromadné mazanie môže prísť samostatnou zmenou.
- [Používatelia zvyknutí na swipe ho nebudú mať] → Riadky so šípkou jasne ukazujú novú cestu cez náhľad.
- [Náhľad s pevným štýlom nemusí zodpovedať štýlu widgetu používateľa] → Ide len o orientačný náhľad obsahu.
