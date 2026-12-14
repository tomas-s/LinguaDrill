# Design

## Context

Formulár novej karty je jeden `AddEditCardView(deckId:)` a používa ho detail decku (`DeckDetailView`) aj rýchle pridanie (`QuickAddCardView`). Formulár má `DeckStore` ako `@EnvironmentObject`, takže vidí všetky decky v pamäti (`store.decks`). Fráza sa už počas písania normalizuje (malé prvé písmeno, orezanie na 40 znakov) a uložené frázy majú tiež malé prvé písmeno. Projekt nemá testovací target. Texty obrazoviek sú v `LinguaDrill/Localizable.xcstrings` (en, sk, cs) a jazyk obrazoviek appky sa dá prepnúť v Settings.

Požiadavky sú v `specs/card-management/spec.md`.

## Goals / Non-Goals

**Goals:**
- Jedno miesto s logikou zhody frázy, nezávislé od SwiftUI, aby sa dalo neskôr znovu použiť (napr. pri importe) a otestovať.
- Warning reaguje okamžite počas písania bez viditeľného oneskorenia.

**Non-Goals:**
- Pridanie testovacieho targetu do projektu.
- Indexovanie alebo cache fráz — počet kariet je malý (stovky až nízke tisíce).
- Akékoľvek zmeny vo widget extension.

## Decisions

### 1. Vyhľadanie zhody ako metóda `DeckStore`
`DeckStore.decksContaining(phrase:) -> [Deck]` vráti decky v poradí `store.decks`, ktoré majú aspoň jednu kartu so zhodnou frázou (každý deck najviac raz). Zhodu zabezpečí pomocná funkcia na `String` v `Shared/Models/Card.swift` vedľa `lowercasingFirstLetter()`, napr. `matchesPhrase(_:)`: obe strany orezané o `.whitespaces`, porovnanie `compare(_, options: .caseInsensitive) == .orderedSame` (rozlišuje diakritiku, lebo nepoužije `.diacriticInsensitive`). Prázdny orezaný vstup vráti prázdny zoznam.

*Alternatíva:* logika priamo vo view — jednoduchšie, ale nedá sa znovu použiť ani otestovať bez UI. *Alternatíva:* `Set` normalizovaných fráz — zbytočné pri tejto veľkosti dát.

### 2. Výpočet ako computed property vo view
`AddEditCardView` bude mať `private var duplicateDecks: [Deck] { store.decksContaining(phrase: phrase) }`. Keďže `phrase` je `@State` a `store` je `ObservableObject`, SwiftUI warning prepočíta pri každej zmene frázy aj deckov. Lineárny prechod cez všetky karty je pri očakávanej veľkosti dát zanedbateľný.

*Alternatíva:* `onChange` + `@State` s výsledkom — viac stavu, ktorý sa môže rozísť so zdrojom.

### 3. Zobrazenie ako footer sekcie „Phrase“
Warning sa zobrazí vo `footer` sekcie „Phrase“: ikona `exclamationmark.triangle.fill` a text „Already in: \(names)“ v oranžovej/žltej farbe (`.orange`), kde `names` sú názvy deckov spojené „, “. Footer je natívne miesto pre pomocný text poľa vo `Form` a nerozbije `HStack` s počítadlom. Tlačidlo Save ostáva riadené len doterajšou podmienkou (neprázdna fráza a preklad).

*Alternatíva:* alert pri Save — používateľ zvolil inline warning.

### 4. Lokalizácia
Interpolovaný `Text("Already in: \(names)")` vytvorí v String Catalogu kľúč `Already in: %@`. Pridajú sa preklady sk („Už je v: %@“) a cs („Už je v: %@“). Keďže ide o text obrazovky appky, riadi sa voľbou jazyka v appke rovnako ako ostatné texty formulára. Názvy deckov sa neprekladajú.

## Risks / Trade-offs

- [Dlhý zoznam deckov vo warningu] → Footer sa zalomí na viac riadkov; pri bežnom počte deckov je to prijateľné, bez skracovania.
- [Warning nerozlišuje rôzne významy rovnakého slova v rôznych deckoch] → Zámerne len informatívny; používateľ môže uložiť aj tak.
- [Bez automatických testov] → Overenie manuálne v simulátore podľa scenárov v spec; logika zhody je izolovaná, aby sa dala otestovať po pridaní testovacieho targetu.
