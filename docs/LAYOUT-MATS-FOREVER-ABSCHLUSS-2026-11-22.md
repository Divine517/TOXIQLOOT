# TOXIQLOOT – Abschlussbericht: Dynamisches Layout, Inline-Mats, Forever-Berufe, Clientabfragen

Datum: 2026-11-22  
Client-Referenz: **1.60.1.71037**  
Projekt: `C:\Users\Divin\WoW Addon\TOXIQLOOT\`  
Install: `E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\TOXIQLOOT\`  
**HARD STOP** nach diesem Bericht.

---

## A – Layout (Phase 1)

### Ursache
Feste `ROWS=11` / `GROUPS=12` / Mid=16, kein `OnSizeChanged`-Relayout. Outer-Frame wuchs, sichtbare Zeilen nicht → Leerraum oder Overflow.

### Umsetzung
Neue UI-Datei (bestehende `Main-nav2.lua` unverändert belassen):

- `UI/Main-nav2-dyn.lua`
- `ROWS_MAX`/`GROUPS_MAX`/`MID_MAX` = 40
- `UI:RelayoutLists()` berechnet sichtbare Zeilen aus Pane-Höhe
- `OnSizeChanged` (debounced 50 ms) + Relayout nach Resize-Grip
- `SetClipsChildren` auf Mid/Content
- TOC lädt `Main-nav2-dyn.lua`

### Layout-Prüfungen
| Test | Ergebnis |
|---|---|
| Statisch: Relayout/OnSizeChanged/Clips im Code | **PASS** (`smoke_layout_mats_2026_11_22.py`) |
| Ingame kleine/mittlere/große Fenster | **UNKNOWN** |
| Scroll nach Resize | **UNKNOWN** |

---

## B – Materialdarstellung (Phase 2)

### Umsetzung
- `UI:PaintRowMats` / `ClearRowMats` in `Main-nav2-dyn.lua`
- Dauerhafte Mat-Icons rechts in Rezeptzeilen (Platz-abhängig)
- Mengen als Overlay; `+N` bei Überlauf
- Item-Tooltips auf Mat-Icons
- Keine Fake-Icons bei fehlender ProfessionDB-Zeile; leere Mat-Liste = keine Icons
- Detailfenster (`ShowProfessionMats`) bleibt optional (Quellen/Rezeptgegenstand)

### Prüfungen
| Test | Ergebnis |
|---|---|
| Code: PaintRowMats vorhanden | **PASS** |
| Ingame Darstellung/schmale Fenster | **UNKNOWN** |

---

## C – Forever-Rezepte (Phase 3)

### Audit (Wago 1.60.1.71037, recipe-like = Reagenzien ∪ Create-Item ∪ bereits im Modul)

Siehe `docs/FOREVER-PROFESSION-AUDIT-2026-11-22.md`.

Auszug **vor** Enchant-Merge:

| Beruf | Recipe-like | Im Modul | Fehlend |
|---|---:|---:|---:|
| Verzauberkunst | 262 | 212 | 50 |
| Alchemie | 202 | 112 | 90 |
| Lederverarbeitung | 592 | 501 | 91 |
| Schmiedekunst | 506 | 428 | 78 |
| … | … | … | … |

### Enchanting integriert
- `Data/Crafting/Enchanting_complete.lua`
- Forever-Skillband-Gruppen aufgelöst → Slot-Gruppen (Waffe/Umhang/…)
- **+50** recipe-like Spells ergänzt → **262** unique Spells
- Alle 262 in ProfessionDB classic∪forever auflösbar
- ProfessionDB_Forever neu: **882** Overlay-Spells (union **2129**)

### Andere Berufe
Fehlende recipe-like Einträge **identifiziert**, aber **noch nicht** alle in Module gemerged (nur Verzauberkunst priorisiert nach Ingame-Feedback). Keine 100 %-Vollständigkeit behauptet.

### Abgewiesen
0 Enchant-Kandidaten ohne Namen in diesem Lauf. SLA-Rohdifferenz ohne Filter bleibt größer als recipe-like.

---

## D – Clientabfragen (Phase 4)

### Bereits vorhanden (`Services/Items.lua`)
- `C_Item.RequestLoadItemDataByID` / `GetItemInfo`
- `C_Item.GetItemNameByID` / `GetItemIconByID` / `GetItemQualityByID`
- Events: `GET_ITEM_INFO_RECEIVED`, optional `ITEM_DATA_LOAD_RESULT`
- UI: `_listGen` + debounced `OnItemInfo` → `PaintItems`

### Neu
- `Services/Items_RequestGuard.lua` – Deduplizierung wiederholter `RequestItem`/`RequestSpell`

### Vorteile / Nachteile
| | |
|---|---|
| Vorteil | Weniger redundante Client-Requests beim Scrollen |
| Vorteil | Namen/Icons/Qualität bleiben clientaktuell |
| Nachteil | Erster Paint kann kurz Platzhalter zeigen (async) |
| Nicht ersetzt | Boss-Loot, Drop%, Vendor, Ruf – bleiben lokale DB |

Ingame API-Vollständigkeit Forever: **UNKNOWN** (nur anhand vorhandener Code-Pfade).

---

## E – Qualität

| Prüfung | Ergebnis |
|---|---|
| `smoke_layout_mats_2026_11_22.py` | **PASS** |
| `smoke_profession_switch_v2.py` | **PASS** |
| Enchant PDB 262/262 | **PASS** |
| Crafting spells union resolve | **PASS** (2129/2129) |
| Ingame Layout/Mats/Berufswechsel | **UNKNOWN** |
| Andere Berufe Forever-Vollmerge | **PARTIAL** (Audit ja, Merge nur Enchant) |

### Geänderte/neue Kernartefakte
- `UI/Main-nav2-dyn.lua`
- `Data/Crafting/Enchanting_complete.lua`
- `Data/ProfessionDB_Forever.lua` (Rebuild 71037)
- `Services/Items_RequestGuard.lua`
- `tools/build_toc.py`, Audit-/Smoke-Skripte
- Docs: dieser Bericht, `FOREVER-PROFESSION-AUDIT-2026-11-22.md`

### Installation
TOC zeigt auf dyn-UI + Enchanting_complete; Sync auf Forever-AddOns-Pfad Teil der Abschlussarbeiten.
