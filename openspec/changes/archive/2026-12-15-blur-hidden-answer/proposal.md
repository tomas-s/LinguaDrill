# Proposal

## Why

V kvízových režimoch home screen widgetu („Hide translation“, „Hide phrase“, „Random“) je skrytá odpoveď nahradená iba znakom „?“. Pôsobí to lacno a neprezrádza, že na widget sa dá ťuknúť. Vizuálne porovnanie variant (otáznik, kapsula, linka, matné sklo) dopadlo v prospech „matného skla“: rozmazaný text v kapsule pôsobí ako skutočný zakrytý text, a predsa nič neprezradí.

## What Changes

- Namiesto znaku „?“ ukáže widget na mieste skrytej odpovede **zahalenú odpoveď**: kapsulu s pevnou šírkou a výškou, v ktorej je rozmazaný pevný návnadový text. Kapsula aj text majú farbu textu zvoleného štýlu so zníženou opacitou.
- Návnadový text je vždy rovnaký a s odpoveďou nijako nesúvisí. Tvar ani veľkosť kapsuly sa nemenia podľa odpovede, takže z widgetu sa ďalej nedá vyčítať ani dĺžka skrytého textu.
- Kapsula zaberá výšku riadku odpovede, takže odkrytie neposunie otázku.
- V tónovanom zobrazení widgetov (iOS tinted alebo clear) ukáže widget prázdnu kapsulu bez rozmazaného textu.
- VoiceOver prečíta na mieste skrytej odpovede „Hidden answer“ v jazyku zariadenia (en, sk, cs) namiesto „?“.
- Scenáre, ktoré dnes spomínajú „?“, budú hovoriť o zahalenej odpovedi. Správanie odkrytia, striedania, režimu „Random“ ani sample sa nemení.
- Mimo rozsahu: lock screen widget (nemá kvízové režimy), animácia odkrytia, nové voľby v „Edit Widget“.

## Capabilities

### New Capabilities

_Žiadne._

### Modified Capabilities

- `widget-display`: vzhľad skrytej odpovede (zahalená odpoveď namiesto „?“), jej podoba v tónovanom zobrazení, popis pre VoiceOver a úprava scenárov kvízových režimov, ktoré „?“ spomínajú.

## Impact

- `LinguaDrillExtension/LinguaDrillEntryView.swift`: nové zobrazenie zahalenej odpovede namiesto `Text("?")`, prepínanie podľa režimu vykresľovania widgetu, popis pre prístupnosť.
- `LinguaDrillExtension/Provider.swift`: iba komentár pri `isHidden`.
- `LinguaDrillExtension/Localizable.xcstrings`: reťazec „Hidden answer“ s prekladmi sk a cs.
- Žiadne zmeny v dátach, nastaveniach ani v appke.
