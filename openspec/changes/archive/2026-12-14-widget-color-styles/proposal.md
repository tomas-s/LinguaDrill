# Proposal

## Why

Home screen widget má dnes jediný vzhľad, čierne pozadie so sivým textom. Nie ku každej tapete sa hodí a používateľ si ho nemôže prispôsobiť. Súčasný štýl je obľúbený, preto ostáva ako predvolený. K nemu pribudnú ďalšie farebné varianty s rovnakým písmom a rozložením.

## What Changes

- Home screen widget ponúkne v „Edit Widget“ voľbu „Style“ s 10 farebnými variantmi štýlu Classic: Classic (predvolený, dnešný vzhľad), Ivory & Ink, Forest & Sand, Terracotta, Navy & Gold, Blush & Burgundy, Sage & Charcoal, Mocha Mousse, Klein Blue, Lavender & Plum. Každý widget má vlastnú voľbu.
- Varianty menia iba farbu pozadia a textu. Písmo, veľkosti a rozloženie ostávajú. Každá kombinácia má kontrast textu aspoň 4,5:1.
- Widget sa rozdelí na dva: home screen widget (malý, stredný) s voľbou štýlu a samostatný lock screen widget bez voľby. **BREAKING**: lock screen widgety umiestnené pred aktualizáciou treba pridať znova; home screen widgety ostanú a dostanú štýl Classic.
- Minimálna verzia iOS sa zvyšuje zo 16 na 17 (voľba vo widgete vyžaduje App Intents konfiguráciu). **BREAKING** pre zariadenia s iOS 16.
- Mimo rozsahu: farby na lock screene (systém ho vykresľuje jednofarebne), iné rozloženia (DUO zamietnuté), interaktívny QUIZ (neskoršia zmena), farba podľa decku.

## Capabilities

### New Capabilities

_Žiadne._

### Modified Capabilities

- `widget-display`: dva samostatné widgety namiesto jedného, voľba farebného štýlu pre home screen widget, farby home screenu podľa zvoleného štýlu.

## Impact

- `project.yml` — `deploymentTarget` iOS 17.0, regenerácia `LinguaDrill.xcodeproj`.
- `LinguaDrillExtension/LinguaDrillBundle.swift` — dva widgety: home s `AppIntentConfiguration`, lock so `StaticConfiguration`; odstránenie vetiev pre iOS 16.
- `LinguaDrillExtension/Provider.swift` — timeline provider pre home s konfiguračným intentom.
- Nový súbor so štýlmi (`AppEnum` + farby) a konfiguračným intentom v extension.
- `LinguaDrillExtension/LinguaDrillEntryView.swift` — farby podľa štýlu.
- `LinguaDrillExtension/Localizable.xcstrings` — názvy štýlov a voľby „Style“ v en, sk, cs.
- Súvisí so zmenou `shuffle-widget-rotation`, ktorá mení obsah timeline. Zmeny sú nezávislé, ale obe upravujú `Provider.swift`.
