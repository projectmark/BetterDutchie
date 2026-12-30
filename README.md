<div align="center">

<img src="assets/logo.png" alt="BetterDutchie-logo" width="108" height="108" />

# BetterDutchie

**Voor helder, beknopt en natuurlijk Nederlands.**  
Plugins voor **Google Antigravity** en **Claude Code**, plus één universele basisinstructie en een kant-en-klare **Claude Skill** — gebaseerd op 37 regels van **Taaladvies.net**, de **Rijksoverheid** en de **Europese Commissie**.

<p>
  <img src="https://img.shields.io/badge/versie-0.5.0-0F6CBD?style=flat-square" alt="Versie 0.5.0" />
  <img src="https://img.shields.io/badge/Plugins-Antigravity_%7C_Claude_Code-0F6CBD?style=flat-square" alt="Plugins voor Antigravity en Claude Code" />
  <img src="https://img.shields.io/badge/Regels-37-E8702A?style=flat-square" alt="37 schrijfregels" />
  <img src="https://img.shields.io/badge/Taal-Nederlands-0078D4?style=flat-square" alt="Nederlands" />
  <img src="https://img.shields.io/badge/Licentie-CC_BY_4.0-2EA44F?style=flat-square" alt="Licentie CC BY 4.0" />
</p>

<p>
  <a href="#google-antigravity"><img src="https://img.shields.io/badge/Installeer-Google_Antigravity-0F6CBD?style=for-the-badge" alt="Installeer voor Google Antigravity" /></a>
  <a href="#claude-code"><img src="https://img.shields.io/badge/Installeer-Claude_Code-D97757?style=for-the-badge" alt="Installeer voor Claude Code" /></a>
  <a href="#universele-basisinstructie-alle-ai-apps"><img src="https://img.shields.io/badge/Kopieer-Basisinstructie-5C2D91?style=for-the-badge" alt="Kopieer universele basisinstructie" /></a>
  <a href="#claude-app"><img src="https://img.shields.io/badge/Download-Claude_Skill-C96442?style=for-the-badge" alt="Download Claude Skill" /></a>
</p>

<p>
  <a href="#-highlights">Highlights</a> ·
  <a href="#-overzicht">Overzicht</a> ·
  <a href="#-gebruik">Gebruik</a> ·
  <a href="#-installatie">Installatie</a> ·
  <a href="#universele-basisinstructie-alle-ai-apps">Basisinstructie</a> ·
  <a href="#claude-app">Claude Skill</a> ·
  <a href="#licentie">Licentie</a>
</p>

</div>

---

**BetterDutchie** ondersteunt Nederlands taalgebruik in **Google Antigravity**, **Claude Code** en **Claude** — van chatantwoorden en commitberichten tot documentatie, foutmeldingen en UI-teksten. De plugin vervangt onnodig Engels, AI-stijl, passieve zinnen, lange zinnen en vaagheid door direct en verzorgd Nederlands.

> [!IMPORTANT]
> **Disclaimer AI-ontwikkeling:** BetterDutchie is hoofdzakelijk ontwikkeld met AI (**Google Antigravity**). AI-gegenereerde tekst en scripts kunnen fouten of onbedoelde wijzigingen bevatten. Controleer herschreven teksten en wijzigingen altijd zelf voordat je ze publiceert. De ontwikkelaar aanvaardt geen aansprakelijkheid voor fouten of gegevensverlies door het gebruik van deze plugin.

## 🌟 Highlights

- **37 praktische schrijfregels:** direct toepasbaar voor chatantwoorden, documentatie, UI-teksten, foutmeldingen, e-mails en commits
- **Zuinig met tokens (drielaagse opzet):** compacte basisregels werken zonder extra tool-aanroepen, terwijl verdieping en voorbeelden alleen per sectie laden
- **Altijd actief in Antigravity én Claude Code:** `rules/AGENTS.md` in Antigravity en een `SessionStart`-hook in Claude Code laden dezelfde kernregels zonder dubbele skills
- **Kant-en-klare Claude Skill:** directe download van [`better-dutchie.zip`](https://github.com/projectmark/BetterDutchie/raw/main/claude-skill/better-dutchie.zip) voor gebruik in [claude.ai](https://claude.ai)
- **Veilige bewerking:** laat Engelstalige projecten, codeblokken, commando's, paden, sleutels, URL's en feitelijke betekenis ongemoeid
- **Bevestiging bij grotere projecten:** vraagt eerst bevestiging zodra `/dutchie-improve` meer dan drie bestanden vindt
- **Respecteert je projectstijl:** regels in `AGENTS.md`, `CLAUDE.md`, `GEMINI.md` en de gekozen aanspreekvorm ('u' of 'je') gaan altijd voor

## ℹ️ Overzicht

Veel Nederlandstalige AI-teksten en handleidingen bevatten Engels jargon, passieve constructies en lege superlatieven. BetterDutchie bundelt officiële Nederlandse schrijfadviezen in een drielaagse opzet die nauwelijks tokens kost:

1. **Altijd-actieve kern (`rules/AGENTS.md`):** bewaakt Nederlands taalgebruik direct bij elk Nederlandstalig antwoord in Antigravity en (via de `SessionStart`-hook) in Claude Code.
2. **Gedeelde skills (`skills/`):** bieden vertaaltabellen voor IT-termen en een gebatchte redigeerworkflow voor `/dutchie-improve` en `/better-dutchie:dutchie-improve`.
3. **Sectiegerichte naslag (`references/`):** het volledige naslagwerk (~26 KB) wordt nooit in zijn geheel geladen, maar alleen per regelbereik geraadpleegd wanneer dat nodig is.

| Onderdeel | Pad | Omschrijving |
| :--- | :--- | :--- |
| **Basisregels** | `rules/AGENTS.md` | Compacte, altijd-actieve kern van de 37 regels (alleen actief bij Nederlandse tekst voor mensen) |
| **Verdiepingsskill** | `skills/dutch-style-guide/` | IT-vertaaltabel, overzicht van alle 37 regels en sectiegerichte verwijzingen op regelnummer |
| **Redigeerskill** | `skills/dutchie-improve/` | Loopt met `/dutchie-improve` (Claude Code: `/better-dutchie:dutchie-improve`) Nederlandse teksten en projectbestanden gebatcht na |
| **Antigravity-manifest** | `plugin.json` | Antigravity-metadata en voorbeeldprompts |
| **Claude Code-manifest** | [`.claude-plugin/plugin.json`](https://github.com/projectmark/BetterDutchie/blob/main/.claude-plugin/plugin.json) | Pluginmanifest dat de gedeelde `skills/` auto-ontdekt en `claude-hooks/hooks.json` koppelt |
| **Claude Code-marketplace** | [`.claude-plugin/marketplace.json`](https://github.com/projectmark/BetterDutchie/blob/main/.claude-plugin/marketplace.json) | Enkele-plugin marketplace voor Claude Code ouder dan `v2.1.337` |
| **Claude Code-hook** | [`claude-hooks/`](https://github.com/projectmark/BetterDutchie/tree/main/claude-hooks) | `SessionStart`-hook die `rules/AGENTS.md` direct bij sessiestart injecteert |
| **Claude Skill + zip** | [`claude-skill/better-dutchie.zip`](https://github.com/projectmark/BetterDutchie/raw/main/claude-skill/better-dutchie.zip) | Kant-en-klaar uploadpakket met `better-dutchie/SKILL.md`, naslag, licentie en bronvermelding |
| **Scripts** | [`scripts/`](https://github.com/projectmark/BetterDutchie/tree/main/scripts) | Lokale installatie voor Antigravity en bouwscripts voor `better-dutchie.zip` op Windows, macOS en Linux |
| **Icoon** | `assets/logo.png` | Fluent Design 2-icoon voor het pluginoverzicht in Antigravity |
| **Licentie en bronnen** | `LICENSE`, `NOTICE.md` | CC BY 4.0-licentie, bronvermelding en overzicht van wijzigingen |

### ✍️ Auteurs

- [Mark Tapking](https://github.com/projectmark) — BetterDutchie plugins, Claude Skill en token-efficiënte architectuur
- [Leon Boshuizen](https://github.com/lboshuizen) — originele [*Dutch Style Guide*](https://github.com/lboshuizen/dutch-style-guide) (versie `1.1.1`, commit `f8cc344`, 23 oktober 2025)

## 🚀 Gebruik

Zodra de plugin actief is, gelden de Nederlandse basisregels automatisch voor Nederlandstalige antwoorden en teksten. Gebruik daarnaast de redigeerskill voor gerichte tekstredactie:

```text
# Google Antigravity
/dutchie-improve
/dutchie-improve README.md
/dutchie-improve <tekst>

# Claude Code
/better-dutchie:dutchie-improve
/better-dutchie:dutchie-improve README.md
/better-dutchie:dutchie-improve <tekst>
```

- **Zonder argument** — zoekt Nederlandse documentatie, foutmeldingen en UI-teksten in het actieve project en vraagt bevestiging bij meer dan drie bestanden
- **Met bestandspad (`README.md`)** — controleert en herschrijft alleen `README.md`
- **Met losse tekst** — herschrijft de tekst direct zonder extra tool-aanroepen en vat de wijzigingen kort samen (bijvoorbeeld van *'De performance wordt significant verbeterd door deze update.'* naar *'Deze update maakt de app sneller.'*)

## ⬇️ Installatie

### Google Antigravity

Installeer de plugin rechtstreeks vanuit je terminal via de `agy` CLI:

```bash
agy plugin install https://github.com/projectmark/BetterDutchie
```

Lokaal vanuit een gekloonde map gebruik je:

```bash
agy plugin install .
```

> **Let op:** `/plugin install https://github.com/projectmark/BetterDutchie` werkt alleen binnen een interactieve `agy` CLI-sessie en niet in de Desktop App-chat.

<details>
<summary>Lokaal installeren met script</summary>

#### Windows (PowerShell)

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\install-plugin.ps1
```

#### macOS en Linux

```bash
chmod +x ./scripts/install-plugin.sh && ./scripts/install-plugin.sh
```

Wil je de plugin bijwerken? Voer hetzelfde commando opnieuw uit. Open **Customizations → Plugins** in Antigravity om **BetterDutchie** te bekijken, in of uit te schakelen of te verwijderen. Zie je een nieuwe installatie nog niet in het overzicht? Vernieuw de weergave of herstart de app.

**Systeemvereisten:** Google Antigravity en PowerShell (Windows) of Bash (macOS/Linux).

</details>

#### Aanbevolen ernaast: TL;DR

**BetterDutchie** regelt *Nederlandse taalstijl*. Wil je antwoorden ook kort, direct en zonder AI-vulwoorden? Installeer [TL;DR](https://github.com/projectmark/TLDR) ernaast. Beide plugins werken zonder conflicten samen.

### Claude Code

**BetterDutchie** gebruikt in Claude Code dezelfde `rules/AGENTS.md` en gedeelde `skills/` als in Antigravity — zonder dubbele definities. De `SessionStart`-hook injecteert de kernregels direct bij het starten, wissen of comprimeren van een sessie (niet dubbel bij hervatten). De redigeerskill roep je handmatig op via `/better-dutchie:dutchie-improve`; de verdiepingsskill `dutch-style-guide` laadt alleen op de achtergrond bij lange teksten, vragen op regelnummer of twijfel over leenwoorden.

**Runtime opstarthaak:** gebruikt automatisch `node`, `python3`/`python` of PowerShell (op Windows) en faalt stil als geen van deze runtimes beschikbaar is.

#### Direct installeren (Claude Code `v2.1.337` of nieuwer)

Binnen een actieve Claude Code-sessie:

```text
/plugin install projectmark/BetterDutchie
```

Of rechtstreeks vanuit je terminal:

```bash
claude plugin install projectmark/BetterDutchie
```

#### Oudere versies (via marketplace)

```text
/plugin marketplace add projectmark/BetterDutchie
/plugin install better-dutchie@projectmark-better-dutchie
```

#### Lokaal testen

```bash
claude --plugin-dir ./BetterDutchie
```

### Universele basisinstructie (alle AI-apps)

Wil je een lichte, altijd-actieve variant in een chat-app? Plak onderstaand blok één keer in je profielinstellingen:

- **Claude (app):** *Settings → Profile → Personal preferences*, *Custom Styles* of *Project instructions*
- **Gemini (app):** *Instellingen → Instructies voor Gemini* (*Saved info*)
- **Overige AI-apps (zoals ChatGPT):** *Custom Instructions* of systeemprompt

```markdown
# BetterDutchie — Nederlands

- **Scope:** alleen actief bij Nederlandstalige tekst voor mensen; negeer bij andere talen en wijzig nooit code, identifiers, sleutels, commando's, paden, URL's of feitelijke betekenis. Respecteer de gekozen aanspreekvorm (`u` of `je`, nooit mengen).
- **Nederlands boven Engels:** vervang onnodige leenwoorden (`prestaties`, `bijwerken`, `controleren`, `oplossen`, `opnieuw proberen`); behoud eigennamen en ingeburgerde termen (`app`, `database`, `e-mail`, `plugin`, `software`, `website`).
- **Concreet en neutraal:** schrap AI-taal, superlatieven en aanloopzinnen (*robuust*, *naadloos*, *uitgebreid*, *significant*, *het is belangrijk om te vermelden dat*) en vaagheid (*diverse*, *aspecten*, *zaken*, *etc.*).
- **Actief en kort:** schrijf actief, houd onderwerp en persoonsvorm bij elkaar, gebruik verbindingswoorden spaarzaam, vermijd geneste bijzinnen, één gedachte per alinea, gemiddeld 15–20 woorden per zin (max. ~25), inclusief en met uitleg bij afkortingen.
- **Notatie (Groene Boekje):** minimale hoofdletters; geen komma vóór `en` (tenzij bij verwarring); dubbele punt alleen vóór opsomming of toelichting; enkele quotes `'...'`; getallen t/m twaalf voluit, vanaf 13 in cijfers (`1.000`, rangtelwoorden `1e`, `2e`); `21 oktober 2025`; `14.30 uur`; `€ 1,50`; opsommingen zonder `;` (kleine letter bij zinsdeel, punt bij volzin); vermeld de bron bij overname.
- **Regel 36:** voeg geen ongevraagde AI-vermeldingen toe.
```

### Claude (app)

Gebruik de losse, kant-en-klare Claude Skill als je **BetterDutchie** met alle 37 regels, de vertaaltabel en de volledige naslag wilt inzetten via het skills-menu:

1. Download het kant-en-klare pakket [`claude-skill/better-dutchie.zip`](https://github.com/projectmark/BetterDutchie/raw/main/claude-skill/better-dutchie.zip) (bevat `better-dutchie/SKILL.md`, `references/dutch-style-guide.md`, `LICENSE` en `NOTICE.md`).
2. Zet in [claude.ai](https://claude.ai) via **Settings → Capabilities** de optie **Code execution and file creation** aan.
3. Ga naar **Customize → Skills**, upload `better-dutchie.zip` en schakel de skill in.

De broninhoud van de skill staat in [`claude-skill/better-dutchie/SKILL.md`](https://github.com/projectmark/BetterDutchie/blob/main/claude-skill/better-dutchie/SKILL.md). Wil je het pakket zelf opnieuw opbouwen? Voer `./scripts/build-claude-skill.ps1` (Windows) of `./scripts/build-claude-skill.sh` (macOS/Linux) uit.

## 💭 Feedback en bijdragen

Vragen, ideeën of een fout gevonden? Deel ze via [Discussions](https://github.com/projectmark/BetterDutchie/discussions) of open een melding in [Issues](https://github.com/projectmark/BetterDutchie/issues). Bijdragen zijn welkom via een wijzigingsverzoek (pull request).

## Licentie

Dit project valt onder de **Creative Commons Attribution 4.0 International License (CC BY 4.0)**. Zie [LICENSE](LICENSE) voor de licentietekst en [NOTICE.md](NOTICE.md) voor de bronvermelding en het overzicht van wijzigingen.

### Belangrijkste wijzigingen ten opzichte van het origineel

- verpakt als plugin voor Google Antigravity (`plugin.json`) en Claude Code (`.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json` en `SessionStart`-hook), plus een zelfstandige Claude Skill (`claude-skill/better-dutchie.zip`)
- drielaagse opzet toegevoegd (`rules/AGENTS.md`, gedeelde skills en sectiegerichte regelbereiken) om extra beurten en tokenverbruik sterk te beperken
- redigeerskill `/dutchie-improve` toegevoegd met parallelle bestandsverwerking en bevestiging bij meer dan drie bestanden
- kapotte Windows-symlink voor `dutch-style-guide.md` vervangen door het volledige, ongewijzigde referentiebestand
- projectregels verbreed naar `AGENTS.md`, `CLAUDE.md`, `GEMINI.md` en gebruikerswensen
- eigen teksten en beschrijvingen geschreven in het Nederlands volgens de 37 regels

BetterDutchie is een onafhankelijke bewerking en is niet gemaakt, beoordeeld of goedgekeurd door Leon Boshuizen, de Nederlandse Taalunie, de Rijksoverheid of de Europese Commissie.

### Onderliggende taalbronnen

- [Taaladvies.net](https://taaladvies.net) (Nederlandse Taalunie)
- [Rijksoverheidstijl](https://www.rijksoverheid.nl/onderwerpen/rijksoverheidstijl) (CC BY 4.0 NL)
- [EC Stijlgids Nederlands](https://commission.europa.eu/system/files/2023-10/Stijlgids-DGT-NL.pdf) (CC BY 4.0 International)
