# Design

## Context

Home widget (kind `"LinguaDrill"`) používa `AppIntentConfiguration` so `StyleConfigurationIntent` (`LinguaDrillExtension/WidgetStyle.swift`), ktorý má jediný parameter `style`. Lock widget (`"LinguaDrillLock"`) má `StaticConfiguration`. Kartu pre daný čas počíta `CardTimeline` (`Provider.swift`) cez `RotationSchedule`: `slot = floor((now - rotationStart) / interval)` a poradie kariet je určené z `rotationSeed`. Pri každom novom cykle (zmena decku, intervalu, pridanie alebo zmazanie karty) volá appka `WidgetSettings.startNewRotation()`, ktorý nastaví nový seed a `rotationStart = now`. Sloty sa preto začínajú znova od 0. Stav zdieľaný medzi appkou a extension je v App Group `UserDefaults` (`WidgetSettings`). Minimálna verzia je iOS 17, takže `Button(intent:)` vo widgete je k dispozícii.

Požiadavky: `specs/widget-display`. Motivácia: `proposal.md`.

## Goals / Non-Goals

**Goals:**
- Stav odkrytia je jediná hodnota v App Group, ktorú netreba resetovať pri žiadnej zmene v appke.
- Smer otázky aj stav odkrytia sú čisté funkcie času a uloženého stavu, takže pravidlo „karta je daná časom, nie reloadom“ platí ďalej.
- Existujúce widgety nevyžadujú migráciu.

**Non-Goals:**
- Stav pre jednotlivé inštancie widgetu.
- Animácia odkrytia nad rámec systémového prechodu pri reloade.

## Decisions

### 1. Režim ako druhý parameter existujúceho intentu
Pribudne `WidgetMode: String, AppEnum` (`showAll`, `hideTranslation`, `hidePhrase`, `random`) a do `StyleConfigurationIntent` parameter `@Parameter(title: "Mode", default: .showAll) var mode`. Názov typu intentu sa nemení, takže uložené konfigurácie existujúcich widgetov ostanú platné a nový parameter dostane predvolenú hodnotu.

*Alternatíva:* nový samostatný intent alebo widget. Zamietnuté: používateľ zvolil voľbu v „Edit Widget“ a nový intent by existujúce konfigurácie zahodil.

### 2. Identita odkrytej karty = `(rotationSeed, rotationStart, slot)`
`WidgetSettings` dostane `revealedKey: String?` vo formáte `"<seed>:<start>:<slot>"`. Karta je odkrytá práve vtedy, keď sa jej kľúč zhoduje s uloženým. Samotné číslo slotu nestačí: po `startNewRotation()` sa sloty začínajú od 0, takže slot 4 nového cyklu by sa zhodoval so slotom 4 starého a nová karta by bola odkrytá hneď. Seed a štart cyklu tento prípad vylučujú bez toho, aby bolo treba stav mazať pri každej zmene v appke. Synchronizácia lock a home sa do kľúča nezapočítava, lebo kvíz je iba na home screene, ktorý offset nemá.

*Alternatíva:* mazať `revealedKey` v `startNewRotation()`. Zamietnuté: funguje, ale spolieha sa na to, že každá cesta k novému cyklu ide cez túto funkciu. Kľúč s identitou cyklu je odolný aj voči budúcim cestám.
*Alternatíva:* ID karty. Zamietnuté: tá istá karta sa vráti v ďalšom cykle a bola by stále odkrytá.

### 3. `RevealCardIntent` nesie kľúč z vykresleného entry
`RevealCardIntent: AppIntent` má parameter `key: String`, ktorý doplní view z entry. `perform()` iba uloží `WidgetSettings.revealedKey = key`. Nepoužíva `openAppWhenRun`. WidgetKit po `perform()` spoľahlivo obnoví iba ťuknutý widget, preto `perform()` volá aj `WidgetCenter.shared.reloadTimelines(ofKind: "LinguaDrill")`, aby sa odkrytie prejavilo na všetkých home widgetoch. Kľúč sa neodvodzuje z času v `perform()`: ak by používateľ ťukol na starý entry tesne po hranici slotu, odkryla by sa nová karta, ktorú ešte nevidel. Intent bude v `Shared/Intents`, pri `AddCardIntent`, a musí byť v targete extension.

### 4. Smer pre „Random“ z vlastného generátora
`RotationSchedule` dostane `hidesPhrase(atSlot:) -> Bool`, ktorý vezme jeden bit zo `SplitMix64(seed: rotationSeed ^ slot·K ^ SALT)`. Soľ ho oddelí od generátora poradia kariet, takže smer nezávisí od zamiešania. Výsledok je deterministický pre slot, pre každý slot nezávislý (R1) a rovnaký pre všetky widgety.

### 5. Entry nesie otázku, odpoveď a stav
`FlashEntry` nahradí `phrase`/`translation` poľami `question`, `answer`, `isHidden` a `revealKey`. `CardTimeline` dostane režim z konfigurácie a pre každý slot timeline určí smer (podľa režimu alebo `hidesPhrase`) a `isHidden = mode != .showAll && key != WidgetSettings.revealedKey`. V „Show all“ je otázkou fráza a odpoveď je vždy odkrytá. Lock provider použije „Show all“, takže jeho vzhľad sa nemení. Placeholder a prázdny stav sú vždy odkryté a bez tlačidla.

### 6. Celý widget ako tlačidlo, iba keď je odpoveď skrytá
`HomeScreenView` vykreslí obsah raz (otázka hore, odpoveď alebo „?“ dolu). Ak `isHidden`, obalí ho do `Button(intent: RevealCardIntent(key:))` s `.buttonStyle(.plain)` a s rámom cez celú plochu widgetu. Odkrytý entry tlačidlo nemá, takže ťuknutie otvorí appku ako doteraz. „?“ má písmo odpovede a farbu štýlu, takže kontrastnú požiadavku spĺňa bez úprav. Vďaka tomu, že nemá tvar ani šírku odpovede, nič neprezrádza.

### 7. Lokalizácia
Preklady (sk / cs): Mode → Režim / Režim; Show all → Zobraziť všetko / Zobrazit vše; Hide translation → Skryť preklad / Skrýt překlad; Hide phrase → Skryť frázu / Skrýt frázi; Random → Náhodne / Náhodně. Zapíšu sa do `Localizable.xcstrings` v extension a riadia sa jazykom zariadenia rovnako ako „Style“.

## Risks / Trade-offs

- [Medzi ťuknutím a reloadom môže byť krátke oneskorenie] → Systémové správanie interaktívnych widgetov, akceptované. Pre plynulejší prechod pridať `.contentTransition(.opacity)` alebo podobný systémový prechod na odpoveď.
- [Ťuknutie na starý entry po hranici slotu] → Kľúč ide z vykresleného entry, takže sa odkryje karta, ktorú používateľ videl. Po reloade je už aktuálna karta, ktorá ostáva skrytá.
- [V režime „Show all“ a na lock screene musí ostať vzhľad úplne rovnaký] → Pokryté scenármi v specs; overiť vizuálne pred a po.
- [`revealedKey` ostane uložený navždy] → Je to jeden krátky reťazec; pri ďalšom odkrytí sa prepíše.

## Migration Plan

Nie je potrebná. Existujúce home widgety dostanú `mode = .showAll` z predvolenej hodnoty parametra. `revealedKey` chýba, takže sa správa ako „nič nie je odkryté“. Návrat k predchádzajúcej verzii nič neporuší, nový parameter a kľúč sa iba ignorujú.
