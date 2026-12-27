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

- `skills/dutch-style-guide/SKILL.md` — bewerkt vanuit de originele skill en de redigeerstappen uit `fabric-pattern/system.md`:
  - verwijzingen naar `CLAUDE.md` vervangen door algemene projectinstructies (`AGENTS.md`, `GEMINI.md` of expliciete gebruikerswensen);
  - relatieve verwijzing aangepast naar `references/dutch-style-guide.md`;
  - redigeervolgorde opgenomen als vaste werkwijze;
  - eigen tekst aangescherpt volgens de 37 regels (kortere zinnen, geen overbodig Engels en enkele aanhalingstekens bij voorbeelden);
  - vermelding van de oorspronkelijke auteur en onafhankelijke bewerking toegevoegd.

### Nieuw gemaakt door Mark Tapking (2026)

- `plugin.json` — manifest voor Antigravity
- `skills/dutchie-improve/SKILL.md` — het command `/dutchie-improve`
- `assets/logo.png` — Fluent Design 2-icoon voor de plugin
- `scripts/install-plugin.ps1` — installatiescript voor Windows (PowerShell)
- `scripts/install-plugin.sh` — installatiescript voor macOS en Linux
- `README.md` — documentatie en installatie-instructies
- `NOTICE.md` — dit bronvermeldings- en wijzigingsoverzicht

## Geen goedkeuring (no endorsement)

BetterDutchie is een onafhankelijke bewerking. Leon Boshuizen, de Nederlandse Taalunie, de Rijksoverheid en de Europese Commissie hebben deze plugin niet gemaakt, beoordeeld of goedgekeurd.

## Onderliggende taalbronnen

De stijlgids van Leon Boshuizen steunt op deze openbare bronnen:

- Europese Commissie — *Stijlgids Nederlands* (2025), CC BY 4.0 International: https://commission.europa.eu/system/files/2023-10/Stijlgids-DGT-NL.pdf
- Rijksoverheid — *Richtlijnen Rijksoverheidstijl*, CC BY 4.0 NL: https://www.rijksoverheid.nl/onderwerpen/rijksoverheidstijl
- Taaladvies.net en Nederlandse Taalunie — open adviezen en Woordenlijst Nederlandse Taal: https://taaladvies.net en https://woordenlijst.org
