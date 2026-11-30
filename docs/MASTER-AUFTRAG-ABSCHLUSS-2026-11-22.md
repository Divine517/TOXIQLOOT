# TOXIQLOOT – Abschlussbericht Master-Auftrag

Datum: 2026-11-22  
Projekt: `C:\Users\Divin\WoW Addon\TOXIQLOOT\`  
Install: `E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\TOXIQLOOT\` (sync ausgeführt)  
**HARD STOP** nach diesem Bericht.

---

## A. Fehlerbehebung (Phase 1)

### Nachgewiesene Ursachen
1. **Listen-State-Leak:** Beim Wechsel Mid-Eintrag/Gruppe wurden `state.rows` und wiederverwendete Item-Widgets nicht hart zurückgesetzt; asynchrones `OnItemInfo` konnte danach noch gegen eine alte Generation malen.
2. **Gemischte Bindung:** Itemzeilen setzten `itemId` und `spellId` gleichzeitig → Tooltip/Klick bevorzugten ggf. veraltete `spellId` (Enchant in Angeln).
3. **Mats-Popup:** `CENTER` am Hauptfenster verdeckte die Gegenstandsliste.

### Behoben
| Thema | Status |
|---|---|
| `ResetItemListState` / `ClearItemWidgets` / `_listGen` | umgesetzt in `UI/Main-nav2.lua` |
| Exclusive spell/item bind in `PaintItems` | umgesetzt |
| `OnItemInfo` Generation-Guard | umgesetzt |
| Mats-Popup rechts an Content (`TOPLEFT`→`TOPRIGHT`) | umgesetzt |
| Berufswechsel Smoke (statisch) | **PASS** (`tools/smoke_profession_switch_v2.py`) |

### Ingame
Berufswechsel / Rezeptfenster / Popup-Position: **UNBESTÄTIGT** (kein Client-Lauf in dieser Session). Bitte manuell: Verzauberkunst → Angeln → Erste Hilfe → Lederverarbeitung → Alchemie.

---

## B. Datenquellen (Phase 2)

| Quelle | Verfügbar? | Nutzbar für |
|---|---|---|
| **A Forever-Client** `E:\…\_forever_\` | ja (Flavor `wowf`) | Addon-Laufzeit; DB2 liegen unter `E:\…\Data\wowf` (Casc), nicht als lose CSV |
| **B Wago.tools** Build `1.60.1.70790` | **ja** | SkillLineAbility, SpellReagents, SpellEffect, ItemEffect, ItemXItemEffect, SpellName – CSV-Download |
| **C forever-db / ForeverDB** (`_research\forever-db`) | ja (lokal) | Merge-Report, deDE-Namen, sla/ieff Hinweise; GPL-3.0 – als Referenz/Enrichment |
| **C MetaBot Methodik** | dokumentiert | bestätigt Client-Tabellen (u. a. 2529 Rezepte); Drops/Händler serverseitig |
| **C forever-ref / wow-forever-talents** | öffentlich | Pipeline-Vorbild Wago→CSV |
| **C cMaNGOS classic-db** | bekannt | Classic ≠ Forever; nur Classic-Drops/Vendor |
| **D Wowhead Forever** | ToS | **kein Scraping**; nur manuelle Verifikation |
| **E AtlasLoot Forever** | installiert | Referenz + PvP-CreatePVPPage-Listen (GPLv2) |

Ungeeignet / nicht zugänglich: Wowhead-Bulk, serverseitige Drop-Tabellen ohne Community-Aufzeichnung, erfundene IDs.

---

## C. Datenbank (Phase 3)

### Profession
| | Vorher | Nachher |
|---|---|---|
| Classic ProfessionDB (AL) | ~2050 Spells | unverändert belassen |
| Forever-Overlay | 0 | **832** Spells in `Data/ProfessionDB_Forever.lua` (Wago 1.60.1.70790) |
| Crafting-spellIds auflösbar | Lücken bei Forever-IDs (z. B. 1248500, 1259349) | **2079/2079** über classic∪forever |

Runtime-Merge in `Services/Profession.lua` (`GetProfessionSpell`, Recipe-Item).

### PvP
| Modul | Vorher | Nachher |
|---|---|---|
| ForeverArmor | 18 Items | **`ForeverArmor_complete.lua`**: 514 Zeilen / Unique siehe Validator (AL CreatePVPPage) |
| ForeverWeapons | 1 Item | **`ForeverWeapons_complete.lua`**: 36 Items |
| ForeverMounts / Insignia | leer / Link auf Classic-Listen in AL | weiterhin **leer/incomplete** in TOXIQLOOT (AL verweist auf andere Tables) |
| Theramore / Darkspear | 19 / 7 manuelle high-IDs | unverändert (Keyword-Enrich fand nur Classic-False-Positives → verworfen) |

### Fraktionen / Dropchancen
- Bestehende AL-DropRates + Fraktionsmodule unverändert.
- ForeverDB `vend`/`vp`/`drop` **nicht** verdrahtet (nächster Schritt, nicht blockierend für Phase-1).
- Keine erfundenen Drop%.

### Angeln DE
Gruppen: `Angelruten`, `Fische`.

---

## D. Qualitätssicherung

| Test | Ergebnis |
|---|---|
| `smoke_profession_switch_v2.py` | **PASS** |
| `validate_forever_merge_2026_11_22.py` | siehe Lauf |
| TOC enthält ProfessionDB_Forever + Armor/Weapons complete | ja |
| Install-Sync robocopy | ausgeführt (Exit 1 = Copy OK) |
| Ingame UI | **UNBESTÄTIGT** |

---

## E. Verbleibende Lücken

1. **Ingame-Bestätigung** Phase-1 (State/Popup) fehlt.
2. **ForeverMounts / ForeverInsignia** – AL verlinkt auf andere Datasets; nicht übernommen.
3. **Theramore / Darkspear Insel-PvP** – vollständige Händlerlisten inkl. Preis/Ruf fehlen (Client oft ohne Vendor-Stock).
4. **Fraktions-PRICE / FactionID** aus AL-Metadaten nicht vollständig verdrahtet.
5. **Quellenbezogene Drop%** aus ForeverDB/DropTables noch nicht integriert.
6. **Qty-Semantik** SpellEffect `EffectBasePointsF` – clientseitig prüfen (kein Erfinden, aber Mapping-Risiko).
7. **build_toc** lädt `*_complete.lua` statt alter ForeverArmor/Weapons; alte Dateien bleiben als Archiv im Ordner.

---

## Geänderte / neue Kernartefakte

- `UI/Main-nav2.lua` – State-Reset, exclusive bind, Mats rechts  
- `Services/Profession.lua` – Forever-Merge  
- `Data/ProfessionDB_Forever.lua` – Wago-Overlay  
- `Data/PvP/ForeverArmor_complete.lua`, `ForeverWeapons_complete.lua`  
- `Data/Crafting/Fishing.lua` – DE-Gruppen  
- `tools/build_professiondb_forever.py`, `build_toc.py`, Smoke/Validate-Skripte  
- Docs: dieser Bericht, `PVP-FOREVER-ENRICH-2026-11-22.md`

**AtlasLoot bleibt Referenz, nicht alleinige Wahrheit.** Forever-Professionen kommen primär aus Wago-Client-DB2.

---

## Follow-up nach Datamining-Research

Research best�tigt lokalen Client **1.60.1.71037**. Profession-Overlay wurde von 70790 auf **71037** neu gebaut (uild_professiondb_forever_71037.py). Coverage unver�ndert: 832 Forever-Spells, 2079/2079 aufl�sbar. Kurzfassung: docs/DATAMINING-RESEARCH-2026-11-22.md.
