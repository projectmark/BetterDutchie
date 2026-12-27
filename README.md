<div align="center">

<img src="assets/logo.png" alt="BetterDutchie logo" width="108" height="108" />

# BetterDutchie

**De Antigravity-plugin voor helder, beknopt en natuurlijk Nederlands.**  
37 praktische schrijfregels gebaseerd op **Taaladvies.net**, de **Rijksoverheid** en de **Europese Commissie**.

<p>
  <img src="https://img.shields.io/badge/versie-0.2.0-0F6CBD?style=flat-square" alt="Versie 0.2.0" />
  <img src="https://img.shields.io/badge/Antigravity-plugin-0F6CBD?style=flat-square" alt="Antigravity-plugin" />
  <img src="https://img.shields.io/badge/Regels-37-E8702A?style=flat-square" alt="37 schrijfregels" />
  <img src="https://img.shields.io/badge/Taal-Nederlands-0078D4?style=flat-square" alt="Nederlands" />
  <img src="https://img.shields.io/badge/Licentie-CC_BY_4.0-2EA44F?style=flat-square" alt="Licentie CC BY 4.0" />
</p>

<p>
  <a href="#wat-zit-erin">Wat zit erin</a> ·
  <a href="#gebruik">Gebruik</a> ·
  <a href="#installeren-in-antigravity">Installeren</a> ·
  <a href="#bronvermelding-en-licentie">Bronvermelding &amp; licentie</a>
</p>

</div>

---

**BetterDutchie** helpt je om Nederlandse documentatie, foutmeldingen, UI-teksten en berichten helder te schrijven en te verbeteren. De plugin vervangt onnodig Engels, AI-stijl, passieve zinnen, lange zinnen en vaagheid door direct en verzorgd Nederlands.

> [!NOTE]
> **Onafhankelijke bewerking:** BetterDutchie is een onafhankelijke Antigravity-plugin op basis van [*Dutch Style Guide*](https://github.com/lboshuizen/dutch-style-guide) door Leon Boshuizen (CC BY 4.0). Projectregels (`AGENTS.md`, `GEMINI.md`) en de bestaande aanspreekvorm ('u' of 'je') gaan altijd vóór de stijlgids.

## Wat zit erin?

| Onderdeel | Pad | Omschrijving |
| :--- | :--- | :--- |
| **Automatische skill** | `skills/dutch-style-guide/` | Activeert zodra je Nederlandse tekst schrijft, vertaalt of redigeert, met de volledige stijlgids als naslagwerk. |
| **Slash-command** | `skills/dutchie-improve/` | Loopt met `/dutchie-improve` Nederlandse teksten na en herschrijft ze volgens de 37 regels. |
| **Installatiescripts** | `scripts/` | Installatie en synchronisatie voor Windows (PowerShell), macOS en Linux. |
| **Icoon** | `assets/logo.png` | Fluent Design 2-icoon voor de plugin-weergave in Antigravity. |
| **Licentie & bronnen** | `LICENSE`, `NOTICE.md` | CC BY 4.0-licentie en volledig overzicht van bronvermelding en wijzigingen. |

### Skills (`skills/`)
- **`dutch-style-guide`** — herkent automatisch wanneer je Nederlandse tekst schrijft of redigeert en past de 37 regels toe. De volledige gids staat in `references/dutch-style-guide.md` en laadt alleen wanneer dat nodig is.
- **`/dutchie-improve`** — controleert en herschrijft bestaande Nederlandse teksten in een project, een los bestand of een stuk geplakte tekst. Bij meer dan drie bestanden toont het command eerst een lijst en vraagt bevestiging.

### Installatiescripts (`scripts/`)
- **`install-plugin.ps1`** — installeert of synchroniseert de plugin op Windows naar `%USERPROFILE%\.gemini\config\plugins\better-dutchie`.
- **`install-plugin.sh`** — installeert of synchroniseert de plugin op macOS en Linux naar `~/.gemini/config/plugins/better-dutchie`.

## Gebruik

Roep `/dutchie-improve` direct aan in Antigravity, of schrijf gewoon in het Nederlands met de plugin actief:

- `/dutchie-improve` — zoekt Nederlandse documentatie, foutmeldingen en UI-teksten in het actieve project en vraagt bevestiging bij meer dan drie bestanden.
- `/dutchie-improve README.md` — controleert en herschrijft alleen `README.md`.
- `/dutchie-improve <tekst>` — herschrijft losse tekst direct en noemt de belangrijkste wijzigingen (bijvoorbeeld van *'De performance wordt significant verbeterd door deze update.'* naar *'Deze update maakt de app sneller.'*).

De plugin behoudt codeblokken, commando's, paden, sleutels, URL's en de feitelijke betekenis.

## Installeren in Antigravity

### Windows (PowerShell)

Voer vanuit deze repository het installatiescript uit:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\install-plugin.ps1
```

### macOS en Linux

```bash
chmod +x ./scripts/install-plugin.sh && ./scripts/install-plugin.sh
```

Wil je wijzigingen doorvoeren of eigen commands toevoegen? Pas de bestanden in deze map aan en voer het script opnieuw uit.

Open daarna **Customizations → Plugins** in Antigravity om **BetterDutchie** te bekijken, uit te schakelen of te verwijderen. Als de plugin daar nog niet zichtbaar is, heropen de weergave of herstart de app.

## Bronvermelding en licentie

Deze plugin valt onder de **Creative Commons Attribution 4.0 International License (CC BY 4.0)** — zie [LICENSE](LICENSE) voor de licentietekst.

Originele bron (TASL):
- **Titel:** *Dutch Style Guide* (*Nederlandse Stijlgids — Helder Schrijven*)
- **Auteur:** Leon Boshuizen
- **Bron:** https://github.com/lboshuizen/dutch-style-guide (versie `1.1.1`, commit `f8cc344`, 23 oktober 2025)
- **Licentie:** [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

### Belangrijkste wijzigingen
- verpakt als Antigravity-plugin met `plugin.json`, Fluent Design 2-icoon en installatiescripts voor Windows, macOS en Linux
- command `/dutchie-improve` toegevoegd voor gerichte en projectbrede tekstverbetering, met bevestiging bij meer dan drie bestanden
- kapotte Windows-symlink voor `dutch-style-guide.md` vervangen door het volledige, ongewijzigde referentiebestand
- verwijzingen naar `CLAUDE.md` vervangen door algemene projectregels (`AGENTS.md`, `GEMINI.md` of gebruikerswensen)
- redigeervolgorde uit `fabric-pattern/system.md` opgenomen als vaste werkwijze
- eigen tekst opgeschoond volgens de 37 regels

Zie [NOTICE.md](NOTICE.md) voor het volledige overzicht per bestand. BetterDutchie is niet gemaakt, beoordeeld of goedgekeurd door Leon Boshuizen, de Nederlandse Taalunie, de Rijksoverheid of de Europese Commissie.

### Onderliggende taalbronnen
- [Taaladvies.net](https://taaladvies.net) (Nederlandse Taalunie)
- [Rijksoverheidstijl](https://www.rijksoverheid.nl/onderwerpen/rijksoverheidstijl) (CC BY 4.0 NL)
- [EC Stijlgids Nederlands](https://commission.europa.eu/system/files/2023-10/Stijlgids-DGT-NL.pdf) (CC BY 4.0 International)
