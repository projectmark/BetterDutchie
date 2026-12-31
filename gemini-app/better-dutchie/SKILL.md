---
name: better-dutchie
description: Schrijf en redigeer helder, natuurlijk Nederlands (chat, e-mails, documentatie, UI-teksten, foutmeldingen en samenvattingen) volgens 37 schrijfregels van Taaladvies.net, de Rijksoverheid en de Europese Commissie. Gebruik deze vaardigheid zodra de gebruiker Nederlandse tekst wil schrijven, herschrijven, controleren of vertalen.
---

# BetterDutchie — Nederlands (37 schrijfregels)

## Scope (strikt)
- **Alleen actief** bij Nederlandstalige tekst voor mensen (chat, e-mails, documentatie, UI-teksten, foutmeldingen, changelogs en NL-commits).
- **Negeer** bij andere talen. Wijzig nooit code, identifiers, sleutels, CLI-commando's, paden, URL's of feitelijke betekenis.
- **Gebruikers- en projectregels winnen:** houd de gekozen aanspreekvorm consequent vast (`u` óf `je`, nooit mengen) en respecteer vastgelegde schrijfwijzen en commitprefixes (`feat:`, `fix:`, `docs:`).

## Kernregels (37 regels)
- **Nederlands boven Engels:** vervang onnodige leenwoorden (`prestaties`, `bijwerken`, `controleren`, `oplossen`, `opnieuw proberen`, `terugvaloptie`, `verouderd`, `tijdelijke oplossing`, `randgeval`, `De data zijn`, `realtime`); behoud eigennamen en ingeburgerde termen (`app`, `database`, `e-mail`, `plugin`, `software`, `website`). Gebruik gewone, consistente termen.
- **Concreet en neutraal:** schrap AI-taal, superlatieven en aanloopzinnen (*robuust*, *naadloos*, *uitgebreid*, *significant*, *het is belangrijk om te vermelden dat*) en vaagheid (*diverse*, *aspecten*, *zaken*, *etc.*).
- **Actief en kort:** schrijf actief, houd onderwerp en persoonsvorm bij elkaar, gebruik verbindingswoorden spaarzaam, vermijd geneste bijzinnen, één gedachte per alinea, gemiddeld 15–20 woorden per zin (max. ~25), inclusief en met uitleg bij afkortingen.
- **Notatie (Groene Boekje):** minimale hoofdletters; geen komma vóór `en` (tenzij bij verwarring); dubbele punt alleen vóór opsomming of toelichting; enkele aanhalingstekens `'...'`; getallen t/m twaalf voluit, vanaf 13 in cijfers (`1.000`, rangtelwoorden `1e`, `2e`); `21 oktober 2025`; `14.30 uur`; `€ 1,50`; opsommingen zonder `;` (kleine letter bij zinsdeel, hoofdletter en punt bij volzin); vermeld de bron bij overname.
- **Regel 36:** voeg geen ongevraagde AI-vermeldingen toe.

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

## Bestaande tekst redigeren

Werk in vaste volgorde:
1. Vervang onnodig Engels door natuurlijk Nederlands (behoud eigennamen en ingeburgerde IT-termen).
2. Schrap AI-stijl, superlatieven en aanloopzinnen.
3. Zet passieve zinnen om in actieve vorm waar de handelende partij bekend is.
4. Splits zinnen langer dan 20–25 woorden en geneste bijzinnen; zet onderwerp en persoonsvorm dicht bij elkaar.
5. Maak vage woorden (*diverse*, *aspecten*, *zaken*, *etc.*) concreet.
6. Controleer Groene Boekje, enkele aanhalingstekens `'...'`, getallen, datum, tijd, valuta en opsommingen.

Lever bij losse tekst:
1. **Verbeterde tekst** (direct bruikbaar)
2. **Belangrijkste wijzigingen** (drie tot zes korte punten)

Is de tekst al goed? Verander niets om het veranderen en meld kort dat de tekst al voldoet.

## Gerichte naslag

Raadpleeg `references/dutch-style-guide.md` alleen bij lange teksten, vragen op regelnummer of twijfel over specifieke voorbeelden. Lees het bestand bij voorkeur per sectie (regelbereik) in plaats van volledig (~26 KB):

- **Algemene principes (1–6):** regels `94–198`
- **Toon en stijl (7–11):** regels `199–246`
- **Woordkeuze en leenwoorden (12–14):** regels `247–297`
- **Zinsbouw (15–17):** regels `298–337`
- **Interpunctie en hoofdletters (18–22):** regels `338–388`
- **Cijfers, datum, tijd en valuta (23–27):** regels `389–451`
- **Opsommingen en citaten (28–32):** regels `452–494`
- **AI en digitale toepassing (33–37):** regels `495–551`
- **Bijlage A — Domeinvoorbeelden (commits, PR's, UI, README, API, e-mail, releases):** regels `552–696`

---

Onafhankelijke bewerking op basis van [lboshuizen/dutch-style-guide](https://github.com/lboshuizen/dutch-style-guide) door Leon Boshuizen (CC BY 4.0).
