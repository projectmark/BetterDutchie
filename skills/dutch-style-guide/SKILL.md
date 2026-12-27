---
name: dutch-style-guide
description: >-
  Use when writing, editing, or reviewing any Dutch text for humans — including
  documentation, README files, UI text, error messages, commit messages, emails,
  and reports. Applies 37 practical rules from Taaladvies.net, Rijksoverheid, and
  the European Commission to eliminate English leakage, AI-style superlatives,
  passive voice, long sentences, and vagueness.
---

# Helder en Beknopt Schrijven in het Nederlands

Deze skill combineert 37 praktische Nederlandse schrijfregels van Taaladvies.net, de Rijksoverheid en de Europese Commissie. Het is een onafhankelijke bewerking voor Antigravity op basis van [lboshuizen/dutch-style-guide](https://github.com/lboshuizen/dutch-style-guide) door Leon Boshuizen (CC BY 4.0).

**Laad alleen wanneer nodig:** De volledige stijlgids met voorbeelden staat in [dutch-style-guide.md](./references/dutch-style-guide.md) (~26 KB). Lees dat bestand alleen wanneer je langere Nederlandse tekst schrijft of grondig redigeert.

## Wanneer deze skill gebruiken

Activeer deze skill zodra je Nederlandse tekst schrijft, vertaalt of verbetert die een mens gaat lezen:

- Documentatie, README-bestanden en technische uitleg
- UI-teksten, foutmeldingen, helpteksten en meldingen
- Commitberichten, beschrijvingen van wijzigingsverzoeken (pull requests) en versienotities
- E-mails, rapporten, samenvattingen en klantcommunicatie
- Redigeren van bestaande Nederlandse of door AI geschreven tekst

## Conflictregel en AI-transparantie

- **Projectregels gaan voor:** Bij conflicten tussen deze stijlgids en projectinstructies (`AGENTS.md`, `GEMINI.md` of expliciete gebruikerswensen) gelden de projectinstructies.
- **Regel 36 (AI-transparantie):** Vermeld AI-gebruik niet standaard in commits, documentatie of eindteksten, tenzij de gebruiker of context daar expliciet om vraagt (bijvoorbeeld bij wetenschappelijk werk of contracten). Vraag bij twijfel eerst om bevestiging.

## Werkwijze

### Bij nieuw schrijven
1. Schrijf direct actief, concreet en in natuurlijk Nederlands.
2. Raadpleeg [dutch-style-guide.md](./references/dutch-style-guide.md) bij twijfel over spelling, stijl, cijfers of domeinvoorbeelden (Bijlage A).
3. Loop voor het opleveren de alarmsignalen hieronder na.

### Bij het redigeren van bestaande tekst
1. Lees de brontekst en behoud de intentie, toon en feitelijke inhoud.
2. Verbeter in deze volgorde:
   - Vervang Engelse leenwoorden waar een goed Nederlands alternatief bestaat (`performance` → `prestaties`, `retry` → `opnieuw proberen`, `payload` → `berichtinhoud`, `checken` → `controleren`, `fixen` → `oplossen`).
   - Schrap AI-stijl en superlatieven (`uitgebreide`, `robuuste`, `naadloos`, `significant verbeterd`, `het is belangrijk om te vermelden dat`).
   - Zet passieve zinnen om naar actief (`wordt ingevuld door de medewerker` → `de medewerker vult in`).
   - Splits lange zinnen (> 20–25 woorden) en geneste bijzinnen op.
   - Vervang vage woorden (`zaken`, `aspecten`, `diverse`, `etc.`, `en dergelijke`) door concrete termen.
   - Zet onderwerp en persoonsvorm dicht bij elkaar.
   - Controleer interpunctie, cijfers, datumnotatie en opsommingen.
3. Lever bij redigeerverzoeken standaard twee korte onderdelen:
   - **Verbeterde tekst** — direct bruikbaar, zonder tussentijdse opmerkingen.
   - **Belangrijkste wijzigingen** — 3 tot 6 bondige punten met eventueel het regelnummer.
   *(Als de gebruiker alleen de eindtekst vraagt, geef dan alleen de verbeterde tekst.)*

## Alarmsignalen — stop en controleer

- **Onnodig Engels:** Behoud een Engelse term alleen als het een eigennaam is (OAuth2, Redis, Git) of volledig ingeburgerd Nederlands (`database`, `e-mail`, `website`). Twijfelgeval? Vertaal.
- **AI-taal en vulwoorden:** Geen opgeblazen bijvoeglijke naamwoorden of statistieken zonder context (bijvoorbeeld 'Alle 15 tests slagen' zonder te noemen wat er is gewijzigd).
- **Passieve vorm:** Gebruik de lijdende vorm alleen als de handelende persoon onbekend of echt niet relevant is.
- **Te lange zinnen:** Richtlijn is gemiddeld 15–20 woorden; maximaal ~25 woorden.
- **Vage verwijzingen:** Verwijs in documentatie of commits alleen naar daadwerkelijk bestaande bestanden en keuzes.

## Veelgemaakte fouten

| Fout | Vermijd | Gebruik |
| --- | --- | --- |
| Engelse leenwoorden | `performance`, `retry`, `debugging` | `prestaties`, `herhalen`, `foutopsporing` |
| AI-stijl superlatief | 'robuuste, uitgebreide oplossing' | beschrijf concreet wat de oplossing doet |
| Engels en Nederlands mengen | 'Redis-based session caching' | 'sessieopslag met Redis' |
| Statistieken zonder context | 'Alle 23 tests slagen' | benoem wat er is gewijzigd of opgelost |
| Lange zinnen | 30+ woorden met geneste bijzinnen | korte hoofdzinnen van maximaal ~20 woorden |
| Vaagheid | 'diverse aspecten', 'enzovoort' | noem de concrete onderdelen |

## Overzicht van de 37 regels

Zie [dutch-style-guide.md](./references/dutch-style-guide.md) voor volledige uitleg en voorbeelden per regel:

- **Algemene principes:** (1) Helder en beknopt, (2) Gewone woorden boven jargon, (3) Geen vaagheid, (4) Actieve vorm, (5) Korte zinnen, (6) Eén gedachte per alinea
- **Toon en stijl:** (7) Neutraal en professioneel, (8) U-vorm voor formele communicatie, (9) Inclusief en genderneutraal, (10) Schrijf voor de lezer, (11) Toegankelijk (WCAG)
- **Woordkeuze:** (12) Groene Boekje (`woordenlijst.org`), (13) Geen Engels als Nederlands bestaat, (14) Consistente terminologie
- **Zinsbouw:** (15) Onderwerp en werkwoord dicht bij elkaar, (16) Verbindingswoorden spaarzaam, (17) Geen geneste bijzinnen
- **Interpunctie:** (18) Hoofdletters minimaal, (19) Geen komma vóór 'en', (20) Punt per zin, (21) Dubbele punt bij opsommingen, (22) Nederlandse aanhalingstekens
- **Cijfers en data:** (23) Tot twaalf voluit, (24) Cijfers vanaf 13 (met punt als duizendtalscheider: `1.000`), (25) Datum: `21 oktober 2025`, (26) Tijd: `14.30 uur`, (27) Valuta: `€ 1,50`
- **Opsommingen:** (28) Kleine letter, (29) Punt bij volledige zin, (30) Geen puntkomma
- **Citaten:** (31) Enkele aanhalingstekens `'...'`, (32) Vermeld bron
- **AI en digitaal:** (33) Controleer AI-output systematisch, (34) Automatiseer spellingscontrole, (35) Vertaal en redigeer altijd na, (36) Transparantie over AI-gebruik (zie conflictregel), (37) Menselijke verantwoordelijkheid

## Tip voor lange teksten

Werk je met een groot document of beperkte context? Schrijf eerst je concept en laat daarna een aparte redigeerstap (of subagent) de tekst nalopen met [dutch-style-guide.md](./references/dutch-style-guide.md).
