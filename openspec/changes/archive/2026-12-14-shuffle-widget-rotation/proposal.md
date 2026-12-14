# Proposal

## Why

Widget dnes ukazuje karty vždy v poradí decku a pri každom reloade (pridanie karty, zmena decku, koniec cyklu) začne znova od prvej karty. Používateľ tak vidí začiatok decku oveľa častejšie než koniec a poradie sa dá naučiť naspamäť. Zároveň nemá možnosť mať na lock screene a home screene rôzne slovíčka, hoci by tak videl viac slovíčok naraz.

## What Changes

- Karty sa vo widgete striedajú v náhodnom poradí: v každom cykle sa ukáže každá karta aktívneho decku práve raz, potom sa deck zamieša nanovo. Tá istá karta sa nikdy neukáže dvakrát za sebou (ak má deck aspoň 2 karty).
- Aktuálna karta je určená časom od začiatku cyklu, nie okamihom, kedy systém widget obnoví. Reload widgetu teda nevráti striedanie na začiatok. **BREAKING** voči dnešnému správaniu „po reloade od prvej karty“.
- Zmena aktívneho decku, zmena intervalu a pridanie či zmazanie karty v aktívnom decku začnú nový náhodný cyklus (nie od prvej karty).
- Nový prepínač „Sync Lock & Home Screen“ v Settings v sekcii „Widget“, predvolene zapnutý. Pri vypnutí ukazuje lock screen iné slovíčko než home screen, posunuté o polovicu cyklu.
- Mimo rozsahu: farebné štýly widgetu (samostatná zmena `widget-color-styles`), interaktívny QUIZ widget, nastavenie pre každý widget zvlášť.

## Capabilities

### New Capabilities

_Žiadne._

### Modified Capabilities

- `widget-rotation`: náhodné striedanie bez opakovaní namiesto postupného, karta určená časom, nový cyklus pri zmenách, prepínač synchronizácie lock a home screenu.
- `widget-display`: požiadavka „Všetky widgety ukazujú tú istú kartu“ platí len pri zapnutej synchronizácii.
- `card-management`: po pridaní alebo zmazaní karty v aktívnom decku sa začne nový náhodný cyklus namiesto prvej karty.

## Impact

- `LinguaDrillExtension/Provider.swift` — nový výpočet timeline podľa času a plochy (lock / home).
- `Shared/Storage/WidgetSettings.swift` — nahradenie `currentCardIndex` stavom rotácie (seed, začiatok) a nastavením synchronizácie.
- Nový zdieľaný modul s deterministickým plánom rotácie v `Shared/`.
- `SettingsView.swift`, `AddEditCardView.swift`, `DeckDetailView.swift`, `DeckListView.swift` — namiesto nulovania indexu spustia nový cyklus.
- `LinguaDrill/Localizable.xcstrings` — text prepínača v en, sk, cs.
- Uložený kľúč `currentCardIndex` v App Group sa prestane používať; nie je potrebná migrácia.
