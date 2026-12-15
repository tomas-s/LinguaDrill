# Tasks

## 1. Zahalená odpoveď

- [x] 1.1 Pridať do `LinguaDrillExtension/LinguaDrillEntryView.swift` privátny `VeiledAnswer(isSmall:color:)` s kapsulou 92 × 24 / 124 × 30 pt, výplňou s opacitou 0.10 a rozmazaným pevným návnadovým textom orezaným do kapsuly (design.md, rozhodnutia 1 a 2). View nesmie dostať odpoveď ako vstup. Overiť build cez `xcodebuild -scheme LinguaDrill -destination 'generic/platform=iOS Simulator' build`
- [x] 1.2 V `HomeScreenView` nahradiť `Text(entry.isHidden ? "?" : entry.answer)` prepínaním medzi `VeiledAnswer` a `Text(entry.answer)` s `.transition(.opacity)` (rozhodnutie 5), upraviť komentár nad ním a komentár pri `isHidden` v `Provider.swift`. Overiť v simulátore malý aj stredný widget v „Hide translation“ („ABANDON“ + zahalená odpoveď) aj „Hide phrase“ („OPUSTIŤ“ + zahalená odpoveď) a že karty „go“ / „ísť“ a „nevertheless“ / „napriek tomu však“ majú rovnako veľkú kapsulu
- [x] 1.3 Overiť v simulátore ťuknutie: odpoveď sa objaví na mieste kapsuly, appka sa neotvorí, pri karte bez sample otázka ostane na mieste a pri karte so sample sa sample objaví až po odkrytí
- [x] 1.4 Overiť kapsulu v simulátore na všetkých 10 štýloch, najmä „Classic“ a „Navy & Gold“. Ak je na niektorom málo viditeľná, upraviť spoločnú konštantu opacity alebo polomer blur (design.md, Risks)

## 2. Tónované zobrazenie

- [x] 2.1 V `VeiledAnswer` čítať `widgetRenderingMode` a mimo `.fullColor` ukázať prázdnu kapsulu s rovnakými rozmermi a výraznejšou výplňou (rozhodnutie 3). Overiť v simulátore s tónovaným vzhľadom home screenu, že widget ukazuje prázdnu kapsulu a ťuknutie odkryje odpoveď

## 3. Prístupnosť a lokalizácia

- [x] 3.1 Dať kapsule `.accessibilityElement(children: .ignore)` a `.accessibilityLabel("Hidden answer")` a do `LinguaDrillExtension/Localizable.xcstrings` pridať „Hidden answer“ s prekladmi sk „Skrytá odpoveď“ a cs „Skrytá odpověď“ (rozhodnutie 4). Overiť cez Accessibility Inspector alebo VoiceOver v simulátore s jazykom zariadenia slovenčina, čeština a nemčina (anglicky), že sa návnadový text nečíta

## 4. Integračné overenie

- [x] 4.1 Overiť v simulátore, že „Random“, spoločné odkrytie na dvoch widgetoch a ďalšia karta po uplynutí intervalu fungujú ako predtým, len so zahalenou odpoveďou namiesto „?“; režim „Show all“ a lock screen widget sa nezmenili

## Workflow follow-up

- Po implementácii a kontrole archivovať change, aby sa delta spec premietla do `openspec/specs/widget-display/spec.md`.
