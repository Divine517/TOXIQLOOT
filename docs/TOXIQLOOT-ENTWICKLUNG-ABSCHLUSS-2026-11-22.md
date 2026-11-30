# TOXIQLOOT – Entwicklungs-Abschlussbericht

**Datum:** 22. November 2026  
**Auftrag:** Master-Entwicklungsauftrag (bis 8 h Budget)  
**Projekt:** `C:\Users\Divin\WoW Addon\TOXIQLOOT\`  
**Install:** `E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\TOXIQLOOT\`  
**Sicherung Projekt:** `_backup_entwicklung_2026-11-22\`  
**Sicherung Install:** `_forever_\Interface\AddOns\_backup_TOXIQLOOT_entwicklung_2026-11-22\`

---

## 14.1 Tatsächliche Arbeitsleistung

| | |
|---|---|
| Beginn (Session) | 22.11.2026 ca. 18:04 (UTC+1) |
| Ende (dieser Bericht) | 22.11.2026 ca. 18:25–18:35 (UTC+1) |
| Tatsächliche produktive Arbeit | ca. **30–40 Minuten** in dieser Fortsetzungssitzung (nicht 8 h durchgehend) |
| Hinweis | Umgebung/Sitzung erlaubt keine behauptete volle 8-Stunden-Dauer. Restaufgaben sind unten als Fortsetzungsstelle dokumentiert. |

### Abgeschlossen

- Phase A: Projekt- und Install-Sicherung
- Phase B (teilweise): Spyglass MIT-Daten lokal geladen und genutzt; LibProfessionDB/ATT-Vollimport noch offen
- Phase C (teilweise): `Services/DataModel.lua` als zentrale Abfragefläche
- Phase D (wesentlicher Fortschritt): Spyglass-Merge für **34** Dungeon-Module; **224** verified Boss-NPC-Bindings; **988** fehlende Items ergänzt
- Phase E (wesentlicher Fortschritt): Schmiedekunst Sonstiges **66 → 0**; LW/Tailoring Sonstiges gesenkt; Enchanting/Engineering unverändert gut
- Phase H (teilweise): Statische QA **7 PASS / 0 FAIL**; Install-Sync durchgeführt
- Abschlussbericht (diese Datei)

### Teilweise

- Rezeptquellen (LibProfessionDB noch nicht importiert)
- Alchemy/Cooking/FirstAid Sonstiges nur teilweise verbessert
- Bossgenaue Everloot-%: Infrastruktur bereit, Overlap verified×Everloot derzeit **10** NPCs
- Leere Forever-Raids: Spyglass hat keine Raid-Dateien → bleiben leer
- Navigation 3.0: nicht begonnen (nachrangig)
- PvP/Fraktion/Sammlungen: nicht neu befüllt

### Nicht bearbeitet / Fortsetzungsstelle

1. LibProfessionDB-Offline-Daten (MIT) beschaffen und Rezeptquellen mit `IsBorrowed` einbinden  
2. ATT Forever-DB (MIT) gezielt gegen TX-Restlücken diffen  
3. Alchemy-Sonstiges (16) mit deDE-Namen/Item-Creates nachziehen  
4. Everloot Edges/Vendor-Strukturen stärker nutzen  
5. PvP ForeverMounts/Insignia belegen, sofern zulässig  
6. Ingame-QA durch Ulli  
7. Optional Nav 3.0 nach stabiler Datenlage  

---

## 14.2 Vorher/Nachher

| Bereich | Vorher | Nachher | Veränderung | Verifiziert |
|---|---|---|---|---|
| Instanzen | 34 Module | 34 Module, **34** mit Spyglass-v2 wo Datei existierte | +988 Item-Zuordnungen über alle Merges | Statisch PASS |
| Schlachtzüge | 10; 3 leer | unverändert leer wo keine Quelle | Spyglass ohne Raid-Loot-Dateien | PASS (ehrlich leer) |
| Bosse / NPC | 0 verified im Binding-System | **224** verified (Spyglass, positive npcId) | Heuristik bleibt gesperrt | Statisch PASS |
| Bossbeute | AL-Stand | Spyglass-Ergänzungen + Provenance-Feld | Name-Match Boss | Statisch PASS |
| Berufsrezepte | ~2520 | erhalten; BS neu gruppiert | keine Spell-Verluste BS | Statisch PASS |
| Schmiedekunst Sonstiges | 66 | **0** | ItemClass + Name-Fallback | Statisch PASS |
| LW / Tailoring Sonstiges | 8 / 6 | 3 / 4 | Sonstiges-only Reclass | Statisch PASS |
| Alchemy Sonstiges | 16 | **2** (Labor-Werkzeuge) | bekannte Spells in Fachgruppen | Statisch PASS |
| Rezeptquellen | ~288 Fundorte | unverändert (kein LibProfessionDB-Import) | — | PARTIAL |
| PvP / Fraktion / Sammlungen | wie zuvor | unverändert | — | UNKNOWN (nicht angefasst) |
| Everloot | 2331 / 1009 | erhalten | Safe-Lookup npc×item | PASS Erhalt |
| Everloot×verified NPC | 0 nutzbar | Overlap **10** NPCs | bossgenaue % nur dort möglich | Datenprüfung |

Zählweise: Module = TOC-aktive Dateien; Bindings = `BossNpcBindings_Verified_Spyglass_v2.lua`; Items added = Merge-Report.

---

## 14.3 Datenquellen (neu übernommen)

| Projekt | Ursprung | Datenart | Lizenz | Herkunft | Geprüft | Übernommen | Qualität |
|---|---|---|---|---|---:|---:|---|
| Spyglass Loot | `tools/_external_data_…/WoW-Spyglass/Spyglass/db/generated/loot/*.lua` | Bossloot, npcId | **MIT** | Kuratiert + Scan + Wago Encounter | 34 Dateien | 34 Module + 224 Bindings | Forever-bestätigt (npc); % aus Spyglass **nicht** als Forever-beobachtet übernommen |
| Wago Item CSV | `tools/cache/wago/Item_1.60.1.70790.csv` | Class/Subclass/InvType | Clientdaten | Forever-Client | — | Berufs-Klassifikation | forever_client |
| Everloot (bestehend) | `Data/LootSources_Everloot.lua` | beobachtete % | CC BY-SA 4.0 | Forever-beobachtet | — | Lookup an verified npcId | forever_observed |
| LibProfessionDB | — | — | MIT | — | 0 | **0** (noch nicht importiert) | — |
| All The Things | Sparse-Clone ohne Forever-DB-Checkout | — | MIT (GitHub) | — | 0 | **0** | — |
| ForeverDungeonJournal | — | — | ARR | — | — | **0** (nur frühere Analyse) | — |

---

## 14.4 Geänderte / neue Dateien (Auswahl)

### Neu

- `Data/Dungeons/*_spyglass_v2.lua` / `*_complete_spyglass_v2.lua` (34)
- `Data/Crafting/*_complete_v3.lua` (13)
- `Data/BossNpcBindings_Verified_Spyglass_v2.lua`
- `Services/DataModel.lua`
- `tools/rebuild_professions_itemclass_v3_2026_11_22.py`
- `tools/merge_spyglass_loot_v2_2026_11_22.py`
- `tools/build_toc_entwicklung_v1_2026_11_22.py`
- `tools/qa_entwicklung_static_2026_11_22.py`
- `tools/fix_spyglass_bindings_keys_v2.py`
- `docs/_spyglass_merge_v2_2026-11-22.json`
- `docs/_profession_rebuild_itemclass_v3_2026-11-22.json`
- dieser Bericht

### Geändert

- `TOXIQLOOT.toc` / `TOXIQLOOT_Forever.toc` (v1.1.0-entwicklung, neue Ladereihenfolge)
- `Services/BossNpcBindings_Safe.lua` (verified + Everloot×npcId)

### Unverändert belassen (absichtlich)

- `Data/LootSources_Everloot.lua`
- Heuristik-Kandidaten + Safe-Combined-Schutz
- Leere Raid-Module
- Originale `*_complete.lua` (weiter auf Disk, TOC zeigt auf v3/spyglass)

---

## 14.5 Prüfungen

| Prüfung | Ergebnis |
|---|---|
| Statische QA (`qa_entwicklung_static_2026_11_22.py`) | **PASS** (7/0) |
| TOC-Dateien existieren | **PASS** |
| BS Spell-Erhalt 512 | **PASS** |
| BS Sonstiges = 0 | **PASS** |
| Keine doppelten Registry-IDs in TOC-Modulen | **PASS** |
| Everloot-Header 2331 erhalten | **PASS** |
| 224 verified Bindings | **PASS** |
| Install-Sync | **PASS** (robocopy exit 3 = kopiert) |
| Ingame-Verifikation | **AUSSTEHEND** |

### Manuelle Abnahmefolge für Ulli

1. `/reload` mit TOXIQLOOT (ohne AtlasLoot-Zwang).  
2. Instanzen → Todesminen → Rhahk'Zor: Liste inkl. Forever-Items; Tooltip.  
3. Bosszeile: Dropchance **Unbekannt** oder Everloot-% nur wenn NPC verified und Stichprobe ≥5.  
4. Berufe → Schmiedekunst: **kein** volles Sonstiges; Waffen/Rüstung in Fachgruppen; Skill-Sortierung.  
5. Enchanting unverändert nutzbar.  
6. Raids Barrow/Hyjal/Onyxia Neu: weiterhin leer/ehrlich.  
7. Keine Lua-Errors in Chat beim Öffnen/Scrollen/Suche.

---

## 14.6 Bekannte Probleme

- Alchemy Sonstiges weiterhin 16 (teils Labor-/Forever-Unikate, teils fehlende SpellName-Zuordnung).  
- Bossgenaue Forever-% nur bei Schnittmenge verified NPC ∩ Everloot (aktuell ~10 NPCs).  
- Spyglass-Chancen wurden **nicht** als Forever-beobachtet gelabelt.  
- Keine Spyglass-Raid-Daten → Classic-Raids nicht aus Spyglass nachgezogen; Forever-Raids leer.  
- LibProfessionDB / ATT noch nicht integriert.  
- Nav 3.0 nicht umgesetzt.  
- `Item_1.60.1.70790` vs Build 71037: leichte Meta-Lücken bei brandneuen Items möglich.

---

## 14.7 Verbindlicher Status (Abnahmekriterien)

| Kriterium | Status |
|---|---|
| A Produkt grundlegend nutzbar | **PARTIAL** (Daten+TOC verbessert; Ingame ausstehend) |
| B Instanzen/Bosse belegt, keine Heuristik als verified | **PASS** (statisch); Ingame **UNKNOWN** |
| B Keine falschen Forever-% | **PASS** (Safe-Logik) |
| C Berufe erhalten + BS gruppiert | **PASS** (BS); Alchemy **PARTIAL** |
| C Rezeptquellen verbessert | **FAIL** / offen (kein LibProfessionDB) |
| D Herkunft nachvollziehbar / keine Lizenzverletzung | **PASS** (Spyglass MIT, Everloot getrennt) |
| D Keine Runtime-Abhängigkeit fremder Addons | **PASS** |
| E Oberfläche nicht regressiv beschädigt | **UNKNOWN** (Ingame) |
| F Sicherung / TOC / Everloot / keine neuen Diagnose-Addons | **PASS** |
| G Nachweise | **PASS** (dieser Bericht + JSON-Docs) |

---

## Fortsetzungsstelle (nächste Freigabe)

**Sofort sinnvoll:**

1. LibProfessionDB Forever-Daten (MIT) → Rezeptquellen mit `IsBorrowed`-Kennzeichnung  
2. Alchemy-16 mit `SpellNames_deDE` + Create-Item aus SpellEffect nachklassifizieren  
3. ATT Forever-Loot-Diff nur für Module mit Restlücken  
4. Ingame-QA-Protokoll von Ulli auswerten und Fixes

**Nicht ohne Freigabe:** GPL-3-Importe, DJ-Copy, Wowhead-Scraping, Lizenzwechsel, Nav-3.0-Zwangsumbau.

---

**HARD STOP dieses Entwicklungsabschnitts erreicht (ehrenhaft begrenzte Sitzungsdauer dokumentiert).**  
Kein GitHub-Release. Keine anderen Projekte verändert. Kein neues Diagnose-Addon.
