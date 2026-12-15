# Design

## Context

`HomeScreenView` (`LinguaDrillExtension/LinguaDrillEntryView.swift`) vykresľuje odpoveď jedným `Text`: `entry.isHidden ? "?" : entry.answer`. Používa písmo `AvenirNext-Italic` 15 / 19 pt (malý / stredný widget), `lineLimit(2)`, `minimumScaleFactor(0.6)` a `.contentTransition(.opacity)`. Keď je odpoveď skrytá, celý obsah je zabalený do `Button(intent: RevealCardIntent)`. Sample je pri skrytej odpovedi `nil` už v `CardTimeline`, takže sa ho táto zmena netýka. Farby dáva `WidgetStyle.text`. Lokalizácia extension je v `LinguaDrillExtension/Localizable.xcstrings` (en, sk, cs) a riadi sa jazykom zariadenia.

Varianty sme porovnali vo vizuálnom náhľade (artifact „Skrytá odpoveď vo widgete“) a vybrali sme E, matné sklo. Požiadavky sú v `specs/widget-display`, motivácia v `proposal.md`.

## Goals / Non-Goals

**Goals:**
- Zahalená odpoveď je jeden samostatný view, ktorý nedostáva odpoveď ako vstup. Únik dĺžky odpovede je tak vylúčený už tým, ako je kód poskladaný.
- Rozmery kapsuly sú konštanty odvodené od veľkosti widgetu, nie od obsahu.

**Non-Goals:**
- Žiadne zmeny v `FlashEntry`, `CardTimeline`, `RevealCardIntent` ani v nastaveniach.
- Žiadna nová voľba v „Edit Widget“ (intenzita blur a podobne).
- Vlastná animácia odkrytia. Ostáva systémový prechod pri reloade.

## Decisions

### 1. Samostatný `VeiledAnswer` view bez prístupu k odpovedi
V `LinguaDrillEntryView.swift` pribudne privátny `VeiledAnswer(isSmall:color:)`. `HomeScreenView` ho ukáže namiesto `Text` s odpoveďou, keď platí `entry.isHidden`. View odpoveď nedostane, takže nemôže nijako ovplyvniť jeho tvar ani obsah.

*Alternatíva:* `.blur` alebo `.redacted(reason: .placeholder)` priamo na `Text(entry.answer)`. Zamietnuté: zachová dĺžku a tvar slova a krátke slová sa dajú aj prečítať, čo porušuje požiadavku „Skrytá odpoveď“.

### 2. Tvar a rozmery
- Kapsula `Capsule()` s `frame` 92 × 24 pt pre malý widget a 124 × 30 pt pre stredný. To zodpovedá náhľadu a približne výške jedného riadku odpovede, takže odkrytie bez sample neposunie otázku (scenár „Otázka sa pri odkrytí neposunie“).
- Výplň kapsuly je farba textu štýlu s opacitou 0.10.
- Vnútri je `Text(decoy)` písmom odpovede, farbou textu s opacitou 0.85, `.blur(radius: 3.5)`, `lineLimit(1)`, `fixedSize()`, celé orezané `.clipShape(Capsule())`. Orez zabráni tomu, aby rozmazanie presahovalo kapsulu.
- `decoy` je konštanta (napr. „hidden word“), ktorá sa neprekladá: po rozmazaní nie je čitateľná a preklad by len pridal reťazce do katalógu.

*Alternatíva:* skutočný materiál (`.ultraThinMaterial`). Zamietnuté: vo widgete sa materiál nespráva ako sklo nad pozadím, výsledok závisí od systému a ťažko sa ladí so štýlmi.

### 3. Tónované zobrazenie podľa `widgetRenderingMode`
`VeiledAnswer` číta `@Environment(\.widgetRenderingMode)`. Pri `.fullColor` ukáže kapsulu s rozmazaným textom, inak (`.accented`, `.vibrant`) iba kapsulu s rovnakými rozmermi a opacitou výplne zhruba 0.25, aby bola v jednofarebnom zobrazení viditeľná. Hodnota `.vibrant` sa týka lock screenu, ktorý kvíz nemá, ale vetva s prázdnou kapsulou je pre ňu bezpečná.

*Alternatíva:* nechať blur aj v tónovanom režime. Zamietnuté rozhodnutím používateľa: blur sa v jednofarebnom zobrazení zlieva do škvrny.

### 4. Prístupnosť
Kapsula dostane `.accessibilityElement(children: .ignore)` a `.accessibilityLabel(Text("Hidden answer"))`. Návnadový text tak VoiceOver nikdy neprečíta. Reťazec „Hidden answer“ pribudne do `LinguaDrillExtension/Localizable.xcstrings` s prekladmi sk „Skrytá odpoveď“ a cs „Skrytá odpověď“.

### 5. Prechod pri odkrytí
`.contentTransition(.opacity)` sa dnes uplatňuje na zmenu textu v jednom `Text`. Keďže kapsula a text budú dva rôzne views, na prepínaní medzi nimi bude `.transition(.opacity)`. Výsledkom je to isté prelínanie pri reloade po ťuknutí.

## Risks / Trade-offs

- [Výplň s opacitou 0.10 môže byť na „Classic“ (sivá na čiernej) málo viditeľná] → Overiť v simulátore na všetkých 10 štýloch. Ak treba, zvýšiť opacitu jednou konštantou pre všetky štýly, nie pre každý štýl zvlášť.
- [Blur v snapshote widgetu môže vyzerať inak ako v prehliadači] → Polomer je jedna konštanta, ktorá sa doladí v simulátore. Návnadový text je pevný, takže doladenie nemá vplyv na únik informácie.
- [Kapsula s pevnou výškou nemusí presne sedieť na výšku riadku odpovede po `minimumScaleFactor`] → Na odchýlke pár bodov nezáleží, scenár neposunutia platí pre bežnú jednoriadkovú odpoveď.
