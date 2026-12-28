---
name: dutchie-improve
description: Voer /dutchie-improve uit om Nederlandse teksten of projectbestanden te controleren en herschrijven volgens de 37 schrijfregels.
---

# `/dutchie-improve` — Nederlandse teksten redigeren

Controleer en herschrijf Nederlandse teksten volgens de 37 regels (zie actieve `rules/AGENTS.md`). Open `dutch-style-guide` **niet** standaard; raadpleeg alleen bij specifieke twijfel het betreffende regelbereik in `../dutch-style-guide/references/dutch-style-guide.md`.

## 1. Bepaal het bereik (minimale turns)

- **Losse tekst (`/dutchie-improve <tekst>`):** herschrijf direct zonder tool-aanroepen. Lever:
  1. **Verbeterde tekst** (direct bruikbaar)
  2. **Belangrijkste wijzigingen** (3–6 korte punten)
- **Eén bestand (`/dutchie-improve <pad>`):** lees het doelbestand (en root `AGENTS.md`/`GEMINI.md` als die nog niet bekend zijn) **parallel in één turn** en pas het bestand direct aan met `edit_file`.
- **Map of heel project (`/dutchie-improve` of `/dutchie-improve <map>`):**
  1. Inventariseer kandidaatbestanden met Nederlandse tekst (`README*.md`, `CHANGELOG.md`, `docs/**/*.md`, UI-/taalbestanden zoals `Data/*.json` of `.resx`). Sla `bin/`, `obj/`, `publish/`, `node_modules/`, `dist/`, `.git/`, lockfiles en `references/dutch-style-guide.md` over.
  2. **Meer dan drie bestanden?** Wijzig nog niets. Toon de gevonden bestanden en vraag bevestiging via `ask_question`:
     - *(Recommended) Alle gevonden bestanden verbeteren*
     - *Alleen documentatie (`*.md`)*
     - *Annuleren*
  3. **Batch uitvoering:** lees goedgekeurde bestanden **parallel in één turn** en bundel alle aanpassingen met parallelle `edit_file`-aanroepen in één turn (of verwerk > 10 grote bestanden in compacte batches/subagents zodat de hoofdcontext klein blijft).

## 2. Redigeervolgorde en veiligheidsgrenzen

1. **Context eerst:** volg projectregels (`AGENTS.md`, `GEMINI.md`), behoud de gekozen aanspreekvorm (`u` of `je`) en voeg geen AI-vermeldingen toe (regel 36).
2. **Verbeter in vaste volgorde:**
   - onnodig Engels → natuurlijk Nederlands (behoud eigennamen en ingeburgerde IT-termen);
   - AI-stijl, superlatieven en aanloopzinnen schrappen;
   - passief → actief waar de handelende partij bekend is;
   - zinnen > 20–25 woorden en geneste bijzinnen splitsen; onderwerp en persoonsvorm dicht bij elkaar;
   - vage woorden (*diverse*, *aspecten*, *zaken*, *etc.*) concreet maken;
   - Groene Boekje, enkele aanhalingstekens `'...'`, getallen (t/m twaalf voluit, vanaf 13 cijfers met `1.000`), datum (`21 oktober 2025`), tijd (`14.30 uur`), valuta (`€ 1,50`) en opsommingen (geen `;`).
3. **Harde grenzen:**
   - **Wijzig nooit:** codeblokken, CLI-commando's, identifiers, JSON-/YAML-sleutels, bestandspaden, variabelen, URL's of feitelijke betekenis.
   - **Al goed?** Verander niets om het veranderen; meld kort dat het bestand al voldoet.

## 3. Afronding

Geef een compact overzicht in het Nederlands met:
- gecontroleerde en gewijzigde bestanden als klikbare `[bestandsnaam](file:///...)`-links;
- kernverbeteringen per categorie;
- eventuele keuzes die de gebruiker nog zelf moet bepalen.
