# TOXIQLOOT 1.1.2 – Quellen-UX kompakt (Variante A + Tooltip B)

Stand: 2026-11-24 · lokal **1.1.2** · kein Commit/Push/Release · **kein CodeRabbit**

## Umsetzung

Empfohlene UX-Variante A mit Tooltip-Ergänzungen aus B – für **alle** Gegenstandskategorien und **alle 13 Berufe**.

### Darstellungsregeln
- Kompakte Zeilen `ACQ_ROW_H = 20` mit gemischter Viewport-Packung
- Format: `Typ · Name · Zone|Ort unbekannt · Drop%` (Drop% nur bei Stichprobe ≥ 5)
- Keine großen goldenen Mehrfach-Header / leeren „Hergestellt/Rezeptgegenstand“-Blöcke
- Hover: `tipLines` (NPC-ID, Zone-Status, Stichprobe, Katalog, Classic-Ref, Status)
- `+N weitere …` mit Restliste im Tooltip

### Rezept vs. Gegenstand
- Rezept-Expand → `GetRecipeAcquisitionView` (Händler/Lehrer/Drop/Quest)
- Zusätzliche Beute des **hergestellten** Items nur wenn Everloot/Kaufpreis belegt (`skipRegistry`, `skipEmpty`)
- Item-Expand → `GetItemAcquisitionView` (Drops, Kauf, Katalog kompakt, Classic als eine Tip-Zeile)

### Datenwahrheit
- Zone nur aus `RecipeSourceNpcs.m` + `C_Map`
- Sonst ausdrücklich **Ort unbekannt** (z. B. Pexmit `#266901` ohne `m`)
- Keine Koordinaten, keine erfundenen NPCs/%, kein Spyglass-Encounter→NPC

## Geänderte Dateien
- `Services/ItemAcquisition.lua` – Rewrite kompakt + `GetRecipeAcquisitionView`
- `Services/RecipeSource_Details.lua` – Fundort-Label „Ort unbekannt“
- `UI/Main-nav3-dyn.lua` – Acq-Höhe, Packung, Tooltips, Expand-Inhalt
- `tools/smoke_quellen_ux_kompakt_1_1_2.py` – neu
- dieser Bericht – neu

## Offline-Prüfung (Cursor only)
Siehe Testlauf im Auftrag: kompakt-Smoke + Regression Quellen/Scroll/Close + Chatlink.

## Offene Ingame-Abnahme (Divine517)
- [ ] Erste Hilfe / Heiltrank: eine kurze Händlerzeile, Ort unbekannt wenn kein `m`, Details im Tooltip
- [ ] Leder/Schmiede: viele Drops vergleichbar in kurzen Zeilen
- [ ] Dungeon-Item-Expand: kompakt, keine grünen Kästen
- [ ] Materialfenster + Chatlink + Scroll/Close unverändert
