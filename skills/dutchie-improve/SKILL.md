---
name: dutchie-improve
description: >-
  Use when the user invokes /dutchie-improve or asks to review and rewrite all
  Dutch texts in the current context or project according to the 37 rules of the
  Dutch Style Guide (Taaladvies.net, Rijksoverheid, EC).
---

# /dutchie-improve — Nederlandse teksten nalopen en herschrijven

Loop alle relevante Nederlandse teksten in het gevraagde bereik of de huidige context na. Herschrijf ze volgens de 37 regels in [dutch-style-guide.md](../dutch-style-guide/references/dutch-style-guide.md) (vanuit de pluginmap: `skills/dutch-style-guide/references/dutch-style-guide.md`).

## Gebruik

- **`/dutchie-improve`** (zonder argumenten) — inventariseer Nederlandse teksten in het actieve project (documentatie, README-bestanden, UI-teksten, foutmeldingen, helpteksten en versienotities).
- **`/dutchie-improve <pad>`** — richt je op één bestand of map (bijvoorbeeld `/dutchie-improve README.md` of `/dutchie-improve docs/`).
- **`/dutchie-improve <tekst>`** — herschrijf de meegegeven tekst direct en lever een kort overzicht van de wijzigingen.

## Werkwijze

1. **Lees de stijlgids.** Open [dutch-style-guide.md](../dutch-style-guide/references/dutch-style-guide.md) en [dutch-style-guide/SKILL.md](../dutch-style-guide/SKILL.md) zodat je de 37 regels exact toepast.
2. **Bepaal het bereik.**
   - **Losse tekst (`/dutchie-improve <tekst>`):** herschrijf de tekst direct.
   - **Eén bestand (`/dutchie-improve <pad>`):** controleer en herschrijf dat bestand direct.
   - **Zonder argumenten of een map:** zoek naar Nederlandse teksten in `README.md`, `*.md`, `docs/`, UI-teksten, foutmeldingen, taal- en wijzigingsbestanden. Sla build-, cache-, vendor-, lock-, binaire en verborgen mappen over (zoals `bin/`, `obj/`, `node_modules/`, `.git/`). Laat `references/dutch-style-guide.md` ongemoeid, tenzij de gebruiker er expliciet om vraagt.
   - **Bevestiging bij meer dan drie bestanden:** vind je zonder argumenten of in een map meer dan drie Nederlandse bestanden? Toon eerst een korte lijst met de gevonden bestanden en vraag bevestiging voordat je bestanden aanpast.
3. **Stem af op de context.**
   - Controleer `AGENTS.md`, `GEMINI.md` of andere projectregels; die gaan vóór de stijlgids bij conflicten.
   - Houd de bestaande aanspreekvorm van het project consequent aan (`u` bij formele of zakelijke projecten, `je`/`jij` als het project bewust informeel schrijft).
   - Respecteer **Regel 36 (AI-transparantie)**: voeg geen vermeldingen over AI-gebruik toe, tenzij het project of de gebruiker daarom vraagt.
4. **Herschrijf gericht en veilig.**
   - Vervang Engelse leenwoorden waar een goed Nederlands alternatief bestaat (`performance` → `prestaties`, `retry` → `opnieuw proberen`, `checken` → `controleren`, `fixen` → `oplossen`). Behoud eigennamen (OAuth2, Redis, Git) en ingeburgerde termen (`database`, `e-mail`, `website`).
   - Verwijder AI-stijl, superlatieven en vulwoorden (`uitgebreide`, `robuuste`, `naadloos`, `significant verbeterd`).
   - Zet passieve zinnen om naar actief waar de handelende persoon duidelijk of af te leiden is.
   - Splits lange zinnen (> 20–25 woorden) en geneste bijzinnen op.
   - Vervang vage termen (`zaken`, `aspecten`, `diverse`, `etc.`, `en dergelijke`) door concrete woorden.
   - Zet onderwerp en persoonsvorm dicht bij elkaar en controleer interpunctie, opsommingen, datums (`21 oktober 2025`), tijden (`14.30 uur`) en bedragen (`€ 1,50`).
   - **Wijzig nooit:** codeblokken, CLI-commando's, identifiers, JSON-/YAML-sleutels, URL's, bestandspaden, variabelen of feitelijke betekenis.
   - **Behoud structuur en opmaak:** pas alleen de Nederlandse zinnen aan; laat markdown-koppen, links en opmaak intact.
5. **Controleer en rapporteer.**
   - Loop de aangepaste teksten nog één keer langs op per ongeluk achtergebleven Engels, inconsistentie of gewijzigde betekenis.
   - Geef tot slot een kort, helder overzicht in het Nederlands:
     - welke bestanden of teksten zijn nagelopen;
     - welke bestanden zijn gewijzigd (met aanklikbare links);
     - de belangrijkste verbeteringen per categorie (Engels → Nederlands, AI-stijl, passief → actief, zinslengte, vaagheid, interpunctie en cijfers);
     - eventuele twijfelgevallen die om een keuze van de gebruiker vragen (zoals formele 'u' versus 'je').

## Uitgangspunt bij goede tekst

Is een tekst al helder en verzorgd? Maak dan geen veranderingen om het veranderen. Meld kort dat de tekst al aan de richtlijnen voldoet en pas alleen echte verbeterpunten aan.
