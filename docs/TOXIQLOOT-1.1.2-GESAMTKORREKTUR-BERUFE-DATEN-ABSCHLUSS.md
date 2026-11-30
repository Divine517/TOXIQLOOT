# TOXIQLOOT 1.1.2 – Gesamtkorrektur Berufe/Daten – Abschluss

**Auftraggeber:** Divine517  
**Koordination:** Cursor Auto  
**Umsetzung:** lokale Agenten (u. a. Claude Opus für Effects/Specs)  
**Datum:** 2026-11-26  
**Grundlage:** `docs/TOXIQLOOT-TIEFENANALYSE-2026-11-25-v2.md` + Quellenkatalog A1 EN+DE  
**Veröffentlichung:** **kein** Commit, Push, GitHub-Release, WowUp  

---

## 1. Kurzfazit

Die freigegebene Überarbeitung ist **lokal umgesetzt**. Offline-Smokes für Specs/Effects **PASS**.  
**Gesamturteil für die Datenlage: `PARTIAL`** – fachlich deutlich verbessert, aber Ingame-Abnahme durch Divine517 steht aus; einige Kategorien heißen clientseitig „Saison der Entdeckungen“; Mid-Nav Specs sind flach (eine Ebene).

| Prio | Thema | Status |
|---|---|---|
| P0 | Forever-first Lookup + Badge/Mats | **erledigt** |
| P0 | 6 LW-Konflikte + Fehlerklasse | **erledigt** (Wago-Overlay + Effects nur noch LW) |
| P1 | 13 Berufe / DB-Abdeckung | **weitgehend** (2525 F[] für Effects; 1 Sonderfall ohne SLA) |
| P1 | Catch-alls | **erledigt** (320 → **3**) |
| P1 | Specs LW/BS Mid-Nav | **erledigt** (evidenzbasiert) |
| P1 | Chatlink Mats-Fenster | **erledigt** |
| P2 | Catalog / LIMITATIONS / README | **erledigt** |
| — | Ingame-Abnahme | **offen** (Divine517) |

---

## 2. Was geändert wurde (Kern)

### Lookup / UI-Wahrheit
- `Services/Profession.lua`: `GetProfessionSpell` und Rezept-Item-Map **Forever zuerst**, Classic Fallback (wie DataModel).
- Skill-Text: wenn Forever `minSkill≤1` und `yellow` höher → Anzeige ab Yellow (DB2-Trainer-Quirk).
- `UI/Main-nav3-dyn.lua`: Detailfenster Shift-Chat → `InsertRecipeChatLink` für hergestellten Gegenstand (wie Listenzeile).

### ProfessionDB Forever (Wago 1.60.1.71037)
- Neu: `tools/build_professiondb_forever_71037_v2.py`
- `Data/ProfessionDB_Forever.lua` neu gebaut: **2525** `F[]`-Zeilen (inkl. Classic-Range-Overlays).
- SkillLine **40** → Schurkengifte (prof 13).
- Report: `docs/_professiondb_forever_rebuild_v2_20261126.json`

### Effects-Kategorien
- Neu: `tools/rebuild_professions_spyglass_effects_v2_2026_11_26.py`
- Alle 13 `Data/Crafting/*_effects_v1.lua` neu geschrieben (Spyglass + Wago TradeSkillCategory EN/DE).
- Catch-all-Spells: **~320 → 3** (Cooking 1, LW 1, Mining 1).
- Die 6 Konflikt-Spells nur noch unter Lederverarbeitung (aus BS-Catch-all entfernt).
- QA: `docs/_qa_profession_effects_rebuild_v2_2026_11_26.json`
- Snapshot vorher: `tools/_snapshot_effects_v1_before_2026_11_26/`

### Spezialisierungen
- `Data/Crafting/ProfessionSpecs_v1.lua` + `Services/ProfessionSpecs.lua`
- Mid-Nav: Sets → **Spezialisierung · …** → normale Gruppen
- LW: Drachen- / Elementar- / Stammeslederverarbeitung  
- BS: Rüstungsschmied, Waffenschmied + Waffenmeister (Schwert/Hammer/Axt)
- Mapping über ItemSparse.RequiredAbility + Spyglass/Wago (keine Namens-Erfindung)
- TOC: `TOXIQLOOT.toc` / `TOXIQLOOT_Forever.toc`
- Smoke: `tools/smoke_profession_specs_effects_v2_2026_11_26.py` → **PASS** (beide TOCs)

### Metadaten
- `Data/Catalog.lua` → lokal `1.1.2-local`, Effects/Forever/Everloot/v3 korrekt beschrieben  
- `docs/LIMITATIONS.md` → Drop rates / Effects / Specs korrekt; Release 1.1.0 vs lokal 1.1.2 getrennt  
- `README.md` → öffentliche 1.1.0 vs lokal 1.1.2

### Sync
- Installationsordner aktualisiert: `E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\TOXIQLOOT\` (robocopy Exit 3 = Dateien kopiert)

---

## 3. Die sechs LW-Konflikte (einzeln)

Quellen: Wago SkillLineAbility/SpellReagents 1.60.1.71037; Wowhead Forever EN+DE (u. a. spell 16728); Effects nur LW.

| spellId | itemId | Vorher Classic | Nachher Forever-Overlay | Effects |
|---:|---:|---|---|---|
| 16650 | 12624 Wildthorn Mail | prof=2, Metall | prof=**3**, Leder-Mats (8170…) | nur LW |
| 16661 | 12632 Storm Gauntlets | prof=2 | prof=**3**, Leder | nur LW |
| 16728 | 12636 Helm of the Great Chief | prof=2, Thorium-Zeile | prof=**3**, 8170/12810/8168… | nur LW |
| 16746 | 12641 Invulnerable Mail | prof=2 | prof=**3**, Forever-Mats | nur LW |
| 23628 | 19043 Heavy Timbermaw Belt | prof=2 | prof=**3**, Leder | nur LW |
| 23629 | 19048 Heavy Timbermaw Boots | prof=2 | prof=**3**, Leder | nur LW |

Badge/Mats nutzen nach Lookup die Forever-Zeile → **Lederverarbeitung**, nicht Schmiedekunst.

---

## 4. Vorher/Nachher-Matrix je Beruf

| Beruf | Effects Spells | Catch-all vorher | Catch-all nachher | Forever-Zeile | Specs Mid-Nav | Offen |
|---|---:|---:|---:|---|---|---|
| Erste Hilfe | 32 | 0 | 0 | ja | — | — |
| Schmiedekunst | 506 (−6 Duplikate) | 72 | 0 | ja | 5 Spec-Gruppen | SoD-Kategorie-Label prüfen |
| Lederverarbeitung | 593 | 79 | 1 | ja (1 classic-only ohne SLA) | 3 Spec-Gruppen | 1294289; 1 Rest |
| Alchemie | 202 | 21 | 0 | ja | — | 6 Spells ohne SpellName in 71037 |
| Kräuterkunde | 3 | 0 | 0 | ja | — | dünn (Sammeln) |
| Kochkunst | 133 | 3 | 1 | ja | — | 1 Rest (Campfire o. ä.) |
| Bergbau | 18 | 1 | 1 | ja | — | 1 Rest |
| Schneiderei | 471 | 50 | 0 | ja | — | SoD-Label |
| Ingenieurskunst | 275 | 29 | 0 | ja | — | SoD-Label |
| Verzauberkunst | 262 | 22 | 0 | ja | — | SoD-Label; itemId 0 ok |
| Angeln | 3 | 0 | 0 | ja | — | dünn |
| Kürschnerei | 3 | 0 | 0 | ja | — | dünn |
| Schurkengifte | 26 | 0 | 0 | ja (SkillLine 40) | — | — |

**Catch-all gesamt:** 320 → **3**.  
**Effects ohne P/F:** 0 (Verify).  
**Rezeptverluste laut Rebuild-QA:** `lost: []` je Beruf.

---

## 5. Quellenbelege (Auszug)

| ID | Quelle | Link / Pfad | Befund |
|---|---|---|---|
| spell 16728 | Wowhead Forever EN | https://www.wowhead.com/forever/spell=16728 | Leatherworking, Rugged Leather |
| spell 16728 | Wowhead Forever DE | https://www.wowhead.com/forever/de/spell=16728 | Helm des großen Häuptlings, Lederverarbeitung |
| spell 10656 | Wowhead Forever DE | https://www.wowhead.com/forever/de/spell=10656 | Drachenlederverarbeitung |
| spell 10658 | Wowhead Forever DE | https://www.wowhead.com/forever/de/spell=10658 | Elementarlederverarbeitung |
| spell 9788 | Wowhead Forever DE | https://www.wowhead.com/forever/de/spell=9788 | Rüstungsschmied |
| SLA/Reagents | Wago Client | `tools/cache/wago/*_1.60.1.71037.csv` | Forever Overlay v2 |
| Specs | Wago ItemSparse RequiredAbility | Specs-Builder 2026-11-26 | gated recipes ohne Lücken |
| Categories | Spyglass + TradeSkillCategory deDE | Effects rebuild v2 | DE-Gruppennamen |

EN+DE Wowhead = ein Nachweisstrang, zwei UIs. Kein Massenscrape.

---

## 6. Offline-Tests

| Test | Ergebnis |
|---|---|
| `tools/smoke_profession_specs_effects_v2_2026_11_26.py` (beide TOCs) | **PASS** |
| `tools/_verify_gesamtkorrektur_20261126.py` | Forever-first, LW6 nur LW, Catch-all=3, Specs geladen |
| CraftableSets | unverändert belassen; Specs-Injection analog Sets (Regression Smoke Specs prüft Set→Spec→Kat-Reihenfolge) |

**Ingame:** nicht in dieser Session geprüft → keine Ingame-PASS.

---

## 7. Geschützte Funktionen (Absicht)

Unverändert belassen bzw. nur gezielt erweitert: Nav3, Suche/Favoriten, Drop/Everloot, Preise v3, Fraktionsfilter, Settings, CraftableSets (82), Chatlink-Pfad (authentische Links).  
Keine Bossbindungen aktiviert. Keine erfundenen Drop%.

---

## 8. Verbleibende Lücken (`PARTIAL` / `UNKNOWN`)

1. Ingame-Abnahme Divine517 (Badge/Mats 16728, Specs Mid-Nav, Catch-all-Reste, Chatlink Detailfenster).  
2. Wago-Kategorien „Saison der Entdeckungen“ – Client-Name; Forever-Relevanz der Einzelrezepte prüfen.  
3. Mid-Nav nicht verschachtelt (Waffenmeister als eigene flache Gruppen mit „›“ im Namen).  
4. `ProfessionEffectTags_v1` nicht neu gebaut.  
5. Spell 1294289 (LW) ohne SkillLineAbility – classic-only Rest.  
6. Öffentliche Release bleibt 1.1.0 bis explizite Freigabe.

---

## 9. Geänderte / neue Dateien (Auswahl)

**Kern:** `Services/Profession.lua`, `Services/ProfessionSpecs.lua`, `UI/Main-nav3-dyn.lua`, `Data/ProfessionDB_Forever.lua`, 13× `Data/Crafting/*_effects_v1.lua`, `Data/Crafting/ProfessionSpecs_v1.lua`, `TOXIQLOOT.toc`, `TOXIQLOOT_Forever.toc`, `Data/Catalog.lua`, `docs/LIMITATIONS.md`, `README.md`

**Tools/QA:** `tools/build_professiondb_forever_71037_v2.py`, `tools/rebuild_professions_spyglass_effects_v2_2026_11_26.py`, `tools/build_profession_specs_v1_2026_11_26.py`, diverse `_qa_*` / `_verify_*` / `_audit_*` unter `docs/` und `tools/`

Classic `Data/ProfessionDB.lua` bewusst **nicht** massenhaft überschrieben – Forever-Overlay + Forever-first Lookup reichen für die Fehlerklasse.

---

## 10. Ingame-Checkliste (Divine517)

1. `/reload` mit lokalem 1.1.2  
2. Schmiede/Leder: Spec-Gruppen in Mid-Nav; Rezepte darunter  
3. Weisenklinge: Detailfenster Shift → Gildenchat  
4. spell 16728 / Helm des großen Häuptlings: Badge **Lederverarbeitung**, Leder-Mats  
5. Stichprobe Catch-all-Reste (Koch/Bergbau/LW)  
6. CraftableSets + Favoriten/Suche/Drops/Preise Spot-Check  
7. Erst danach Release-Entscheidung

---

*Ende Abschlussbericht. Kein Commit/Push/Release durch diesen Auftrag.*
