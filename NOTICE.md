# Bronvermelding en wijzigingsoverzicht (CC BY 4.0)

Dit document geeft de volledige bronvermelding en het overzicht van wijzigingen voor **BetterDutchie**, conform de voorwaarden van de Creative Commons Attribution 4.0 International License (CC BY 4.0).

## Originele bron (TASL)

- **Titel:** Dutch Style Guide (*Nederlandse Stijlgids — Helder Schrijven*)
- **Auteur:** Leon Boshuizen
- **Bron:** https://github.com/lboshuizen/dutch-style-guide (versie `1.1.1`, commit `f8cc3440b019e68f97ee11396dc0286f7bd50f08`, 23 oktober 2025)
- **Licentie:** [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) (volledige tekst: https://creativecommons.org/licenses/by/4.0/legalcode)

## Overzicht per onderdeel

### Ongewijzigd overgenomen

- `skills/dutch-style-guide/references/dutch-style-guide.md` — letterlijke kopie van `dutch-style-guide.md` uit de originele bron (inclusief oorspronkelijke frontmatter, 37 regels en Bijlage A). De kapotte relatieve symlink op Windows is hiermee vervangen door het volledige bestand.

### Bewerkt ten opzichte van het origineel

- `skills/dutch-style-guide/SKILL.md` — herschreven tot een compacte, platformonafhankelijke verdiepingsskill op basis van de originele skill en `fabric-pattern/system.md`:
  - `AGENTS.md`, `GEMINI.md`, `CLAUDE.md` en gebruikerswensen ondersteund voor Antigravity en secundaire platforms
  - frontmatter en inhoud ingekort en naar het Nederlands omgezet voor lager tokenverbruik per turn
  - IT- en AI-vertaaltabel en genummerd overzicht van alle 37 regels gecomprimeerd
  - sectiegerichte index met exacte regelbereiken (`StartLine`–`EndLine`) toegevoegd naar `references/dutch-style-guide.md`, zodat het volledige referentiebestand nooit onnodig in de context hoeft te worden geladen
  - frontmatter afgeschermd (`disable-slash-command: true`, `user-invocable: false`) en triggerbeschrijving aangescherpt tegen onnodige activaties
  - vermelding van de oorspronkelijke auteur en onafhankelijke bewerking opgenomen

### Nieuw gemaakt door Mark Tapking (2026)

- `plugin.json` — manifest voor Google Antigravity
- `rules/AGENTS.md` — compacte, altijd-actieve Nederlandse basisregels met strikte scope voor Google Antigravity (en hergebruikt door Claude Code)
- `skills/dutchie-improve/SKILL.md` — gebatchte redigeerskill `/dutchie-improve` met directe regelbereikindex, `argument-hint` en platformbewuste links
- `gemini-app/instructies-voor-gemini.md` — stappenplan en altijd-actieve basisinstructies voor *Instructies voor Gemini* in de Gemini-app (web en mobiel)
- `gemini-app/gem-instructies.md` — stappenplan en systeeminstructies voor een eigen BetterDutchie-Gem (Google Workspace en accounts met Gems)
- `gemini-app/better-dutchie/SKILL.md` en `gemini-app/better-dutchie.zip` — zelfstandige Gemini-vaardigheid (Agent Skills-formaat) en kant-en-klaar uploadpakket met `SKILL.md` in de root
- `scripts/install-plugin.ps1` — installatiescript voor Google Antigravity op Windows (PowerShell)
- `scripts/install-plugin.sh` — installatiescript voor Google Antigravity op macOS en Linux
- `scripts/build-gemini-skill.ps1` — bouwscript voor `gemini-app/better-dutchie.zip` op Windows (PowerShell)
- `scripts/build-gemini-skill.sh` — bouwscript voor `gemini-app/better-dutchie.zip` op macOS en Linux
- `.claude-plugin/plugin.json` — secundair manifest voor Claude Code (gebruikt gedeelde `skills/` en `claude-hooks/hooks.json`)
- `.claude-plugin/marketplace.json` — secundaire enkele-plugin marketplace voor Claude Code ouder dan `v2.1.337`
- `claude-hooks/hooks.json`, `claude-hooks/session-start.sh`, `claude-hooks/session-start.mjs` en `claude-hooks/session-start.ps1` — secundaire `SessionStart`-hook die `rules/AGENTS.md` bij sessiestart, wissen of comprimeren injecteert in Claude Code met automatische terugvaloptie via `node`, `python3`/`python` of PowerShell (`timeout` vijf seconden)
- `claude-skill/better-dutchie/SKILL.md` en `claude-skill/better-dutchie.zip` — secundaire zelfstandige vaardigheid en kant-en-klaar uploadpakket voor Claude.ai
- `scripts/build-claude-skill.ps1` — bouwscript voor `claude-skill/better-dutchie.zip` op Windows (PowerShell)
- `scripts/build-claude-skill.sh` — bouwscript voor `claude-skill/better-dutchie.zip` op macOS en Linux
- `assets/logo.png` — Fluent Design 2-icoon voor de plugin
- `.gitattributes` — vaste regeleinden voor scripts, hooks en binaire zipbestanden
- `README.md` — documentatie en installatie-instructies
- `NOTICE.md` — dit bronvermeldings- en wijzigingsoverzicht

## Geen goedkeuring (no endorsement)

BetterDutchie is een onafhankelijke bewerking. Leon Boshuizen, de Nederlandse Taalunie, de Rijksoverheid en de Europese Commissie hebben deze plugin niet gemaakt, beoordeeld of goedgekeurd.

## Onderliggende taalbronnen

De stijlgids van Leon Boshuizen steunt op deze openbare bronnen:

- Europese Commissie — *Stijlgids Nederlands* (2025), CC BY 4.0 International: https://commission.europa.eu/system/files/2023-10/Stijlgids-DGT-NL.pdf
- Rijksoverheid — *Richtlijnen Rijksoverheidstijl*, CC BY 4.0 NL: https://www.rijksoverheid.nl/onderwerpen/rijksoverheidstijl
- Taaladvies.net en Nederlandse Taalunie — open adviezen en Woordenlijst Nederlandse Taal: https://taaladvies.net en https://woordenlijst.org
