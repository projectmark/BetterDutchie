# BetterDutchie

**BetterDutchie** is een onafhankelijke Antigravity-plugin die Nederlandse teksten verbetert volgens 37 praktische schrijfregels. De plugin gebruikt de richtlijnen van Taaladvies.net, de Rijksoverheid en de Europese Commissie.

## Wat de plugin biedt

De plugin bevat één slash-command en één automatische skill:

| Onderdeel | Gebruik | Doel |
| --- | --- | --- |
| `/dutchie-improve` | Expliciet aanroepen | Loopt Nederlandse teksten na in een project, bestand of losse invoer en herschrijft ze volgens de 37 regels. |
| `dutch-style-guide` | Automatisch | Activeert zodra je Nederlandse tekst schrijft, vertaalt of redigeert. |

## Voorbeelden

- `/dutchie-improve` — zoekt Nederlandse documentatie, foutmeldingen en UI-teksten in het actieve project. Bij meer dan drie bestanden toont de plugin eerst een lijst en vraagt bevestiging.
- `/dutchie-improve README.md` — controleert en herschrijft alleen `README.md`.
- `/dutchie-improve <tekst>` — herschrijft losse tekst direct en noemt de belangrijkste wijzigingen (bijvoorbeeld van *'De performance wordt significant verbeterd door deze update.'* naar *'Deze update maakt de app sneller.'*).

De plugin behoudt codeblokken, commando's, paden, sleutels en feitelijke betekenis. Projectregels (`AGENTS.md`, `GEMINI.md`) en de bestaande aanspreekvorm ('u' of 'je') gaan altijd voor.

## Installeren en bijwerken

### Windows (PowerShell)

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install-plugin.ps1
```

Het script kopieert de plugin naar `%USERPROFILE%\.gemini\config\plugins\better-dutchie`. Daarna werkt BetterDutchie in al je Antigravity-projecten.

### macOS en Linux

```bash
chmod +x ./scripts/install-plugin.sh && ./scripts/install-plugin.sh
```

Het script kopieert de plugin naar `~/.gemini/config/plugins/better-dutchie`.

Wil je eigen wijzigingen doorvoeren of commands toevoegen? Pas de bestanden in deze map aan en voer het installatiescript opnieuw uit.

## Verwijderen

Open **Customizations → Plugins** in Antigravity en schakel **BetterDutchie** uit of verwijder de plugin daar.

## Mapstructuur

```text
BetterDutchie/
├── .gitignore                          # Uitsluitingen voor OS- en editorbestanden
├── plugin.json                         # Antigravity plugin-manifest
├── README.md                           # Documentatie en installatie
├── LICENSE                             # CC BY 4.0-licentie
├── NOTICE.md                           # TASL-bronvermelding en wijzigingsoverzicht
├── assets/
│   └── logo.png                        # Fluent Design 2-icoon
├── scripts/
│   ├── install-plugin.ps1              # Installatiescript voor Windows
│   └── install-plugin.sh               # Installatiescript voor macOS en Linux
└── skills/
    ├── dutch-style-guide/
    │   ├── SKILL.md                    # Automatische kernskill
    │   └── references/
    │       └── dutch-style-guide.md    # Ongewijzigde stijlgids (37 regels en voorbeelden)
    └── dutchie-improve/
        └── SKILL.md                    # /dutchie-improve command
```

## Bronvermelding en licentie (CC BY 4.0)

Deze plugin is een onafhankelijke bewerking van *Dutch Style Guide*:

- **Titel:** *Dutch Style Guide* (*Nederlandse Stijlgids — Helder Schrijven*)
- **Auteur:** Leon Boshuizen
- **Bron:** https://github.com/lboshuizen/dutch-style-guide (versie `1.1.1`, commit `f8cc344`, 23 oktober 2025)
- **Licentie:** [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) (zie [LICENSE](LICENSE))

### Belangrijkste wijzigingen

- Verpakt als Antigravity-plugin met `plugin.json`, Fluent Design 2-icoon en installatiescripts voor Windows, macOS en Linux.
- Command `/dutchie-improve` toegevoegd voor gerichte en projectbrede tekstverbetering, met bevestiging bij meer dan drie bestanden.
- De kapotte Windows-symlink voor `dutch-style-guide.md` vervangen door het volledige, ongewijzigde referentiebestand.
- Verwijzingen naar `CLAUDE.md` vervangen door algemene projectregels (`AGENTS.md`, `GEMINI.md` of gebruikerswensen).
- De redigeervolgorde uit `fabric-pattern/system.md` opgenomen als vaste werkwijze.
- Eigen tekst opgeschoond volgens de 37 regels.

Zie [NOTICE.md](NOTICE.md) voor het volledige overzicht per bestand.

BetterDutchie is niet gemaakt, beoordeeld of goedgekeurd door Leon Boshuizen, de Nederlandse Taalunie, de Rijksoverheid of de Europese Commissie.

### Onderliggende taalbronnen

- [Taaladvies.net](https://taaladvies.net) (Nederlandse Taalunie)
- [Rijksoverheidstijl](https://www.rijksoverheid.nl/onderwerpen/rijksoverheidstijl) (CC BY 4.0 NL)
- [EC Stijlgids Nederlands](https://commission.europa.eu/system/files/2023-10/Stijlgids-DGT-NL.pdf) (CC BY 4.0 International)
