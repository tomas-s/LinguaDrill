# Tasks

## 1. Duplicity s vynechaním karty

- [x] 1.1 Pridať do `DeckStore` hľadanie deckov so zhodnou frázou s voliteľným vynechaním karty podľa `id` (design 6), so zachovaním doterajšieho volania. Overiť build a to, že warning vo formulári novej karty sa správa ako doteraz.

## 2. Formulár v režime úpravy

- [x] 2.1 Rozšíriť `AddEditCardView` o voliteľnú upravovanú kartu (design 1). Formulár sa predvyplní, titulok je „Edit Card“ a Save nahradí kartu na jej indexe so zachovaním `id`. Overiť v simulátore, že po úprave je karta na rovnakom mieste a pridanie novej karty funguje ako doteraz.
- [x] 2.2 Pridať detekciu zmien po normalizácii a podľa nej povoliť Save (design 2). Overiť scenáre „Bez zmeny“, „Po zmene“ a „Zmena vrátená späť“.
- [x] 2.3 Vo warningu „Already in“ v režime úpravy vynechať upravovanú kartu. Overiť scenáre požiadavky „Upozornenie na existujúce slovíčko pri úprave“.
- [x] 2.4 Pridať potvrdenie zahodenia zmien pre Cancel aj stiahnutie sheetu (design 3). Overiť v simulátore všetky štyri scenáre požiadavky „Zahodenie neuložených zmien“.
- [x] 2.5 Po uložení úpravy v aktívnom decku iba obnoviť widget, bez nového cyklu (design 7). Overiť, že widget ukazuje tú istú kartu s novým textom a odhalená odpoveď ostane odhalená.

## 3. Náhľad karty

- [x] 3.1 Vytvoriť `CardPreviewView` s kartou v štýle widgetu, riadkami „Deck“ a „Also in“ a tlačidlom „Edit“, ktoré otvorí formulár (design 4). Overiť scenáre požiadavky „Náhľad karty“ vrátane karty bez sample a skrytého „Also in“.
- [x] 3.2 Pridať „Delete Card“ s potvrdením „Delete this card?“, ktoré po zmazaní vráti do detailu decku a pri aktívnom decku začne nový cyklus (design 5). Overiť scenáre „Zmazanie karty“ a „Zrušenie mazania“.
- [x] 3.3 V `DeckDetailView` zmeniť riadky na `NavigationLink` do náhľadu a odstrániť `onDelete` aj `EditButton`. Overiť scenár „Bez potiahnutia a režimu úprav“ a to, že po uložení úpravy náhľad ukáže nové hodnoty.

## 4. Lokalizácia a integrácia

- [x] 4.1 Doplniť nové texty (design 8) do `LinguaDrill/Localizable.xcstrings` v en, sk a cs. Overiť, že po prepnutí jazyka v Settings sa náhľad, formulár aj dialógy zobrazia v zvolenom jazyku bez chýbajúcich prekladov.
- [x] 4.2 Prejsť celý tok v simulátore: zoznam, náhľad, úprava, Save, späť, zmazanie. Skontrolovať aj rýchle pridanie karty cez „Add Card“ a overiť, že build oboch targetov prejde bez varovaní.

## Workflow follow-up

- Po implementácii a kontrole archivovať zmenu `edit-card`, čím sa delta spec premietne do `openspec/specs/card-management/spec.md`.
