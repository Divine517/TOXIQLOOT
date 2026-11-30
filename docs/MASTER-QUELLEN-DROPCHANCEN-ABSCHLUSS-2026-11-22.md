# TOXIQLOOT – Master-Abschlussbericht Fundorte & Dropchancen

**Datum:** 2026-11-22  
**Build-Ziel:** Forever `1.60.1.71037`  
**HARD STOP:** keine Veröffentlichung

---

## Kurzfazit

| Thema | Status |
|---|---|
| Quellen A–J geprüft + Lizenzdokument | **PASS** → `docs/QUELLEN-LIZENZEN-2026-11-22.md` |
| Einheitliches Quellenmodell (Services) | **PASS** (Schema + Lookup) |
| Globale Schlüssel-Gruppen entfernt | **PASS** (10 Dungeon-`*_complete.lua`) |
| Drop-% rechts in Itemzeile (UI) | **PASS** (Code) / **UNKNOWN** (Ingame) |
| Everloot Forever-Dropchancen importiert | **PARTIAL** – API 429; Datei Platzhalter (`byItem` leer) |
| Leere Forever-Raids befüllt | **FAIL/offen** – keine belegbaren Listen gefunden; ehrlich leer |
| Ingame-Clienttest | **UNKNOWN** |

**Echte neu ergänzte Forever-Dropchancen: 0** (Import blockiert).  
Darstellung und Pipeline sind vorbereitet; Classic-`DropRates` bleiben Fallback (`classic_reference`).

---

## A. Datenquellen

Siehe Tabelle in `docs/QUELLEN-LIZENZEN-2026-11-22.md`.

| Quelle | Verwendet |
|---|---|
| A Wowhead Forever | nein (nur Referenz) |
| B TheWoWDB | nein Bulk (keine Drop-API) |
| C Everloot | **ja, Pipeline** – Dateninhalt ausstehend (Rate-Limit 30/h ohne Key) |
| D–G ForeverDB / QuestieDB / Norgannon / KB | nein |
| H WoWSims | nein (optional ID-Check) |
| I Client/Wago | bestehend |
| J AtlasLoot | bestehend + KEYS bereinigt |

---

## B. Inventur (aktive TOC-Module)

Quelle: `docs/INVENTUR-MASTER-2026-11-22.json`

| Bereich | Module | Item-Zeilen | Unique Items | Leere Gruppen |
|---|---:|---:|---:|---:|
| Instanzen | 34 | 2217 | 1764 | 1 |
| Schlachtzüge | 10 | 1434 | 981 | 22 |
| Crafting* | 13 | (spell-basiert) | — | 0 |
| PvP | 14 | 1188 | 1153 | 0 |
| Fraktionen | 9 | 162 | 156 | 0 |
| Sammlungen | 27 | 1235 | 1166 | 0 |
| Welt | 1 | 125 | 62 | 0 |
| Everloot Forever-% | — | **0** | **0** | — |

\*Crafting zählt in diesem Scan kaum `itemId`-Zeilen; ~2520 Berufszauber in `*_complete.lua` unverändert.

**Leere Raids (0 Items):** BarrowDeepsRaid, MountHyjal, OnyxiasLairNew – bewusst nicht erfunden.

---

## C. Tatsächlich geändert / neu

### Neu
- `docs/QUELLEN-LIZENZEN-2026-11-22.md`
- `Services/LootSources.lua`, `DropRates_Bridge.lua`, `RecipeSource_LootSources.lua`
- `UI/Main-nav2-dyn-pct.lua` (rechtsbündige `%` / `Unbekannt`)
- `Data/LootSources_Everloot.lua` (**Platzhalter**, Attribution vorbereitet)
- `tools/import_everloot_*.py`, `strip_dungeon_global_keys_v2.py`, `build_toc_master.py`, `inventory_master_*.py`
- 10× `Data/Dungeons/*_complete.lua` ohne globale `schl_ssel`-KEYS

### Nicht geschehen
- Kein Wowhead-Scrape
- Keine erfundenen Bossdrops für leere Raids
- Kein Everloot-Bulk trotz erfolgreicher Probe früher (~2324 Rates bekannt, nicht persistiert vor 429)

---

## D. Offene Lücken

1. **Everloot-Import:** ohne Key max. 30 Req/h – nach Limit oder mit kostenlosem Key `import_everloot_rates_only.py` erneut.
2. Boss-scoped `%` braucht NPC-IDs an Gruppen (noch nicht in Dungeon-Modulen).
3. Leere Forever-Raids.
4. PvP/Fraktion/Rezept-Trainerquellen nicht vollständig neu belegt.
5. Kein Ingame-Test in dieser Session.

---

## E. Technik

- Backup: `_backup_master_2026-11-22\`
- TOC: `TOXIQLOOT.toc` / `_Forever.toc` via `build_toc_master.py` (Main-nav2-dyn-pct, LootSources, Deadmines_complete, …)
- Everloot-Datenfile: CC BY-SA 4.0 getrennt; Code GPL-2.0-only

### Manueller Ingame-Check
1. Todesminen → Gruppe „Schlüssel“ darf **nicht** mehr die globale KEYS-Liste sein.
2. Beliebiger Boss-Loot: rechts `%` oder `Unbekannt`.
3. Rezept-Fundort-Zeile weiterhin nur bei Berufen.
4. Nach Everloot-Import: Tooltip mit Attribution + Beobachtungszahl.

---

## Nächster sinnvoller Schritt

Everloot-API-Key (Connect, Battle.net) setzen oder ~1 h warten, dann:

```text
python tools/import_everloot_rates_only.py
python tools/build_toc_master.py
```

Danach Addon syncen und Ingame prüfen.
