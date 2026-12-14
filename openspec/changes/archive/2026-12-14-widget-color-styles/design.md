# Design

## Context

Dnes je jeden widget `LinguaDrill` (kind `"LinguaDrill"`) so `StaticConfiguration` pre `.accessoryRectangular`, `.systemSmall` a `.systemMedium` (`LinguaDrillExtension/LinguaDrillBundle.swift`). Home vzhľad je v `HomeScreenView` (`LinguaDrillEntryView.swift`): pozadie `Color.black` cez `widgetBackground(homeScreen:)`, text `Color(white: 0.76)` (= `#C2C2C2`), fonty AvenirNext. Projekt cieli na iOS 16 (`project.yml`, generuje sa cez XcodeGen). Extension má vlastný `Localizable.xcstrings`.

Požiadavky: `specs/widget-display`. Motivácia: `proposal.md`.

## Goals / Non-Goals

**Goals:**
- Štýl je dátová tabuľka (názov, pozadie, text), nie viac view. Nový štýl = jeden riadok.
- Existujúce home screen widgety prežijú aktualizáciu.

**Non-Goals:**
- Zmeny vzhľadu lock screenu.
- Prenos štýlu medzi widgetmi alebo globálne nastavenie v appke.

## Decisions

### 1. Dva widgety, home ponecháva pôvodný kind
Home widget si ponechá kind `"LinguaDrill"` a prejde na `AppIntentConfiguration` s rodinami `.systemSmall`, `.systemMedium`. Existujúce home inštancie sa tak zachovajú a intent dostane predvolenú hodnotu (Classic). Lock widget dostane nový kind `"LinguaDrillLock"` so `StaticConfiguration` iba pre `.accessoryRectangular`. Staré lock inštancie (kind `"LinguaDrill"`) prestanú byť podporované a treba ich pridať znova, čo používateľ odsúhlasil.

*Alternatíva:* jeden widget s `AppIntentConfiguration` pre všetky rodiny. Zamietnuté: voľba „Style“ by sa ukazovala aj na lock screene bez efektu. *Alternatíva:* ponechať kind pre lock a nový kind pre home. Zamietnuté: home widgety sú viditeľnejšie a ich strata by bola horšia.

### 2. Konfigurácia cez App Intents (iOS 17)
`deploymentTarget` v `project.yml` sa zvýši na 17.0. V extension pribudne `WidgetStyle: String, AppEnum` s 10 prípadmi a `caseDisplayRepresentations` (`LocalizedStringResource`, preklady v extension `Localizable.xcstrings`) a `StyleConfigurationIntent: WidgetConfigurationIntent` s `@Parameter(title: "Style", default: .classic) var style`. Home provider bude `AppIntentTimelineProvider` a `FlashEntry` dostane pole `style`. Lock provider ostane `TimelineProvider`. Výpočet kariet bude zdieľaná funkcia, ktorú volajú oba providery, aby sa nezdvojoval (a aby sa na ňu dala napojiť `shuffle-widget-rotation`).

*Alternatíva:* SiriKit `IntentConfiguration` na iOS 16. Zamietnuté: zastarané, ťažkopádne, používateľ súhlasil so zvýšením verzie.

### 3. Paleta
Farby sú pevné hex hodnoty v `WidgetStyle` (`background`, `text`), kontrast overený výpočtom WCAG:

| Štýl | Pozadie | Text | Kontrast |
|---|---|---|---|
| Classic | `#000000` | `#C2C2C2` | 11.8 |
| Ivory & Ink | `#F4EFE6` | `#1F2A44` | 12.5 |
| Forest & Sand | `#1E3D33` | `#E8DCC4` | 8.7 |
| Terracotta | `#A3472D` | `#FBF1E3` | 5.4 |
| Navy & Gold | `#14213D` | `#FCA311` | 7.9 |
| Blush & Burgundy | `#F4D9D4` | `#6D1A36` | 8.5 |
| Sage & Charcoal | `#B9C7B0` | `#2B2F2E` | 7.7 |
| Mocha Mousse | `#7A5544` | `#FFF7EC` | 6.2 |
| Klein Blue | `#1F3FBF` | `#F5F0E1` | 7.3 |
| Lavender & Plum | `#E3DAF2` | `#3E1F5B` | 10.0 |

`HomeScreenView` dostane štýl a nahradí `Color.black` / `textColor` jeho farbami. `widgetBackground(homeScreen:)` sa zjednoduší na `containerBackground(_, for: .widget)` bez vetiev pre iOS 16.

### 4. Lokalizácia názvov
Preklady (sk / cs): Classic → Klasický / Klasický; Ivory & Ink → Slonovina a atrament / Slonovina a inkoust; Forest & Sand → Les a piesok / Les a písek; Terracotta → Terakota / Terakota; Navy & Gold → Námornícka a zlatá / Námořnická a zlatá; Blush & Burgundy → Ružová a bordová / Růžová a vínová; Sage & Charcoal → Šalvia a uhlie / Šalvěj a uhel; Mocha Mousse → Mocha / Mocha; Klein Blue → Kleinova modrá / Kleinova modř; Lavender & Plum → Levanduľa a slivka / Levandule a švestka; Style → Štýl / Styl. Riadia sa jazykom zariadenia, lebo „Edit Widget“ vykresľuje systém.

## Risks / Trade-offs

- [Používatelia na iOS 16 nedostanú aktualizáciu] → Odsúhlasené; App Store im ponechá poslednú kompatibilnú verziu.
- [Lock widgety zmiznú po aktualizácii] → Odsúhlasené; spomenúť v poznámkach k vydaniu.
- [Konflikt s `shuffle-widget-rotation` v `Provider.swift`] → Implementovať zmeny postupne; ktorá príde druhá, prenesie svoju logiku do zdieľanej funkcie výpočtu karty.
- [Svetlé štýly a systémový tinted/clear režim home screenu v iOS 18] → Systém pozadie v týchto režimoch prefarbí sám; akceptované, štýly platia pre bežný režim.

## Migration Plan

Zvýšenie verzie a regenerácia projektu, potom vydanie. Rollback: predošlá verzia s kind `"LinguaDrill"` pre všetky rodiny; home widgety by prežili, nové lock widgety (`"LinguaDrillLock"`) by zmizli.
