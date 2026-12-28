<div align="center">

<img src="assets/logo.png" alt="BetterDutchie-logo" width="108" height="108" />

# BetterDutchie

**De Google Antigravity-plugin voor helder, beknopt en natuurlijk Nederlands.**  
37 praktische schrijfregels gebaseerd op **Taaladvies.net**, de **Rijksoverheid** en de **Europese Commissie**.

<p>
  <img src="https://img.shields.io/badge/versie-0.3.0-0F6CBD?style=flat-square" alt="Versie 0.3.0" />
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

**BetterDutchie** ondersteunt Nederlands taalgebruik in **Google Antigravity** — van chatantwoorden en commitberichten tot documentatie, foutmeldingen en UI-teksten. De plugin vervangt onnodig Engels, AI-stijl, passieve zinnen, lange zinnen en vaagheid door direct en verzorgd Nederlands.

> [!IMPORTANT]
> **Disclaimer AI-ontwikkeling:** BetterDutchie is hoofdzakelijk ontwikkeld met AI (**Google Antigravity**). AI-gegenereerde tekst en scripts kunnen fouten of onbedoelde wijzigingen bevatten. Controleer herschreven teksten en wijzigingen altijd zelf voordat je ze publiceert. De ontwikkelaar aanvaardt geen aansprakelijkheid voor fouten of gegevensverlies door het gebruik van deze plugin.

## 🌟 Highlights

- **37 praktische schrijfregels:** direct toepasbaar voor chatantwoorden, documentatie, UI-teksten, foutmeldingen, e-mails en commits
- **Zuinig met tokens (drielaagse opzet):** compacte basisregels werken zonder extra tool-aanroepen, terwijl verdieping en voorbeelden alleen per sectie laden
- **Direct actief én `/dutchie-improve`:** ondersteunt nieuw Nederlands schrijfwerk automatisch en redigeert bestaande teksten gericht op commando
- **Veilige bewerking:** laat Engelstalige projecten, codeblokken, commando's, paden, sleutels, URL's en feitelijke betekenis ongemoeid
- **Bevestiging bij grotere projecten:** vraagt eerst bevestiging via een keuzekaart zodra `/dutchie-improve` meer dan drie bestanden vindt
- **Respecteert je projectstijl:** regels in `AGENTS.md`, `GEMINI.md` en de gekozen aanspreekvorm ('u' of 'je') gaan altijd voor

## ℹ️ Overzicht

Veel Nederlandstalige AI-teksten en handleidingen bevatten Engels jargon, passieve constructies en lege superlatieven. BetterDutchie bundelt officiële Nederlandse schrijfadviezen in een drielaagse Antigravity-plugin die nauwelijks tokens kost:

1. **Altijd-actieve kern (`rules/AGENTS.md`):** bewaakt Nederlands taalgebruik direct bij elk Nederlandstalig antwoord, zonder extra leesstappen of vertraging.
2. **Compacte skills (`skills/`):** bieden vertaaltabellen voor IT-termen en een gebatchte redigeerworkflow voor `/dutchie-improve`.
3. **Sectiegerichte naslag (`references/`):** het volledige naslagwerk (~26 KB) wordt nooit in zijn geheel geladen, maar alleen per regelbereik geraadpleegd wanneer dat echt nodig is.

| Onderdeel | Pad | Omschrijving |
| :--- | :--- | :--- |
| **Basisregels** | `rules/AGENTS.md` | Compacte, altijd-actieve kern van de 37 regels (alleen actief bij Nederlandse tekst voor mensen) |
| **Verdiepingsskill** | `skills/dutch-style-guide/` | IT-vertaaltabel, overzicht van alle 37 regels en sectiegerichte verwijzingen op regelnummer |
| **Redigeerskill** | `skills/dutchie-improve/` | Loopt met `/dutchie-improve` Nederlandse teksten en projectbestanden gebatcht na |
| **Installatiescripts** | `scripts/` | Installatie en synchronisatie voor Windows, macOS en Linux |
| **Icoon** | `assets/logo.png` | Fluent Design 2-icoon voor het pluginoverzicht in Antigravity |
| **Licentie en bronnen** | `LICENSE`, `NOTICE.md` | CC BY 4.0-licentie, bronvermelding en overzicht van wijzigingen |

### ✍️ Auteurs

- [Mark Tapking](https://github.com/projectmark) — BetterDutchie Antigravity-plugin en token-efficiënte architectuur
- [Leon Boshuizen](https://github.com/lboshuizen) — originele [*Dutch Style Guide*](https://github.com/lboshuizen/dutch-style-guide) (versie `1.1.1`, commit `f8cc344`, 23 oktober 2025)

## 🚀 Gebruik

Zodra de plugin actief is, past Antigravity de Nederlandse basisregels automatisch toe op Nederlandstalige antwoorden en teksten. Gebruik daarnaast `/dutchie-improve` voor gerichte tekstredactie:

```text
/dutchie-improve
/dutchie-improve README.md
/dutchie-improve <tekst>
```

- **`/dutchie-improve`** — zoekt Nederlandse documentatie, foutmeldingen en UI-teksten in het actieve project en vraagt bevestiging bij meer dan drie bestanden
- **`/dutchie-improve README.md`** — controleert en herschrijft alleen `README.md`
- **`/dutchie-improve <tekst>`** — herschrijft losse tekst direct zonder extra tool-aanroepen en vat de wijzigingen kort samen (bijvoorbeeld van *'De performance wordt significant verbeterd door deze update.'* naar *'Deze update maakt de app sneller.'*)

## ⬇️ Installatie

Voer vanuit de BetterDutchie-map het installatiescript voor jouw besturingssysteem uit. Daarna werkt de plugin in al je Antigravity-projecten.

### Windows (PowerShell)

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\install-plugin.ps1
```

### macOS en Linux

```bash
chmod +x ./scripts/install-plugin.sh && ./scripts/install-plugin.sh
```

Wil je de plugin bijwerken? Voer hetzelfde commando opnieuw uit. Open **Customizations → Plugins** in Antigravity om **BetterDutchie** te bekijken, in of uit te schakelen of te verwijderen. Zie je een nieuwe installatie nog niet in het overzicht? Vernieuw de weergave of herstart de app.

**Systeemvereisten:** Google Antigravity en PowerShell (Windows) of Bash (macOS/Linux).

## 💭 Feedback en bijdragen

Vragen, ideeën of een fout gevonden? Deel ze via [Discussions](https://github.com/projectmark/BetterDutchie/discussions) of open een melding in [Issues](https://github.com/projectmark/BetterDutchie/issues). Bijdragen zijn welkom via een wijzigingsverzoek (pull request).

## Licentie

Dit project valt onder de **Creative Commons Attribution 4.0 International License (CC BY 4.0)**. Zie [LICENSE](LICENSE) voor de licentietekst en [NOTICE.md](NOTICE.md) voor de bronvermelding en het overzicht van wijzigingen.

### Belangrijkste wijzigingen ten opzichte van het origineel

- verpakt als native Google Antigravity-plugin met `plugin.json`, Fluent Design 2-icoon en installatiescripts voor Windows, macOS en Linux
- drielaagse opzet toegevoegd (`rules/AGENTS.md`, compacte skills en sectiegerichte regelbereiken) om extra turns en tokenverbruik sterk te beperken
- redigeerskill `/dutchie-improve` toegevoegd met parallelle bestandsverwerking en bevestiging bij meer dan drie bestanden
- kapotte Windows-symlink voor `dutch-style-guide.md` vervangen door het volledige, ongewijzigde referentiebestand
- verwijzingen naar `CLAUDE.md` vervangen door Antigravity-projectregels (`AGENTS.md`, `GEMINI.md` en gebruikerswensen)
- eigen teksten en beschrijvingen geschreven in het Nederlands volgens de 37 regels

BetterDutchie is een onafhankelijke bewerking en is niet gemaakt, beoordeeld of goedgekeurd door Leon Boshuizen, de Nederlandse Taalunie, de Rijksoverheid of de Europese Commissie.

### Onderliggende taalbronnen

- [Taaladvies.net](https://taaladvies.net) (Nederlandse Taalunie)
- [Rijksoverheidstijl](https://www.rijksoverheid.nl/onderwerpen/rijksoverheidstijl) (CC BY 4.0 NL)
- [EC Stijlgids Nederlands](https://commission.europa.eu/system/files/2023-10/Stijlgids-DGT-NL.pdf) (CC BY 4.0 International)
