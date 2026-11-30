# TOXIQLOOT – Funktionsreparatur Abschlussbericht

**Datum:** 2026-11-22  
**Version:** 1.0.0 (funktionsrepariert)  
**Status:** **PARTIAL** (statisch PASS, Ingame UNKNOWN bis User-Retest)

---

## 1. Gefundene Fehlerursachen

| # | Ursache | Nachweis |
|---|---|---|
| A | Qualitätsfilter `quality=0` blendete Listen aus | SavedVariables `TOXIQLOOT.lua` |
| B | Gruppennamen „Group 1“ bei `_G["FACTION_STANDING_LABEL*"]` | PvP `AlteracValley` Quelle vs Data |
| C | Eintragsname aus Nested-Gruppe (AV → „Ehrfürchtig“) | `parse_name` scannte ganzen Block |
| D | Level fehlte (`GetForVersion({…})` nicht geparst) | AtlasLoot `LevelRange = GetForVersion` |
| E | Fenster sprang nach oben | SV `point="TOP", y=0` + `GetPoint` speichern |
| F | Slash `/tox debug`/`resetfilters` unzuverlässig | `strtrim` + Unknown→Toggle; keine Aliase |
| G | Keine Boss-Hierarchie → flache Listen wirken „gleich“ | UI nur Entry→alle Items |

## 2. Warum wirkten Instanzen „gleich“?

**Die Datenbank war korrekt.** Alcaz vs Blackmaw:

- TOXIQLOOT Data: 25 vs 30 IDs, **Overlap = 0**
- AtlasLoot Quelle: identische IDs, `compare_al_tox.py` → **errors 0**
- Zähler änderten sich Ingame (27/30) → Registry/SelectEntry lieferten andere Listen

Wahrnehmung + fehlende Boss-Navigation: flache Gesamtliste ohne Bosswechsel; erste Zeilen optisch ähnlich (violette Forever-Items). Zusätzlich fehlten klare Bossnamen in der Mittelspalte.

**Kein Shared-Table-Bug, kein vertauschter Entry.**

## 3. Korrigierte Datenbankzuordnungen

- Gruppennamen: Standing-Labels DE, Kommentar-Namen, AL["…"]
- Entry-Namen nur aus Header (vor `items=`)
- Level aus `GetForVersion` / `LevelRange` → Sortierung nach empfohlenem Mindestlevel
- DE-Fallbacks für Dungeon-/PvP-Schlüssel (keine erfundenen Item-IDs)
- AV heißt wieder „Alteractal“; Gruppen „Ehrfürchtig“, „Respektvoll“, …

## 4. AtlasLoot-Funktionen untersucht

ItemDB-Registrierung, ContentTypes, Boss-`items`-Tabellen, Diff-Keys, Standing-Labels, PvP/Factions/Crafting/Collections-Module, Favorites/Search (Referenz), Forever-DnR in `data.lua` (nicht orphan `forever.lua`).

## 5. Was in TOXIQLOOT fehlte / unvollständig war

| Funktion | Vorher | Nachher |
|---|---|---|
| Instanz→Boss→Items | flach | Mittelspalte wechselt auf Bosse |
| Level-Sortierung | alphabetisch / fehlend | recMin↑, recMax↑, Name |
| Gruppennamen | oft Group N | Standing/Boss/Kommentar |
| Slash-Diagnose | brüchig | `/tox debug`, `/toxdebug`, `/tox resetfilters` |
| Fenster-Drag | Sprung TOP | BOTTOMLEFT absolut |
| DE-UI-Texte | ASCII-Umschreibungen | UTF-8 Umlaute |

## 6. Implementiert/korrigiert

Boss-Drilldown, Level-Sort, Konverter-Fixes, Slash-Aliase, Drag-Fix, Filter-Sanitizing, Item-ID in Zeile (`#id`), DE-Labels, Validator `compare_al_tox.py`.

Shared-Sets (`KEYS`, `T1_SET`) weiterhin **nicht** aufgelöst (bekannt, LIMITATIONS).

## 7. Geprüfte Datenbeziehungen

- 4 Referenz-Instanzen AL↔TOX: **100 % Overlap der Item-IDs**
- Alcaz∩Blackmaw = **0**
- validate_db: **0 errors**, 106 Entries / 789 Groups / 5880 Unique / 6853 Links
- Runtime AtlasLoot-API-Refs: **0**

## 8. Automatisierte Prüfungen

| Test | Ergebnis |
|---|---|
| validate_db.py | PASS |
| compare_al_tox.py | PASS |
| check_nav_binding.py | PASS |
| Independence grep | PASS |
| Ingame UI/Drag/Slash | **UNKNOWN** (User) |

## 9. Offen

- Shared-Set-Tabellen nicht konvertiert
- Bossnamen oft EN (aus AtlasLoot AL/EN); Itemnamen vom Client
- Wowhead-Vollabgleich nicht Schwerpunkt
- Theramore/Darkspear weiter `unconfirmed`

## 10. Ingame-Tests für den Auftraggeber

1. `/reload`
2. `/tox debug` und `/toxdebug` → Chat mit `firstIds=[…]`
3. `/tox resetfilters` → Bestätigung
4. Forever: Alcaz → erster Boss → notiere `#itemId`; Blackmaw → anderer Boss → **andere** IDs
5. Instanzen: niedriges Level oben (Ragefireabgrund ~13)
6. Fenster an Titelleiste ziehen → kein Sprung nach oben; Position nach `/reload` halten
7. PvP Alteractal → Gruppen „Ehrfürchtig“ statt „Group 1“

---

**HARD STOP.** Keine Veröffentlichung.
