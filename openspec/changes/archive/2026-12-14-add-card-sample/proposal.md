# Proposal

## Why

Karta dnes obsahuje len frázu a preklad. Slovíčko sa tak učí bez kontextu a používateľ z widgetu nevidí, ako sa reálne používa. Krátka ukážková veta priamo na widgete pomôže zapamätať si význam aj použitie.

## What Changes

- Karta dostane nové nepovinné pole sample, teda ukážkovú vetu s najviac 100 znakmi. Prvé písmeno sa na sample nemení na malé.
- Formulár novej karty dostane pole „Sample“ s počítadlom „počet/100“ a s placeholderom s ukážkovou vetou. Quick add používa ten istý formulár, takže pole dostane tiež.
- Import JSON prijme voliteľné pole `sample` pri každej karte. Sample dlhší ako 100 znakov zamietne celý import, rovnako ako príliš dlhá fráza alebo preklad.
- Sample sa zobrazuje na malom aj strednom home screen widgete, pod odpoveďou. Lock screen widget sa nemení.
- V kvízových režimoch je sample skrytý, kým je skrytá odpoveď, či už ide o frázu alebo preklad. Po odkrytí a v režime „Show all“ sa zobrazí celý.
- Existujúce uložené karty sa načítajú bez sample a widget ich zobrazí ako dnes.
- Mimo rozsahu: úprava existujúcich kariet, nová veľkosť widgetu (veľký widget), zobrazenie sample v zozname kariet v appke a na lock screene, čiastočné skrytie slovíčka vo vete.

## Capabilities

### New Capabilities

_Žiadne._

### Modified Capabilities

- `card-management`: nové nepovinné pole sample vo formulári karty, limit 100 znakov s počítadlom a výnimka z pravidla malého prvého písmena.
- `deck-import`: voliteľné pole `sample` v importovanom súbore a zamietnutie importu pri sample dlhšom ako 100 znakov.
- `widget-display`: zobrazenie sample na home screen widgetoch a jeho skrytie, kým je skrytá odpoveď.

## Impact

- `Shared/Models/Card.swift`: nové voliteľné pole `sample` so spätne kompatibilným dekódovaním uložených dát.
- `LinguaDrill/Views/AddEditCardView.swift`: nová sekcia „Sample“ s počítadlom a placeholderom.
- `LinguaDrill/Views/SettingsView.swift`: `ImportedCard` s voliteľným `sample` a kontrola jeho dĺžky.
- `LinguaDrillExtension/Provider.swift`: `FlashEntry` nesie sample, ktorý sa má zobraziť, podľa stavu odkrytia.
- `LinguaDrillExtension/LinguaDrillEntryView.swift`: riadok sample v malom aj strednom widgete.
- `LinguaDrill/Localizable.xcstrings`: nadpis „Sample“ a chyba importu v en, sk, cs.
- `samples/english-vocab.json`: ukážka poľa `sample`.
