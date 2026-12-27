<div align="center">

<img src="assets/logo.png" alt="BetterDutchie-logo" width="108" height="108" />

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
  <a href="#-highlights">Highlights</a> ·
  <a href="#-overzicht">Overzicht</a> ·
  <a href="#-gebruik">Gebruik</a> ·
  <a href="#-installatie">Installatie</a> ·
  <a href="#licentie">Licentie</a>
</p>

</div>

---

**BetterDutchie** helpt je Nederlandse documentatie, foutmeldingen, UI-teksten en berichten helder te schrijven en te verbeteren. De plugin vervangt onnodig Engels, AI-stijl, passieve zinnen, lange zinnen en vaagheid door direct en verzorgd Nederlands.

> [!IMPORTANT]
> **Disclaimer AI-ontwikkeling:** BetterDutchie is hoofdzakelijk ontwikkeld met AI (**Antigravity**). AI-gegenereerde tekst en scripts kunnen fouten of onbedoelde wijzigingen bevatten. Controleer herschreven teksten en wijzigingen altijd zelf voordat je ze publiceert. De ontwikkelaar aanvaardt geen aansprakelijkheid voor fouten of gegevensverlies door het gebruik van deze plugin.

## 🌟 Highlights

- **37 praktische schrijfregels:** direct toepasbaar voor documentatie, UI-teksten, foutmeldingen, e-mails en commitberichten
- **Automatische skill en `/dutchie-improve`:** werkt automatisch bij nieuw schrijfwerk en redigeert gericht met één commando
- **Veilige bewerking:** behoudt codeblokken, commando's, paden, sleutels, URL's en feitelijke betekenis
- **Bevestiging bij grotere projecten:** toont eerst een bestandslijst zodra `/dutchie-improve` meer dan drie bestanden vindt
- **Respecteert je projectstijl:** regels in `AGENTS.md`, `GEMINI.md` en de bestaande aanspreekvorm ('u' of 'je') gaan altijd voor
- **Lichte opzet:** de volledige stijlgids laadt alleen wanneer dat nodig is

## ℹ️ Overzicht

Veel Nederlandse handleidingen en door AI geschreven teksten zitten vol Engels jargon, passieve zinnen en overbodige woorden. BetterDutchie bundelt officiële Nederlandse schrijfadviezen in een compacte Antigravity-plugin. Zo schrijf je sneller helder en consequent Nederlands, zonder dikke handboeken door te spitten.

| Onderdeel | Pad | Omschrijving |
| :--- | :--- | :--- |
| **Automatische skill** | `skills/dutch-style-guide/` | Schakelt automatisch in zodra je Nederlandse tekst schrijft, vertaalt of redigeert |
| **Slashcommando** | `skills/dutchie-improve/` | Loopt met `/dutchie-improve` Nederlandse teksten na en herschrijft ze |
| **Installatiescripts** | `scripts/` | Installatie en synchronisatie voor Windows, macOS en Linux |
| **Icoon** | `assets/logo.png` | Fluent Design 2-icoon voor de pluginweergave in Antigravity |
| **Licentie en bronnen** | `LICENSE`, `NOTICE.md` | CC BY 4.0-licentie en overzicht van bronvermelding en wijzigingen |

### ✍️ Auteurs

- [Mark Tapking](https://github.com/projectmark) — BetterDutchie Antigravity-plugin en uitbreidingen
- [Leon Boshuizen](https://github.com/lboshuizen) — originele [*Dutch Style Guide*](https://github.com/lboshuizen/dutch-style-guide) (versie `1.1.1`, commit `f8cc344`, 23 oktober 2025)

## 🚀 Gebruik

Roep `/dutchie-improve` aan in Antigravity of schrijf in het Nederlands terwijl de plugin actief is.

```text
/dutchie-improve
/dutchie-improve README.md
/dutchie-improve <tekst>
```

- **`/dutchie-improve`** — zoekt Nederlandse documentatie, foutmeldingen en UI-teksten in het actieve project en vraagt bevestiging bij meer dan drie bestanden
- **`/dutchie-improve README.md`** — controleert en herschrijft alleen `README.md`
- **`/dutchie-improve <tekst>`** — herschrijft losse tekst direct en noemt de belangrijkste wijzigingen (bijvoorbeeld van *'De performance wordt significant verbeterd door deze update.'* naar *'Deze update maakt de app sneller.'*)

## ⬇️ Installatie

Voer vanuit de BetterDutchie-map het installatiescript voor jouw systeem uit. Daarna werkt de plugin in al je Antigravity-projecten.

### Windows (PowerShell)

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\install-plugin.ps1
```

### macOS en Linux

```bash
chmod +x ./scripts/install-plugin.sh && ./scripts/install-plugin.sh
```

Wil je de plugin bijwerken? Voer hetzelfde commando opnieuw uit. Open **Customizations → Plugins** in Antigravity om **BetterDutchie** te bekijken, uit te schakelen of te verwijderen. Is de plugin nog niet zichtbaar? Open de weergave dan opnieuw of start de app opnieuw op.

**Systeemvereisten:** Antigravity en PowerShell (Windows) of Bash (macOS/Linux).

## 💭 Feedback en bijdragen

Vragen, ideeën of een fout gevonden? Deel ze via [Discussions](https://github.com/projectmark/BetterDutchie/discussions) of open een melding in [Issues](https://github.com/projectmark/BetterDutchie/issues). Bijdragen zijn welkom via een wijzigingsverzoek (pull request).

## Licentie

Dit project valt onder de **Creative Commons Attribution 4.0 International License (CC BY 4.0)**. Zie [LICENSE](LICENSE) voor de licentietekst en [NOTICE.md](NOTICE.md) voor de bronvermelding en het overzicht van wijzigingen.

### Belangrijkste wijzigingen ten opzichte van het origineel

- verpakt als Antigravity-plugin met `plugin.json`, Fluent Design 2-icoon en installatiescripts voor Windows, macOS en Linux
- commando `/dutchie-improve` toegevoegd voor gerichte en projectbrede tekstverbetering, met bevestiging bij meer dan drie bestanden
- kapotte Windows-symlink voor `dutch-style-guide.md` vervangen door het volledige, ongewijzigde referentiebestand
- verwijzingen naar `CLAUDE.md` vervangen door algemene projectregels (`AGENTS.md`, `GEMINI.md` of gebruikerswensen)
- redigeervolgorde uit `fabric-pattern/system.md` opgenomen als vaste werkwijze
- eigen tekst opgeschoond volgens de 37 regels

BetterDutchie is een onafhankelijke bewerking en is niet gemaakt, beoordeeld of goedgekeurd door Leon Boshuizen, de Nederlandse Taalunie, de Rijksoverheid of de Europese Commissie.

### Onderliggende taalbronnen

- [Taaladvies.net](https://taaladvies.net) (Nederlandse Taalunie)
- [Rijksoverheidstijl](https://www.rijksoverheid.nl/onderwerpen/rijksoverheidstijl) (CC BY 4.0 NL)
- [EC Stijlgids Nederlands](https://commission.europa.eu/system/files/2023-10/Stijlgids-DGT-NL.pdf) (CC BY 4.0 International)
