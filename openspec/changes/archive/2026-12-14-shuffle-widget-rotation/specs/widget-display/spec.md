# Spec Delta

## MODIFIED Requirements

### Requirement: Všetky widgety ukazujú tú istú kartu
Každá umiestnená inštancia widgetu MUST ukazovať kartu z jediného aktívneho decku. Inštancie widgetu MUST NOT mať vlastný výber decku. Pri zapnutej synchronizácii lock a home screenu MUST všetky inštancie ukazovať tú istú kartu. Pri vypnutej MUST všetky inštancie na home screene ukazovať tú istú kartu a všetky inštancie na lock screene tú istú kartu.

#### Scenario: Widget na lock screen aj home screen
- **GIVEN** používateľ má widget na lock screen aj na home screen a synchronizácia je zapnutá
- **WHEN** má byť zobrazená ďalšia karta
- **THEN** oba widgety ukazujú tú istú kartu z aktívneho decku

#### Scenario: Malý a stredný widget na home screene
- **GIVEN** používateľ má na home screene malý aj stredný widget a synchronizácia je vypnutá
- **WHEN** má byť zobrazená ďalšia karta
- **THEN** oba widgety na home screene ukazujú tú istú kartu
