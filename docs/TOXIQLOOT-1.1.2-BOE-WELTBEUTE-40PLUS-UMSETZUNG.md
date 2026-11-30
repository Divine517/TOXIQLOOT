# TOXIQLOOT 1.1.2 – BoE-Weltbeute 40+ Umsetzung

**Datum:** 2026-11-27  
**Freigabe:** Auftraggeber („Dann kannst du ja los bauen“)  
**Ingame-Abnahme:** offen  

## Umgesetzt

| Punkt | Inhalt |
|---|---|
| Navigation | Welt → **BoE-Weltbeute** → 5 AtlasLoot-Gruppen |
| Filter | Episch + Selten, RequiredLevel ≥ 40 → **140** Items (43 / 97) |
| Gruppen | Einhand 29 · Zweihand 23 · Distanz & Schilde 18 · Schmuck/Finger/Hals 18 · Ausrüstung 52 |
| Sortierung | je Gruppe nach RequiredLevel (dann itemId) |
| Weltbosse | 62 Unique unverändert, 0 Überlappung |
| Status | AtlasLoot-WorldEpics / Sparse-BoE → `confirmed`; übrige Selten → `incomplete` (sichtbar, Bindung offline ungeklärt) |

## Dateien

| Datei | Rolle |
|---|---|
| `Data/World/BoEWeltbeute_40plus_v1.lua` | **neu**, aktiv |
| `Data/World/BoEWeltbeute.lua` | unverändert auf Disk, TOC auskommentiert |
| `TOXIQLOOT.toc` / `TOXIQLOOT_Forever.toc` | laden v1 |
| `tools/build_boe_weltbeute_40plus_v1_2026_11_27.py` | Generator |
| `tools/smoke_boe_weltbeute_40plus_v1_2026_11_27.py` | Offline-Smoke **31 PASS / 0 FAIL** |

Nav3 `world`-Tree unverändert genutzt. Kein Commit / Push / Release.
