# TOXIQLOOT 1.1.2 – UI-Polish + deutsche Berufsgruppen (Abschluss)

Stand: 2026-11-24 (Wiederaufnahme nach Abbruch) · Version **1.1.2** lokal · kein Push/Commit/Publish.  
Kontrolle: **nur Cursor** (kein CodeRabbit).

---

## 0. Wiederaufnahme nach Abbruch

### Was vor dem Abbruch bereits umgesetzt war
Claude Opus hatte den UI-Polish vollständig abgeschlossen:
- zentrale EN→DE-Map `Services/ProfessionGroupLabels_deDE.lua`
- Wiring in `Services/Nav.lua` + `UI/Main-nav3-dyn.lua`
- grüne Acq-Platzhalter entfernt, Plus/Minus-Aufklapp-Symbole
- Materialfenster: `T.Paint` nach `SetHeight`, opake Titelleiste
- Smoke + erster Bericht

Die nachfolgende „Independent UI polish review“ (CodeRabbit-Pfad) wurde von Divine517 gestoppt. Cursor Auto hing bei „Taking longer than expected“.

### Bei Wiederaufnahme vorgefunden
| Bereich | Zustand |
|---|---|
| `ProfessionGroupLabels_deDE.lua` | vorhanden, 74 Map-Einträge inkl. Draughts→Tränke |
| `Nav.lua` / `Main-nav3-dyn.lua` / beide TOC | Polish eingebunden, Version 1.1.2 |
| Backup `_backup_ui_polish_lokalisierung_2026-11-24/` | vorhanden |
| Smoke `smoke_ui_polish_lokalisierung_1_1_2.py` | vorhanden |
| Forever-Install `E:\…\AddOns\TOXIQLOOT` | **Dateihash MATCH** zu Projekt (keine Sync nötig) |
| Unrelated Git-Änderungen / Untracked | **nicht angefasst** |

### Schäden durch Abbruch?
**Keine.** Keine unvollständigen Halb-Edits, keine doppelten Funktionen, keine Syntaxfehler in den TOC-geladenen Polish-Dateien. Offline-Smokes grün.

### Was nur geprüft wurde (nicht neu implementiert)
A–D der ursprünglichen vier Bereiche; TOC-Ladung; Install-Sync; Regression Chatlinks / Quellen-Scroll-Close / Rezeptdetails.

### Was bei Wiederaufnahme noch ergänzt wurde
- Unabhängige **Cursor-only**-Kontrolle (ohne CodeRabbit).
- Diesen Bericht um Wiederaufnahme-Abschnitt und Bestandsmatrix ergänzt.
- **Keine** erneute Feature-Implementierung (bereits korrekt).

---

## Bestandsmatrix

| Bereich | Bereits umgesetzt | Korrekt | Noch offen |
|---|---|---|---|
| Alle 13 Berufe lokalisieren | Ja (zentrale Map + Nav/UI) | Ja (82→0 EN sichtbar) | Nur Ingame-Abnahme |
| Grüne Kästchen entfernen | Ja (`icon`/`ring` Hide) | Ja | Ingame |
| Aufklapp-Symbole verbessern | Ja (Plus/Minus Texturen) | Ja | Ingame |
| Rahmenfehler beheben | Ja (Paint + titleBg) | Offline ja | Ingame (Sporadik) |
| Abstände / Darstellung | Ja (Einrückung Acq) | Offline ja | Ingame |

---

## 1. Ursachen

1. **Englische Gruppennamen**: `name=` in `Data/Crafting/*_effects_v1.lua` (Spyglass); Anzeige über `g.name`.
2. **Grüne Kästchen**: Acq-Zeilen setzten `WHITE8x8` + grüne Vertex-Farbe.
3. **Oberer Mats-Rand**: Backdrop `edgeSize=1` ohne Re-Paint nach `SetHeight`.

## 2. Geänderte / neue Dateien (Polish)

| Datei | Art |
|---|---|
| `Services/ProfessionGroupLabels_deDE.lua` | neu |
| `Services/Nav.lua` | Labels nur `crafting` |
| `UI/Main-nav3-dyn.lua` | Labels, Acq, Expand, Mats-Rahmen |
| `TOXIQLOOT.toc` / `TOXIQLOOT_Forever.toc` | Load + Version 1.1.2 |
| `tools/smoke_ui_polish_lokalisierung_1_1_2.py` | neu |
| dieser Bericht | vervollständigt |

Rohdaten `*_effects_v1.lua` unverändert (IDs/Gruppen-IDs bleiben).

## 3. Konkrete Korrekturen

### A) Deutsche Namen
`ns:ProfessionGroupLabel` – Map → idempotente Ziele → `CraftingGroupLabel` → Original.  
Nur Kategorie `crafting` in `GetEntryGroups` / `CollectEntryItems` / Gruppenliste.

### B) Acq + Expand
Kein Icon/Ring/Stern/Drop% auf Acq-Zeilen; Text eingerückt; Expand immer `UI-PlusButton-Up` / `UI-MinusButton-Up`.

### C) Materialfenster
Nach `SetHeight` → `T.Paint`; opake `titleBg` 44 px; Drag/Position/Scroll/OnHide erhalten.

## 4. Matrix – 13 Berufe (Offline-Smoke)

| Beruf | Gruppen | EN vorher | gemappt | EN nachher |
|---|---:|---:|---:|---:|
| Alchemie | 13 | 0* | 0 | 0 |
| Schmiedekunst | 34 | 29 | 29 | 0 |
| Kochkunst | 17 | 0 | 0 | 0 |
| Verzauberkunst | 21 | 0 | 0 | 0 |
| Ingenieurskunst | 17 | 14 | 14 | 0 |
| Erste Hilfe | 4 | 3 | 3 | 0 |
| Angeln | 1 | 0 | 0 | 0 |
| Kräuterkunde | 1 | 0 | 0 | 0 |
| Lederverarbeitung | 26 | 21 | 21 | 0 |
| Bergbau | 3 | 1 | 1 | 0 |
| Schurkengifte | 1 | 1 | 1 | 0 |
| Kürschnerei | 1 | 0 | 0 | 0 |
| Schneiderei | 18 | 13 | 13 | 0 |
| **Summe** | **157** | **82** | **82** | **0** |

\* Alchemie „Tränke (Draughts)“ → Anzeige „Tränke“ über Map; Rohdaten-`name` unverändert.

## 5. Beispiel-Umbenennungen

Bags→Taschen · Leather Helmets→Lederhelme · Mail Boots→Panzerstiefel · Weapon Stones→Waffensteine · Two-Handed Axes→Zweihandäxte · Parts→Teile · Bandages→Bandagen · Smelted Bars→Barren · Poisons→Gifte · Draughts→Tränke

## 6. Unabhängige Cursor-Kontrolle (kein CodeRabbit)

Manuelle Quellcodeprüfung + Offline-Smokes durch Cursor Auto nach Wiederaufnahme:

| Prüfung | Ergebnis |
|---|---|
| `smoke_ui_polish_lokalisierung_1_1_2.py` | **SMOKE PASS** (74 Map-Einträge, 0 EN nach Map) |
| `smoke_ingame_fixes_quellen_scroll_close.py` | **53/53 PASS** |
| `smoke_chatlink_paths_1_1_1.py` | **OK** |
| `smoke_rezeptdetails_quellen_1_1_2.py` | **PASS** |
| Lua-Compile (lupa) der 4 Polish-Dateien | OK |
| Acq: kein grünes WHITE8x8 | OK (`icon`/`ring` Hide) |
| Expand Plus/Minus | OK |
| Mats `SetHeight`→`T.Paint` + titleBg | OK |
| TOC lädt Labels, Version 1.1.2 | OK |
| Install vs Projekt (relevante Dateien) | **MATCH** |
| CodeRabbit | **nicht verwendet** |

## 7. Offene Ingame-Abnahme (Divine517)

- [ ] Alle 13 Berufe: Gruppenliste deutsch (Stichprobe LW, BS, Tailoring, Engineering, First Aid, Mining, Poisons, Alchemy „Tränke“)
- [ ] Quellen aufklappen: keine grünen Quadrate, Plus/Minus klar, Einrückung ok
- [ ] Materialfenster mehrfach öffnen/wechseln/ziehen: oberer Rand/Titelleiste stabil
- [ ] Shift-Chatlink, Favoriten, Scroll, Schließen mit Hauptfenster unverändert

**Offline ≠ Ingame.** Ingame-Status: UNKNOWN bis Divine517 bestätigt.

## 8. Erhaltene Kernfunktionen

Rezept-/Gruppen-IDs, Filter, Suche, Favoriten, Fraktionsblick, Chatlinks, Quellen-Aufklappen, Mats Drag/Position/Scroll/Close-with-main, Kaufpreise, Everloot-Rohdaten, Nav3 – unverändert. Kein Release.
