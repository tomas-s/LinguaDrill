# Tasks

## 1. Stav odkrytia a smer otázky

- [x] 1.1 Pridať do `WidgetSettings` `revealedKey: String?` a pomocnú funkciu na zostavenie kľúča `"<seed>:<start>:<slot>"` z `rotationSeed`, `rotationStart` a slotu (design.md, rozhodnutie 2); overiť build cez `xcodebuild -scheme LinguaDrill -destination 'generic/platform=iOS Simulator' build`
- [x] 1.2 Pridať do `RotationSchedule` `hidesPhrase(atSlot:) -> Bool` s generátorom `SplitMix64` oddeleným soľou od zamiešania kariet (rozhodnutie 4); overiť jednorazovým skriptom v scratchpade, ktorý skompiluje `RotationSchedule.swift`, že pre ten istý seed a slot vracia vždy rovnakú hodnotu a že na 1000 slotoch je podiel oboch smerov približne 50 %
- [x] 1.3 Pridať `RevealCardIntent` do `Shared/Intents` s parametrom `key`, ktorý v `perform()` iba uloží `WidgetSettings.revealedKey` a neotvára appku (rozhodnutie 3); overiť build oboch targetov

## 2. Konfigurácia režimu

- [x] 2.1 Pridať `WidgetMode: String, AppEnum` (`showAll`, `hideTranslation`, `hidePhrase`, `random`) s `caseDisplayRepresentations` „Show all“, „Hide translation“, „Hide phrase“, „Random“ a do `StyleConfigurationIntent` parameter `@Parameter(title: "Mode", default: .showAll)`; overiť v simulátore, že „Edit Widget“ home widgetu ukazuje „Style“ aj „Mode“ a lock widget žiadnu z nich
- [x] 2.2 Doplniť do `LinguaDrillExtension/Localizable.xcstrings` „Mode“ a názvy režimov s prekladmi sk a cs z design.md (rozhodnutie 7); overiť v simulátore s jazykom zariadenia slovenčina a čeština

## 3. Timeline a vzhľad

- [x] 3.1 Zmeniť `FlashEntry` na `question`, `answer`, `isHidden`, `revealKey` a v `CardTimeline` určiť pre každý slot smer podľa režimu a `isHidden` podľa `revealedKey` (rozhodnutie 5); lock provider a placeholder používajú „Show all“; overiť build a v simulátore, že lock widget a home widget v „Show all“ vyzerajú rovnako ako pred zmenou
- [x] 3.2 V `HomeScreenView` vykresliť otázku hore v štýle frázy a odpoveď alebo „?“ dolu v štýle prekladu; pri `isHidden` obaliť celý widget do `Button(intent: RevealCardIntent(key:))` s `.buttonStyle(.plain)` (rozhodnutie 6); overiť v simulátore malý aj stredný widget pre „Hide translation“ („ABANDON“ / „?“) a „Hide phrase“ („OPUSTIŤ“ / „?“) a že dlhá fráza aj dlhý preklad sa na mieste otázky zmestia do 3 / 2 riadkov
- [x] 3.3 Overiť v simulátore ťuknutie: skrytá karta sa odkryje bez otvorenia appky a rozloženie sa nezmení; ďalšie ťuknutie otvorí appku; ťuknutie na prázdny stav otvorí appku

## 4. Integračné overenie

- [x] 4.1 Overiť v simulátore spoločné odkrytie: widgety s „Hide translation“ a „Hide phrase“ vedľa seba, ťuknutie na jeden odkryje oba; widget v „Show all“ ostáva bez zmeny
- [x] 4.2 Overiť v simulátore, že odkrytie nezmení kartu ani striedanie a že po uplynutí intervalu (najkratší interval, prípadne posunutý čas simulátora) je ďalšia karta znova skrytá
- [x] 4.3 Overiť v simulátore, že po odkrytí a zmene aktívneho decku, intervalu alebo pridaní karty je karta nového cyklu skrytá
- [x] 4.4 Overiť v simulátore „Random“: dva widgety v režime „Random“ majú v tom istom intervale rovnaký smer a reload widgetu (napríklad zmena štýlu) smer nezmení
- [x] 4.5 Overiť prechod: s predošlou verziou umiestniť home widget so štýlom „Navy & Gold“, nainštalovať novú verziu a skontrolovať, že má režim „Show all“ a štýl ostal
