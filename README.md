<div align="center">

<img src="assets/logo.png" alt="BetterDutchie-logo" width="108" height="108" />

# BetterDutchie

**Voor helder, beknopt en natuurlijk Nederlands.**  
Primair gebouwd voor **Google Antigravity** (plugin) en de **Gemini-app** (Instructies voor Gemini, Vaardigheid/Skill en Gem), met secundaire ondersteuning voor Claude Code, Claude en overige AI-apps — gebaseerd op 37 regels van **Taaladvies.net**, de **Rijksoverheid** en de **Europese Commissie**.

<p>
  <img src="https://img.shields.io/badge/versie-0.5.0-0F6CBD?style=flat-square" alt="Versie 0.5.0" />
  <img src="https://img.shields.io/badge/Primair-Antigravity_%7C_Gemini_app-0F6CBD?style=flat-square" alt="Primair voor Google Antigravity en de Gemini-app" />
  <img src="https://img.shields.io/badge/Regels-37-E8702A?style=flat-square" alt="37 schrijfregels" />
  <img src="https://img.shields.io/badge/Taal-Nederlands-0078D4?style=flat-square" alt="Nederlands" />
  <img src="https://img.shields.io/badge/Licentie-CC_BY_4.0-2EA44F?style=flat-square" alt="Licentie CC BY 4.0" />
</p>

<p>
  <a href="#google-antigravity"><img src="https://img.shields.io/badge/Installeer-Google_Antigravity-0F6CBD?style=for-the-badge" alt="Installeer voor Google Antigravity" /></a>
  <a href="#gemini-app"><img src="https://img.shields.io/badge/Instellen-Gemini_app-1A73E8?style=for-the-badge" alt="Instellen voor Gemini-app" /></a>
  <a href="#optie-2-gemini-vaardigheid-skill-uploaden"><img src="https://img.shields.io/badge/Download-Gemini_Skill-4285F4?style=for-the-badge" alt="Download Gemini-vaardigheid" /></a>
  <a href="#overige-platforms-secundair"><img src="https://img.shields.io/badge/Secundair-Claude_%26_overig-6E7681?style=for-the-badge" alt="Secundaire ondersteuning voor Claude en overige AI-apps" /></a>
</p>

<p>
  <a href="#-highlights">Highlights</a> ·
  <a href="#-overzicht">Overzicht</a> ·
  <a href="#-gebruik">Gebruik</a> ·
  <a href="#google-antigravity">Google Antigravity</a> ·
  <a href="#gemini-app">Gemini-app</a> ·
  <a href="#overige-platforms-secundair">Overige platforms</a> ·
  <a href="#licentie">Licentie</a>
</p>

</div>

---

**BetterDutchie** ondersteunt Nederlands taalgebruik in **Google Antigravity** en de **Gemini-app** (`gemini.google.com`, Android, iOS en Mac) — van chatantwoorden en e-mails tot documentatie, foutmeldingen, UI-teksten en commitberichten. De regels vervangen onnodig Engels, AI-stijl, passieve zinnen, lange zinnen en vaagheid door direct en verzorgd Nederlands. Secundair blijven ook een Claude Code-plugin en een losse Claude Skill beschikbaar.

> [!IMPORTANT]
> **Disclaimer AI-ontwikkeling:** BetterDutchie is hoofdzakelijk ontwikkeld met AI (**Google Antigravity**). AI-gegenereerde tekst en scripts kunnen fouten of onbedoelde wijzigingen bevatten. Controleer herschreven teksten en wijzigingen altijd zelf voordat je ze publiceert. De ontwikkelaar aanvaardt geen aansprakelijkheid voor fouten of gegevensverlies door het gebruik van deze plugin.

## 🌟 Highlights

- **37 praktische schrijfregels:** direct toepasbaar voor chatantwoorden, e-mails, documentatie, UI-teksten, foutmeldingen en commits
- **Volledige ondersteuning voor Google Antigravity:** altijd-actieve kernregels via `rules/AGENTS.md`, verdiepingsskill `dutch-style-guide` en redigeercommando `/dutchie-improve`
- **Drie routes voor de Gemini-app:** altijd actief via **Instructies voor Gemini**, kant-en-klaar uploadpakket [`gemini-app/better-dutchie.zip`](https://github.com/projectmark/BetterDutchie/raw/main/gemini-app/better-dutchie.zip) voor **Vaardigheden** (*Skills*) én kant-en-klare **Gem-instructies** voor Workspace-accounts
- **Zuinig met tokens (drielaagse opzet):** compacte basisregels werken zonder extra tool-aanroepen, terwijl verdieping en voorbeelden alleen per regelbereik laden
- **Veilige bewerking:** laat Engelstalige projecten, codeblokken, commando's, paden, sleutels, URL's en feitelijke betekenis ongemoeid
- **Bevestiging bij grotere projecten:** vraagt eerst bevestiging zodra `/dutchie-improve` meer dan drie bestanden vindt
- **Respecteert je projectstijl:** regels in `AGENTS.md`, `GEMINI.md`, `CLAUDE.md` en de gekozen aanspreekvorm ('u' of 'je') gaan altijd voor

## ℹ️ Overzicht

Veel Nederlandstalige AI-teksten en handleidingen bevatten Engels jargon, passieve constructies en lege superlatieven. BetterDutchie bundelt officiële Nederlandse schrijfadviezen in een drielaagse opzet die weinig tokens kost:

1. **Altijd-actieve kern (`rules/AGENTS.md` en `gemini-app/instructies-voor-gemini.md`):** bewaakt Nederlands taalgebruik direct bij elk Nederlandstalig antwoord in Antigravity en de Gemini-app.
2. **Skills en vaardigheden (`skills/` en `gemini-app/better-dutchie/`):** bieden de IT-vertaaltabel, alle 37 regels op nummer en een redigeerworkflow (waaronder `/dutchie-improve` in Antigravity en `/better-dutchie` in de Gemini-app).
3. **Sectiegerichte naslag (`references/dutch-style-guide.md`):** het volledige naslagwerk (~26 KB) wordt niet onnodig in zijn geheel geladen, maar gericht geraadpleegd op regelbereik of als kennisbestand.

| Onderdeel | Pad | Omschrijving |
| :--- | :--- | :--- |
| **Antigravity-manifest** | `plugin.json` | Antigravity-metadata en voorbeeldprompts |
| **Basisregels (Antigravity)** | `rules/AGENTS.md` | Compacte, altijd-actieve kern van de 37 regels (alleen actief bij Nederlandse tekst voor mensen) |
| **Verdiepingsskill** | `skills/dutch-style-guide/` | IT-vertaaltabel, overzicht van alle 37 regels en sectiegerichte verwijzingen op regelnummer |
| **Redigeerskill** | `skills/dutchie-improve/` | Loopt met `/dutchie-improve` Nederlandse teksten en projectbestanden gebatcht na |
| **Instructies voor Gemini** | [`gemini-app/instructies-voor-gemini.md`](https://github.com/projectmark/BetterDutchie/blob/main/gemini-app/instructies-voor-gemini.md) | Stappenplan en kopieerbare basisinstructie voor altijd-actief Nederlands in de Gemini-app |
| **Gemini-vaardigheid + zip** | [`gemini-app/better-dutchie.zip`](https://github.com/projectmark/BetterDutchie/raw/main/gemini-app/better-dutchie.zip) | Kant-en-klaar uploadpakket voor **Aanpassen → Vaardigheden** (*Skills*) met `SKILL.md` in de root, naslag, licentie en bronvermelding |
| **Gemini Gem-instructies** | [`gemini-app/gem-instructies.md`](https://github.com/projectmark/BetterDutchie/blob/main/gemini-app/gem-instructies.md) | Stappenplan en instructies voor een eigen BetterDutchie-Gem (handig voor Google Workspace-accounts) |
| **Scripts** | [`scripts/`](https://github.com/projectmark/BetterDutchie/tree/main/scripts) | Installatiescripts voor Antigravity en bouwscripts voor de Gemini- en Claude-vaardigheidspakketten (Windows, macOS en Linux) |
| **Icoon** | `assets/logo.png` | Fluent Design 2-icoon voor het pluginoverzicht in Antigravity |
| **Licentie en bronnen** | `LICENSE`, `NOTICE.md` | CC BY 4.0-licentie, bronvermelding en overzicht van wijzigingen |
| **Claude Code *(secundair)*** | [`.claude-plugin/`](https://github.com/projectmark/BetterDutchie/tree/main/.claude-plugin), [`claude-hooks/`](https://github.com/projectmark/BetterDutchie/tree/main/claude-hooks) | Manifest, marketplace en `SessionStart`-hook die `rules/AGENTS.md` en `skills/` hergebruiken |
| **Claude Skill *(secundair)*** | [`claude-skill/better-dutchie.zip`](https://github.com/projectmark/BetterDutchie/raw/main/claude-skill/better-dutchie.zip) | Los uploadpakket voor [claude.ai](https://claude.ai) |

### ✍️ Auteurs

- [Mark Tapking](https://github.com/projectmark) — BetterDutchie voor Google Antigravity, Gemini-app (en secundaire Claude-pakketten) met token-efficiënte architectuur
- [Leon Boshuizen](https://github.com/lboshuizen) — originele [*Dutch Style Guide*](https://github.com/lboshuizen/dutch-style-guide) (versie `1.1.1`, commit `f8cc344`, 23 oktober 2025)

## 🚀 Gebruik

### In Google Antigravity

Zodra de plugin actief is, gelden de Nederlandse basisregels automatisch voor Nederlandstalige antwoorden en teksten. Gebruik daarnaast de redigeerskill voor gerichte tekstredactie:

```text
/dutchie-improve
/dutchie-improve README.md
/dutchie-improve <tekst>
```

- **Zonder argument** — zoekt Nederlandse documentatie, foutmeldingen en UI-teksten in het actieve project en vraagt bevestiging bij meer dan drie bestanden
- **Met bestandspad (`README.md`)** — controleert en herschrijft alleen `README.md`
- **Met losse tekst** — herschrijft de tekst direct zonder extra tool-aanroepen en vat de wijzigingen kort samen (bijvoorbeeld van *'De performance wordt significant verbeterd door deze update.'* naar *'Deze update maakt de app sneller.'*)

### In de Gemini-app

- **Met Instructies voor Gemini:** alle Nederlandse antwoorden volgen automatisch de basisregels in elk nieuw gesprek.
- **Met de Gemini-vaardigheid (`better-dutchie`):** typ `/better-dutchie` (of `@better-dutchie`) in een chat om een tekst grondig te laten herschrijven, of laat Gemini de vaardigheid automatisch kiezen zodra je om Nederlandse tekstredactie vraagt.
- **Met de BetterDutchie-Gem:** open je Gem, plak je concepttekst of e-mail en ontvang direct de verbeterde versie met drie tot zes korte wijzigingspunten.

> **Claude Code *(secundair)*:** gebruik `/better-dutchie:dutchie-improve`, `/better-dutchie:dutchie-improve README.md` of `/better-dutchie:dutchie-improve <tekst>`.

## ⬇️ Installatie en instellen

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

---

### Gemini-app

De **Gemini-app** (`gemini.google.com`, Android, iOS en Mac) ondersteunt drie manieren om BetterDutchie te gebruiken. Voor de beste ervaring combineer je **Optie 1** (altijd-actieve basisregels in elke chat) met **Optie 2** (de volledige vaardigheid met naslag voor langere teksten).

#### Optie 1: Altijd actief in elke chat (Instructies voor Gemini)

Stel de kernregels één keer in, zodat Gemini elk Nederlands antwoord standaard helder en zonder onnodig Engels schrijft:

1. **Web (`gemini.google.com`):** klik linksonder op **Instellingen** → **Personal Intelligence → Instructies voor Gemini** (in sommige versies direct **Instellingen → Instructies voor Gemini** of **Opgeslagen informatie**).
2. **Mobiele app (Android/iOS):** tik rechtsboven op je **profielfoto** → **Personal Intelligence → Instructies voor Gemini** (of **Opgeslagen informatie**).
3. Plak onderstaand blok en sla op (ook los te openen in [`gemini-app/instructies-voor-gemini.md`](https://github.com/projectmark/BetterDutchie/blob/main/gemini-app/instructies-voor-gemini.md)).

```markdown
# BetterDutchie — Nederlands

- **Scope:** pas deze regels alleen toe op Nederlandse tekst voor mensen (antwoorden, e-mails, documentatie, UI-teksten en samenvattingen). Negeer ze bij andere talen en wijzig nooit code, commando's, sleutels, paden, URL's of feitelijke betekenis. Houd de gekozen aanspreekvorm consequent vast ('u' of 'je', nooit mengen).
- **Nederlands boven Engels:** vervang onnodige Engelse woorden door gewoon Nederlands ('prestaties', 'bijwerken', 'controleren', 'oplossen', 'opnieuw proberen', 'terugvaloptie', 'verouderd', 'tijdelijke oplossing', 'randgeval', 'De data zijn', 'realtime'). Behoud eigennamen en ingeburgerde termen ('app', 'database', 'e-mail', 'plugin', 'software', 'website').
- **Concreet en neutraal:** schrap AI-stijl, superlatieven en aanloopzinnen ('robuust', 'naadloos', 'uitgebreid', 'significant', 'het is belangrijk om te vermelden dat') en vage woorden ('diverse', 'aspecten', 'zaken', 'etc.').
- **Actief en kort:** schrijf actief, houd onderwerp en persoonsvorm dicht bij elkaar, gebruik verbindingswoorden spaarzaam en vermijd geneste bijzinnen. Zet één gedachte per alinea, houd zinnen rond 15–20 woorden (maximaal ~25), schrijf inclusief en leg onbekende afkortingen uit.
- **Notatie (Groene Boekje):** minimale hoofdletters; geen komma vóór 'en' (tenzij bij verwarring); dubbele punt alleen vóór een opsomming of toelichting; enkele aanhalingstekens ('...'); getallen t/m twaalf voluit, vanaf 13 in cijfers ('1.000', rangtelwoorden '1e', '2e'); '21 oktober 2025'; '14.30 uur'; '€ 1,50'; opsommingen zonder puntkomma (kleine letter bij zinsdeel, hoofdletter en punt bij volzin); vermeld de bron bij overname.
- **Regel 36:** voeg geen ongevraagde AI-vermeldingen toe.
```

> **Let op:** *Instructies voor Gemini* vereist een persoonlijk Google-account (18+). Gebruik je een werk- of schoolaccount (Google Workspace)? Gebruik dan Optie 2 of Optie 3 hieronder.

#### Optie 2: Gemini-vaardigheid (Skill) uploaden

Met het kant-en-klare vaardigheidspakket krijgt Gemini toegang tot alle 37 regels, de IT-vertaaltabel, de redigeerworkflow en het volledige naslagbestand (`references/dutch-style-guide.md`) in elke chat:

1. Download [`gemini-app/better-dutchie.zip`](https://github.com/projectmark/BetterDutchie/raw/main/gemini-app/better-dutchie.zip) (bevat `SKILL.md` direct in de hoofdmap, `references/dutch-style-guide.md`, `LICENSE.txt` en `NOTICE.md`).
2. Open [gemini.google.com](https://gemini.google.com) of de Gemini-app.
3. Ga via het navigatiemenu (eventueel eerst **Meer**) naar **Aanpassen → Vaardigheden** (*Customize → Skills*).
4. Klik op **Vaardigheid toevoegen / Uploaden** (*Add skill / Upload*) en kies `better-dutchie.zip`.
5. Controleer de naam (`better-dutchie`) en beschrijving en klik op **Opslaan**.

Daarna typ je `/better-dutchie` (of `@better-dutchie`) in een gesprek, of herkent Gemini de vaardigheid automatisch zodra je Nederlandse tekst schrijft of laat redigeren. De broninhoud staat in [`gemini-app/better-dutchie/SKILL.md`](https://github.com/projectmark/BetterDutchie/blob/main/gemini-app/better-dutchie/SKILL.md). Wil je het pakket zelf opnieuw bouwen? Voer `./scripts/build-gemini-skill.ps1` (Windows) of `./scripts/build-gemini-skill.sh` (macOS/Linux) uit.

#### Optie 3: Eigen Gem (Google Workspace en oudere accounts)

Zie je in jouw account nog **Gems** in plaats van **Vaardigheden** (zoals bij Google Workspace-accounts)? Maak dan een eigen **BetterDutchie-Gem**:

1. Open [gemini.google.com](https://gemini.google.com) in een desktopbrowser en ga links naar **Gems → Nieuwe Gem**.
2. Geef de Gem de naam `BetterDutchie — Nederlandse redacteur`.
3. Kopieer de kant-en-klare instructies uit [`gemini-app/gem-instructies.md`](https://github.com/projectmark/BetterDutchie/blob/main/gemini-app/gem-instructies.md) in het veld **Instructies**.
4. *(Optioneel maar aanbevolen)* Upload onder **Kennis** (*Knowledge*) het bestand [`skills/dutch-style-guide/references/dutch-style-guide.md`](https://github.com/projectmark/BetterDutchie/raw/main/skills/dutch-style-guide/references/dutch-style-guide.md) (hernoem naar `.txt` als je browser `.md` weigert).
5. Test de Gem rechts in het voorbeeldvenster en klik op **Opslaan**.

---

### Overige platforms (secundair)

BetterDutchie richt zich primair op **Google Antigravity** en de **Gemini-app**. Gebruik je daarnaast Claude Code, de Claude-app of een andere AI-app? De onderstaande integraties blijven beschikbaar en gebruiken dezelfde 37 regels.

<details>
<summary>Claude Code (plugin)</summary>

In Claude Code gebruikt **BetterDutchie** dezelfde `rules/AGENTS.md` en gedeelde `skills/` als in Antigravity. De `SessionStart`-hook injecteert de kernregels bij het starten, wissen of comprimeren van een sessie en gebruikt automatisch `node`, `python3`/`python` of PowerShell (op Windows). De redigeerskill roep je op via `/better-dutchie:dutchie-improve`.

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

</details>

<details>
<summary>Claude-app (Skill-pakket en Personal preferences)</summary>

- **Altijd actief:** plak het instructieblok uit [Optie 1 (Instructies voor Gemini)](#optie-1-altijd-actief-in-elke-chat-instructies-voor-gemini) in **Settings → Profile → Personal preferences**, *Custom Styles* of *Project instructions*.
- **Losse Claude Skill (alle 37 regels + naslag):**
  1. Download [`claude-skill/better-dutchie.zip`](https://github.com/projectmark/BetterDutchie/raw/main/claude-skill/better-dutchie.zip) (bevat `better-dutchie/SKILL.md`, `references/dutch-style-guide.md`, `LICENSE` en `NOTICE.md`).
  2. Zet in [claude.ai](https://claude.ai) via **Settings → Capabilities** de optie **Code execution and file creation** aan.
  3. Ga naar **Customize → Skills**, upload `better-dutchie.zip` en schakel de skill in.

Wil je het Claude-pakket zelf opnieuw opbouwen? Voer `./scripts/build-claude-skill.ps1` (Windows) of `./scripts/build-claude-skill.sh` (macOS/Linux) uit.

</details>

<details>
<summary>Overige AI-apps (zoals ChatGPT)</summary>

Plak het kopieerbare instructieblok uit [`gemini-app/instructies-voor-gemini.md`](https://github.com/projectmark/BetterDutchie/blob/main/gemini-app/instructies-voor-gemini.md) in **Custom Instructions** of de systeemprompt van je AI-app.

</details>

## 💭 Feedback en bijdragen

Vragen, ideeën of een fout gevonden? Deel ze via [Discussions](https://github.com/projectmark/BetterDutchie/discussions) of open een melding in [Issues](https://github.com/projectmark/BetterDutchie/issues). Bijdragen zijn welkom via een wijzigingsverzoek (pull request).

## Licentie

Dit project valt onder de **Creative Commons Attribution 4.0 International License (CC BY 4.0)**. Zie [LICENSE](LICENSE) voor de licentietekst en [NOTICE.md](NOTICE.md) voor de bronvermelding en het overzicht van wijzigingen.

### Belangrijkste wijzigingen ten opzichte van het origineel

- opgezet met primaire focus op Google Antigravity (`plugin.json`, `rules/AGENTS.md` en `skills/`) en de Gemini-app (`gemini-app/instructies-voor-gemini.md`, `gemini-app/better-dutchie.zip` en `gemini-app/gem-instructies.md`), plus secundaire ondersteuning voor Claude Code (`.claude-plugin/` en `claude-hooks/`) en Claude (`claude-skill/better-dutchie.zip`)
- drielaagse opzet toegevoegd (`rules/AGENTS.md`, gedeelde skills en sectiegerichte regelbereiken) om extra beurten en tokenverbruik te beperken
- redigeerskill `/dutchie-improve` toegevoegd met parallelle bestandsverwerking en bevestiging bij meer dan drie bestanden
- kapotte Windows-symlink voor `dutch-style-guide.md` vervangen door het volledige, ongewijzigde referentiebestand
- projectregels verbreed naar `AGENTS.md`, `GEMINI.md`, `CLAUDE.md` en gebruikerswensen
- eigen teksten en beschrijvingen geschreven in het Nederlands volgens de 37 regels

BetterDutchie is een onafhankelijke bewerking en is niet gemaakt, beoordeeld of goedgekeurd door Leon Boshuizen, de Nederlandse Taalunie, de Rijksoverheid of de Europese Commissie.

### Onderliggende taalbronnen

- [Taaladvies.net](https://taaladvies.net) (Nederlandse Taalunie)
- [Rijksoverheidstijl](https://www.rijksoverheid.nl/onderwerpen/rijksoverheidstijl) (CC BY 4.0 NL)
- [EC Stijlgids Nederlands](https://commission.europa.eu/system/files/2023-10/Stijlgids-DGT-NL.pdf) (CC BY 4.0 International)
