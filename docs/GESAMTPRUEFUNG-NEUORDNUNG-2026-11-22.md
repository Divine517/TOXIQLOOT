# TOXIQLOOT – Gesamtprüfung, Neuordnung und Vervollständigung

**Datum:** 2026-11-22  
**Client/Build:** Forever **1.60.1.71037** (Wago DB2)  
**Projekt:** `C:\Users\Divin\WoW Addon\TOXIQLOOT\`  
**Install:** `E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\TOXIQLOOT\`

## Kurzfazit

| Bereich | Status |
|---|---|
| Verzauberkunst Kategorien | **PASS** (Sonstiges = 0) |
| Alle Berufe Merge + DE-Gruppen | **PASS** (automatisiert) |
| Berufs-Sortierung minSkill | **PASS** (Runtime `ProfessionSort.lua`) |
| Weltbeute | **PARTIAL** (nur Weltbosse; keine erfundene Weltloot-Erweiterung) |
| PvP | **PARTIAL** (Armor/Weapons/Theramore/Darkspear erweitert; Mounts/Insignia leer) |
| Fraktionen | **PARTIAL** (Belohnungslisten vorhanden; kein PRICE/FactionID-Schema) |
| Instanzen | **PARTIAL** (34 Module aus AL; keine neuen Boss-Zuordnungen ohne Quelle) |
| Sammlungen | **PARTIAL** (27 Module; keine erfundenen Forever-IDs) |
| Schlachtzüge | **PARTIAL** (10 Module inkl. Forever-Raids; Bosszuordnung unverändert AL-basiert) |
| Ingame-UI | **UNKNOWN** |

Keine pauschale 100-%-Vollständigkeit. AtlasLoot bleibt Referenz, nicht alleinige Wahrheit.

---

## 1. Verzauberkunst

| Prüfpunkt | Ergebnis |
|---|---|
| Vorher vorhandene Einträge | 262 spellIds |
| Zusätzlich gefundene Kandidaten | 0 (bereits zuvor gemerged) |
| Verifizierte neue Einträge | 0 |
| Tatsächlich integrierte Einträge | 262 |
| Korrigierte Zuordnungen | Sonstiges 67 → fachliche Gruppen; Schildhand → Nebenhand |
| Entfernte falsche Duplikate | 0 |
| Noch ungeklärte Inhalte | 0 in Sonstiges |
| Verwendete Datenquellen | Wago SpellName EN+deDE 1.60.1.71037, SkillLineAbility |
| Technischer Status | **PASS** |

### Neue / angepasste Kategorien
Öle, Zauberstäbe, Verzauberungsruten, Waffen-, Zweihand-, Nebenhand-, Halsketten-, Umhang-, Brust-, Stiefel-, Handschuh-, Schild-, Armschienenverzauberungen, Buchbände, Totems, Götzen, Siegel und Schriftrollen, Verzauberte Materialien, Schmuckstücke und Relikte.

**Ursache früherer Fehlzuordnung:** Namensregel `weapon` vor `2H` (bereits behoben); zusätzlich DE-`Schildhand` fälschlich unter Schild – jetzt Nebenhand.

---

## 2. Alle Berufe

Werkzeug: `tools/rebuild_all_professions_complete.py`  
Ausgabe: `Data/Crafting/*_complete.lua` (TOC bevorzugt diese Dateien)

| Beruf | Vorher (Modul) | Recipe-like Wago | +Merge | Sonstiges nach Rebuild | Status |
|---|---:|---:|---:|---:|---|
| Verzauberkunst | 262 | 262 | 0 | **0** | **PASS** |
| Alchemie | 112 | 202 | **90** | 16 | **PASS** |
| Schmiedekunst | 434 | 512 | **78** | 83 | **PARTIAL** (Rest Forever-Namen ohne Slot-Keyword) |
| Lederverarbeitung | 502 | 593 | **91** | **8** | **PASS** (Nachklassifikation EN+deDE) |
| Schneiderei | 402 | 471 | **69** | **6** | **PASS** (Nachklassifikation EN+deDE) |
| Ingenieurskunst | 234 | 275 | **41** | **0** | **PASS** |
| Kochkunst | 124 | 133 | **9** | 4 | **PASS** |
| Erste Hilfe | 27 | 32 | **5** | 9 | **PASS** |
| Bergbau | 12 | 18 | **6** | 3 | **PASS** |
| Kräuterkunde | 0 spells / Items erhalten | 3 | **3** | 3 spells | **PASS** (Items + 3 Forever-Spells) |
| Angeln | 0 spells / Items erhalten | 3 | **3** | 3 spells | **PASS** |
| Kürschnerei | — | 3 | **3** | 3 | **PASS** |
| Gifte | 20 | — | 0 | 0 | **PASS** |

Forever-Skillband-Gruppen (`Forever X 1-75` …) wurden in fachliche Gruppen gefaltet. Benannte Forever-Sets bleiben als eigene Gruppen (ohne Duplikate zu den Slot-Gruppen, sofern Spell schon zugeordnet).

Deutsche Anzeigenamen: `Data/SpellNames_deDE.lua` (**2514** Einträge aus Wago deDE).  
Gruppennamen: deutsch in den Modulen + `CraftingGroupLabels_deDE.lua`.

Mindestfertigkeit: Runtime `Services/ProfessionSort.lua` (ProfessionDB ∪ Forever), Unbekannt ans Ende – **PASS** (Smoke).

---

## 3A. Weltbeute

| Prüfpunkt | Ergebnis |
|---|---|
| Vorher | 1 Modul `WorldBosses.lua`, 62 itemIds, 6 Gruppen |
| Zusätzliche Kandidaten | nicht verifiziert (serverseitige Drops) |
| Integriert | 0 neu |
| Status | **PARTIAL** |

Nur klassische Weltbosse. Keine erfundenen Weltregion-Drops. Clientdaten beweisen keine Boss-Zuordnung.

---

## 3B. PvP

| Prüfpunkt | Ergebnis |
|---|---|
| Vorher (relevant) | ForeverArmor/Weapons short; Theramore 19; Darkspear 7; Mounts/Insignia leer |
| Verifiziert integriert | ForeverArmor_complete **487**; ForeverWeapons_complete **36**; Theramore_complete **21**; Darkspear_complete **13** |
| Mounts / Insignia | weiterhin **0** (auch ALfull leer – AL verlinkt andere Tables) |
| Status | **PARTIAL** |

Quellen: AtlasLoot Forever PvP-Extracts, Keyword-Enrich Theramore/Darkspear (deDE ForeverDB), keine erfundenen IDs.

---

## 3C. Fraktionen

| Prüfpunkt | Ergebnis |
|---|---|
| Module | 9, 156 itemIds |
| PRICE / FactionID | **nicht vorhanden** (Schema bewusst offen) |
| Status | **PARTIAL** |

Keine willkürlichen Händlerpreise. Rufstufen weiter über Gruppennamen.

---

## 3D. Instanzen

| Prüfpunkt | Ergebnis |
|---|---|
| Module | 34 (inkl. Forever-Dungeons) |
| itemIds | 1780 unique / 2210 links |
| Boss-Neuordnung | keine ohne unabhängige Drop-Quelle |
| Status | **PARTIAL** |

Mindestlevel-Sortierung der Navigation unverändert beibehalten.

---

## 3E. Sammlungen

| Prüfpunkt | Ergebnis |
|---|---|
| Module | 27, ~1166 unique items |
| Forever-Lücken | keine IDs erfunden |
| Status | **PARTIAL** |

---

## 3F. Schlachtzüge

| Prüfpunkt | Ergebnis |
|---|---|
| Module | 10 (MC, BWL, AQ, Naxx, ZG, Ony, Forever: BarrowDeeps, MountHyjal, OnyxiasLairNew, …) |
| unique items | 981 |
| Status | **PARTIAL** |

Keine Umverteilung von Bossloot ohne Nachweis.

---

## 4. Datenqualität

- IDs unverändert; Anzeigenamen/Kategorien getrennt.  
- Keine geschätzten Dropchancen.  
- AtlasLoot ≠ alleinige Wahrheit; Wago Forever DB2 für Berufe primär.  
- Berechtigte Mehrfachvorkommen (z. B. Set + Slot) bei Berufen vermieden (Spell einmal).

---

## 5. Technische Prüfung

| Test | Ergebnis |
|---|---|
| `smoke_all_professions_complete.py` | **PASS** |
| `smoke_enchant_categories_sort.py` | **PASS** |
| TOC lädt alle `*_complete` Crafting + Theramore/Darkspear | **PASS** |
| ProfessionSort / SpellNames_deDE / GroupLabels | **PASS** (TOC) |
| Dynamisches Layout / Inline-Mats | unverändert (Regression **UNKNOWN** ingame) |
| Ingame | **UNKNOWN** |

---

## 6. Geänderte / neue Dateien (Auswahl)

- `tools/rebuild_all_professions_complete.py` (neu)
- `tools/smoke_all_professions_complete.py` (neu)
- `tools/build_toc.py` (PREFER_COMPLETE erweitert)
- `Data/Crafting/*_complete.lua` (alle Berufe)
- `Data/SpellNames_deDE.lua`, `Data/CraftingGroupLabels_deDE.lua`
- `Data/PvP/Forever_Theramore_complete.lua`, `Forever_Darkspear_complete.lua`
- `Data/Catalog.lua` (Zähler)
- `docs/PROFESSION-REBUILD-ALL-2026-11-22.json`
- dieser Bericht

---

## 7. Bewusst nicht übernommen

| Kandidat | Begründung |
|---|---|
| ForeverMounts / Insignia IDs | In AL-Extracts leer; keine verifizierte ID-Liste |
| PRICE / FactionID | Schema nicht eingeführt; keine erfundenen Preise |
| Zusätzliche Weltbeute | Keine serverseitig belegten Drop-Tabellen |
| Rest-Sonstiges bei BS/LW/Tailor/Eng | Namen ohne zuverlässiges Slot-Keyword – dokumentiert, nicht geraten |
| Spells ohne Namen | übersprungen |

---

## 8. Nächste sinnvolle Ingame-Tests

1. Alle Berufe: Gruppen deutsch, Sortierung niedrig→hoch, Inline-Mats.  
2. Verzauberkunst: Ruten / Halskette / Buchbände / Nebenhand.  
3. PvP: Forever-Rüstung + Theramore/Darkspear.  
4. Navigation Instanz/Raid unverändert.

**HARD STOP** nach Sync und diesem Bericht.
