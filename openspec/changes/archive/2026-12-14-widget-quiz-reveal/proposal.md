# Proposal

## Why

Home screen widget dnes ukazuje frázu aj preklad naraz, takže slovíčko sa dá iba pasívne čítať. Keď sa odpoveď skryje a odkryje až po ťuknutí, z widgetu sa stane krátky kvíz: používateľ si najprv skúsi spomenúť a až potom si overí odpoveď. Interaktívne widgety sú dostupné od iOS 17, ktorý už appka vyžaduje.

## What Changes

- Home screen widget dostane v „Edit Widget“ voľbu „Mode“ s hodnotami „Show all“ (predvolená, dnešné správanie), „Hide translation“, „Hide phrase“ a „Random“. Každý widget má vlastnú voľbu, rovnako ako „Style“.
- V kvízových režimoch je hore veľká otázka a dolu namiesto odpovede znak „?“. Pri „Hide translation“ je otázkou fráza, pri „Hide phrase“ preklad. Pri „Random“ sa smer volí náhodne pre každú kartu a pri reloade sa nemení.
- Ťuknutie kdekoľvek na skrytú kartu odkryje odpoveď na jej mieste. Rozloženie sa nemení a otázka ostáva hore. Odkrytá karta sa už nedá skryť a ďalšie ťuknutie otvorí appku ako dnes.
- Odkrytie platí pre aktuálnu kartu na všetkých home screen widgetoch naraz. Ďalšia karta v striedaní je opäť skrytá.
- Existujúce home screen widgety dostanú „Show all“ a nezmenia sa. Lock screen widget ostáva pasívny a bez zmien.
- Mimo rozsahu: interaktivita na lock screene, opätovné skrytie odpovede, vyvážený „Random“ (každá karta oboma smermi v rámci cyklov), štatistiky „vedel som / nevedel som“.

## Capabilities

### New Capabilities

_Žiadne._

### Modified Capabilities

- `widget-display`: nová voľba „Mode“ pre home screen widget, rozloženie otázka/odpoveď, skrytá odpoveď a jej odkrytie ťuknutím, deterministický „Random“, lokalizácia názvov režimov.

## Impact

- `LinguaDrillExtension/WidgetStyle.swift` — nový `AppEnum` pre režim a nový parameter v `StyleConfigurationIntent` s predvolenou hodnotou „Show all“.
- `LinguaDrillExtension/Provider.swift` — `FlashEntry` nesie otázku, odpoveď a stav odkrytia; výpočet smeru pre „Random“.
- `LinguaDrillExtension/LinguaDrillEntryView.swift` — rozloženie otázka/odpoveď, „?“, `Button(intent:)` cez celý widget.
- Nový `AppIntent` na odkrytie (zdieľaný s appkou cez `Shared/Intents`, ak to vyžaduje cieľ intentu).
- `Shared/Storage/WidgetSettings.swift` — uloženie stavu odkrytia v App Group.
- `LinguaDrillExtension/Localizable.xcstrings` — „Mode“ a názvy režimov v en, sk, cs.
