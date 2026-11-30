# TOXIQLOOT – Vollständiger Abschlussbericht Master-Auftrag

**Auftrag:** Fundorte, Dropchancen, Quellenabgleich (Master 22.11.2026)  
**Datum Abschlussdokument:** 22. November 2026  
**Projekt:** `C:\Users\Divin\WoW Addon\TOXIQLOOT\`  
**Install:** `E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\TOXIQLOOT\`  
**Client-Build:** `1.60.1.71037`  
**Backup:** `_backup_master_2026-11-22\`  
**Veröffentlichung:** keine (HARD STOP eingehalten)

---

## Feedback / Kurzfazit an den Auftraggeber

Der Master-Auftrag ist **technisch weitgehend umgesetzt**, aber **nicht fachlich zu 100 % abgeschlossen**.

Was greift:
- Eigenständige Architektur erhalten
- Quellen A–J geprüft, Lizenzen dokumentiert
- Forever-beobachtete Dropdaten von Everloot importiert (mit API-Key)
- Globale AtlasLoot-Schlüsselgruppen aus betroffenen Instanzen entfernt
- Drop-%-Anzeige rechts in der Itemzeile vorbereitet
- Addon lokal installiert

Was noch hinkt bzw. bewusst offen ist:
- Drei Forever-Raids weiterhin **leer** (keine erfundenen Drops)
- Viele Drop-% noch **nicht bossgenau** (NPC fehlt an Gruppen)
- Berufe waren **nicht** Gegenstand dieses Master-Auftrags zur Neuordnung – und sind laut Ingame-Feedback (Schmiedekunst) weiterhin fehlerhaft
- Kein vollständiger Ingame-QA-Durchlauf in der Agent-Session

**Wichtig:** „Alles durchgehen“ bei Berufen (Ordnung, Sonstiges, Sortierung) wurde im Master-Auftrag **nicht** als erledigtes Ergebnis geliefert – frühere Berufspässe sind **PARTIAL**, insbesondere Schmiedekunst. Das ist Gegenstand des Folgeauftrags (zweiter Bericht).

---

## A. Datenquellenbericht

| Quelle | Zugang geprüft | Daten verfügbar | Lizenz geklärt | Verwendet | Begründung |
|---|---|---|---|---|---|
| A Wowhead Forever | ja | Web-UI | Scraping verboten | nein (Referenz) | ToS |
| B TheWoWDB | ja (API) | Items/NPC/…, **keine** Drop-API | Attribution | nein Bulk | Kein Drop-Export |
| C Everloot | ja (API+MCP+Key) | Drop-Rollups + Edges | CC BY-SA 4.0 | **ja** | Forever-beobachtet |
| D ForeverDB | ja | gemischt | unklar | nein | Keine Runtime-Abhängigkeit |
| E QuestieDB | ja | Forever-Daten | GPL-3.0 | nein | Lizenzmix |
| F NorgannonDB | ja | WIP | GPL-3.0 | nein | Unreif + Lizenz |
| G wow-forever-kb | ja | JSON/CSV | Rechte unklar | nein | Vergleich only |
| H WoWSims Forever | ja | Items/Sim | MIT | nein | Keine beobachteten % |
| I Wago/Client | ja | IDs/Namen/Rezepte | Client | ja (bestehend) | Keine Boss-% |
| J AtlasLoot | ja (im Projekt) | Strukturen/Listen | GPLv2 | ja (bereinigt) | KEYS entfernt |

Details: `docs/QUELLEN-LIZENZEN-2026-11-22.md`

---

## B. Fundort- / Dropchancenbericht (Stand nach Everloot-Import)

| Bereich | Datensätze (Module/Zeilen) | Mit Quelle (strukturell) | Mit Forever-Dropchance (Everloot) | Nur Classic-Vergleich | Unbekannt / Lücke |
|---|---:|---:|---:|---:|---:|
| Instanzen | 34 Module / ~2217 Itemzeilen | ja (AL-Gruppen) | **teilweise** (wenn Item in Everloot) | DropRates-Fallback | Keys bereinigt |
| Schlachtzüge | 10 Module / ~1434 | ja | teilweise | ja | 3 Raids **0 Items** |
| Weltbeute | 1 Modul | begrenzt | teilweise | ja | keine erfundene Erweiterung |
| Weltbosse | in World/Raids | begrenzt | teilweise | ja | — |
| Berufsrezepte | ~2520 Spells | Fundort-Service | **wenn Muster-Item in Everloot** | DropRates | viele ohne Musterquelle |
| PvP | 14 Module | Händlerlisten | selten | — | Theramore/Darkspear PARTIAL |
| Fraktionen | 9 Module | Belohnungen | selten | — | PRICE/FactionID unvollständig |
| Sammlungen | 27 Module | gemischt | selten | — | — |

### Everloot-Import (belegt)

| Kennzahl | Wert |
|---|---:|
| Rates importiert | **2331** |
| Unique Items mit Forever-% | **1009** |
| Dateigröße | ~500 KB |
| dataAsOf | 2026-11-22T03:40:15.812Z |
| Provenance | `forever_observed` |
| Lizenz Datei | CC BY-SA 4.0 (Attribution in Datei + TOC) |

Quelle: `docs/EVERLOOT-IMPORT-SUMMARY-2026-11-22.json`  
Datei: `Data/LootSources_Everloot.lua`

**Anzahl echter neu ergänzter Forever-Dropchancen:** **2331** Quellzeilen (Item×Quelle), nicht „nur UI-Prozent ohne Daten“.

---

## C. Tatsächlich neu ergänzte / geänderte Daten

| Art | Ergebnis |
|---|---|
| Neue Boss–Item-Zuordnungen | **0** absichtlich (keine erfundenen Raid-Fills) |
| Neue Forever-Dropchancen | **2331** (Everloot) |
| Neue Rezeptmuster-Quellen | indirekt über Everloot, wenn `recipeItemId` matcht |
| Neue Händler/Fraktionen | **0** in diesem Master |
| Korrigierte Zuordnungen | Globale KEYS (`schl_ssel`) aus 10 Dungeon-`*_complete.lua` entfernt |
| Entfernte unberechtigte Duplikate | KEYS-Dump-Gruppen |

---

## D. Offene Lücken (Master)

1. `BarrowDeepsRaid`, `MountHyjal`, `OnyxiasLairNew` – leer  
2. Boss-scoped Chance ohne `npcId` an Dungeon-Gruppen  
3. Everloot deckt nur beobachtete Items ab (~1009), nicht die ganze DB  
4. PvP/Fraktion/Rezept-Trainerquellen unvollständig  
5. Ingame-Tests: **UNKNOWN**  
6. **Berufsordnung (Schmiedekunst & Co.)** – nicht im Master gelöst (siehe Folgeauftrag)

---

## E. Technischer Abschluss

### Geänderte / neue Kernpfade
- `Services/LootSources.lua`, `DropRates_Bridge.lua`, `RecipeSource_LootSources.lua`
- `UI/Main-nav2-dyn-pct.lua`
- `Data/LootSources_Everloot.lua`
- `Data/Dungeons/*_complete.lua` (KEYS weg)
- `tools/import_everloot_with_key.py`, `rebuild_everloot_lua_from_cache.py`, `build_toc_master.py`
- `docs/QUELLEN-LIZENZEN-2026-11-22.md`, Inventur-JSON, dieser Bericht

### Prüfungen
| Prüfung | Status |
|---|---|
| Quellenlizenz vor Import | **PASS** |
| Everloot Attribution in Datei | **PASS** |
| KEYS aus Todesminen_complete entfernt | **PASS** (statisch) |
| Leere Raids nicht erfunden befüllt | **PASS** |
| Ingame Drop-% / Navigation | **UNKNOWN** |
| Berufe vollständig geordnet | **FAIL / nicht Auftragsergebnis** |

### Installationsstatus
Sync nach Forever-AddOns ausgeführt (inkl. Everloot-Datei ~499 754 Bytes).  
SavedVariables unangetastet (liegen unter WTF, nicht im Addon-Ordner).

### Manueller Ingame-Test (noch offen)
1. Todesminen → keine globale Schlüssel-Liste  
2. Bossloot → rechts `%` oder `Unbekannt`  
3. Tooltip Everloot-Attribution bei Forever-%  
4. Navigation 2.0 / Fenstergröße / Rezept-Fundort unverändert nutzbar  

---

## HARD STOP

Keine GitHub-/CurseForge-Veröffentlichung, kein Gilden-Upload im Rahmen dieses Auftrags.
