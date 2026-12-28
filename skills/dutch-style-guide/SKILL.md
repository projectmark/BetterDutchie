---
name: dutch-style-guide
description: Schrijf en redigeer helder Nederlands (documentatie, UI-teksten, foutmeldingen, commits) volgens 37 regels van Taaladvies.net, Rijksoverheid en EC.
---

# Nederlandse Stijlgids — Verdieping (37 regels)

Onafhankelijke Antigravity-bewerking op basis van [lboshuizen/dutch-style-guide](https://github.com/lboshuizen/dutch-style-guide) door Leon Boshuizen (CC BY 4.0). De dagelijkse kernregels staan al in `rules/AGENTS.md`; gebruik deze skill voor langere teksten, lastige vertalingen en gerichte naslag.

## Veelvoorkomende IT- en AI-vertalingen

| Vermijd | Gebruik |
| :--- | :--- |
| `performance` | `prestaties` of concreet (`laadt sneller`) |
| `retry` / `fallback` | `opnieuw proberen` / `terugvaloptie` |
| `payload` / `default` | `berichtinhoud` / `standaardwaarde` |
| `deprecated` / `breaking change` | `verouderd` / `niet-compatibele wijziging` |
| `workaround` / `edge case` | `tijdelijke oplossing` / `randgeval` |
| `checken` / `fixen` / `updaten` | `controleren` / `oplossen` / `bijwerken` |
| `submitten` / `cancellen` | `verzenden` of `opslaan` / `annuleren` |
| `De data is` / `email` / `real-time` | `De data zijn` / `e-mail` / `realtime` |

Behoud eigennamen (OAuth2, Redis, Git, WinUI 3), ingeburgerde termen (`app`, `database`, `e-mail`, `plugin`, `software`, `website`) en projectspecifieke conventies.

## Alle 37 regels op nummer

- **Algemeen:** (1) helder en beknopt, (2) gewone woorden, (3) concreet i.p.v. vaag, (4) actieve vorm, (5) korte zinnen (15–20 woorden, max. ~25), (6) één gedachte per alinea
- **Toon:** (7) neutraal zonder superlatieven, (8) `u` bij formele tekst (consequent `u` of `je`), (9) inclusief en genderneutraal, (10) schrijf voor de lezer, (11) toegankelijk (WCAG, afkortingen uitleggen)
- **Woordkeuze:** (12) Groene Boekje (`woordenlijst.org`), (13) Nederlands boven Engels leenwoord, (14) consistente terminologie
- **Zinsbouw:** (15) onderwerp en persoonsvorm dicht bij elkaar, (16) verbindingswoorden spaarzaam, (17) geen geneste bijzinnen
- **Interpunctie:** (18) minimale hoofdletters, (19) geen komma vóór `en` (tenzij bij verwarring), (20) punt na elke volzin, (21) dubbele punt vóór opsomming/toelichting, (22) enkele aanhalingstekens `'...'` (`"..."` alleen binnen citaat)
- **Cijfers en eenheden:** (23) getallen t/m twaalf voluit, (24) vanaf 13 in cijfers (`1.000` met punt; rangtelwoorden `1e`, `2e`), (25) datum `21 oktober 2025`, (26) tijd `14.30 uur`, (27) valuta `€ 1,50`
- **Opsommingen en citaten:** (28) kleine letter bij zinsdeel, (29) hoofdletter en punt bij volledige zin, (30) geen puntkomma aan regeleinde, (31) citaten tussen `'...'`, (32) bron vermelden bij overname
- **AI en controle:** (33) AI-tekst systematisch nalopen, (34) automatische spellingcontrole + menselijke tooncontrole, (35) vertalingen altijd naredigeren, (36) geen AI-vermelding tenzij context of gebruiker daarom vraagt, (37) menselijke eindverantwoordelijkheid

## Gerichte naslag (lees nooit het hele referentiebestand)

Lees [dutch-style-guide.md](./references/dutch-style-guide.md) **nooit volledig** (~26 KB). Roep `read_file` met `StartLine` en `EndLine` alleen aan voor de sectie waarover je voorbeelden zoekt:

- **Algemene principes (1–6):** `StartLine: 94`, `EndLine: 198`
- **Toon en stijl (7–11):** `StartLine: 199`, `EndLine: 246`
- **Woordkeuze en leenwoorden (12–14):** `StartLine: 247`, `EndLine: 297`
- **Zinsbouw (15–17):** `StartLine: 298`, `EndLine: 337`
- **Interpunctie en hoofdletters (18–22):** `StartLine: 338`, `EndLine: 388`
- **Cijfers, datum, tijd en valuta (23–27):** `StartLine: 389`, `EndLine: 451`
- **Opsommingen en citaten (28–32):** `StartLine: 452`, `EndLine: 494`
- **AI en digitale toepassing (33–37):** `StartLine: 495`, `EndLine: 551`
- **Bijlage A — Domeinvoorbeelden (commits, PR's, UI, README, API, e-mail, releases):** `StartLine: 552`, `EndLine: 696`
