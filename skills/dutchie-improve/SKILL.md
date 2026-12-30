---
name: dutchie-improve
description: Redigeerworkflow voor /dutchie-improve en het systematisch controleren en herschrijven van Nederlandse projectbestanden, mappen of langere teksten volgens de 37 schrijfregels. Niet nodig voor één korte zin in de chat.
argument-hint: "[bestand, map of tekst]"
---

# `/dutchie-improve` — Nederlandse teksten redigeren

Controleer en herschrijf Nederlandse teksten volgens de 37 regels (zie actieve `rules/AGENTS.md`). Open `dutch-style-guide` **niet** standaard; raadpleeg alleen bij specifieke twijfel het betreffende regelbereik in `../dutch-style-guide/references/dutch-style-guide.md`.

Regelbereiken bij twijfel: 1–6 (`94–198`), 7–11 (`199–246`), 12–14 (`247–297`), 15–17 (`298–337`), 18–22 (`338–388`), 23–27 (`389–451`), 28–32 (`452–494`), 33–37 (`495–551`), Bijlage A domeinvoorbeelden (`552–696`).

## 1. Bepaal het bereik (minimale beurten)

- **Losse tekst (`/dutchie-improve <tekst>`):** herschrijf direct zonder tool-aanroepen. Lever:
  1. **Verbeterde tekst** (direct bruikbaar)
  2. **Belangrijkste wijzigingen** (drie tot zes korte punten)
- **Eén bestand (`/dutchie-improve <pad>`):** lees het doelbestand (en root `AGENTS.md`/`CLAUDE.md`/`GEMINI.md` als die nog niet bekend zijn) **parallel in één beurt** en pas het bestand direct aan.
- **Map of heel project (`/dutchie-improve` of `/dutchie-improve <map>`):**
  1. Inventariseer kandidaatbestanden met Nederlandse tekst (`README*.md`, `CHANGELOG.md`, `docs/**/*.md`, UI-/taalbestanden zoals `Data/*.json` of `.resx`). Sla `bin/`, `obj/`, `publish/`, `node_modules/`, `dist/`, `.git/`, lockfiles, `LICENSE*`, `COPYING*`, `THIRD_PARTY*` en `references/dutch-style-guide.md` over.
  2. **Meer dan drie bestanden?** Wijzig nog niets. Toon de gevonden bestanden en vraag bevestiging via een keuzekaart (`ask_question` / `AskUserQuestion`) of een korte vraag:
     - *(Recommended) Alle gevonden bestanden verbeteren*
     - *Alleen documentatie (`*.md`)*
     - *Annuleren*
  3. **Batch uitvoering:** lees goedgekeurde bestanden **parallel in één beurt** en voer alle aanpassingen parallel in één beurt uit (of verwerk meer dan tien grote bestanden in compacte batches/subagents zodat de hoofdcontext klein blijft).

## 2. Redigeervolgorde en veiligheidsgrenzen

1. **Context eerst:** volg projectregels (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`), behoud de gekozen aanspreekvorm (`u` of `je`) en voeg geen AI-vermeldingen toe (regel 36).
2. **Verbeter in vaste volgorde:**
   - onnodig Engels → natuurlijk Nederlands (behoud eigennamen en ingeburgerde IT-termen)
   - AI-stijl, superlatieven en aanloopzinnen schrappen
   - passief → actief waar de handelende partij bekend is
   - zinnen > 20–25 woorden en geneste bijzinnen splitsen, onderwerp en persoonsvorm dicht bij elkaar
   - vage woorden (*diverse*, *aspecten*, *zaken*, *etc.*) concreet maken
   - Groene Boekje, enkele aanhalingstekens `'...'`, getallen (t/m twaalf voluit, vanaf 13 in cijfers met `1.000`, rangtelwoorden `1e`/`2e`), datum (`21 oktober 2025`), tijd (`14.30 uur`), valuta (`€ 1,50`) en opsommingen (geen `;`)
3. **Harde grenzen:**
   - **Wijzig nooit:** codeblokken, CLI-commando's, identifiers, JSON-/YAML-sleutels, bestandspaden, variabelen, URL's of feitelijke betekenis.
   - **Al goed?** Verander niets om het veranderen; meld kort dat het bestand al voldoet.

## 3. Afronding

Geef een compact overzicht in het Nederlands met:
- gecontroleerde en gewijzigde bestanden als klikbare `[bestandsnaam](file:///...)`-links in Antigravity, of als leesbare relatieve paden in een terminal zoals Claude Code
- kernverbeteringen per categorie
- eventuele keuzes die de gebruiker nog zelf moet bepalen
