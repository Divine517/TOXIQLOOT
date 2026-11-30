# TOXIQLOOT – Abschlussbericht Korrektur Boss-IDs

**Datum:** 22. November 2026  
**Auftrag:** Verbindlicher Korrektur- und Verifizierungsauftrag  
**Backup:** `_backup_bossids_korrektur_2026-11-22\`  
**HARD STOP** nach diesem Bericht (bzw. manuellem EJ-Zwischenstopp)

---

## Kurzfazit

Die **298 DropRates-Mehrheits-NPC-IDs** sind als **`candidate`** gekennzeichnet und aus der **produktiven Forever-%-Anzeige ausgeschlossen**.

Die **9** zuvor gemeldeten bossgenauen Everloot-Treffer sind **alle BLOCKED** – die NPC-Identität stammte nur aus der Heuristik.

**Unabhängig verifizierte Boss-NPC-IDs: 0**  
**In Bosslisten angezeigte Forever-%: nur bei `verified` (derzeit keine)** → Anzeige **`Unbekannt`**

Das ist beabsichtigt: Qualität vor Quantität.

---

## A. Korrektur der 298 heuristischen NPC-IDs

| Kennzahl | Anzahl |
|---|---:|
| Bisher heuristisch zugeordnet | **298** |
| Unabhängig bestätigt (`verified`) | **0** |
| Weiterhin Kandidat (`candidate`) | **298** |
| Widersprüchlich (`conflicting`) | **0** (nicht einzeln gegen Zweitquelle geprüft) |
| Aus produktiver Forever-%-Nutzung ausgeschlossen | **298** |

**Nachweisregel:** Mehrheits-NPC in `DropRates.lua` allein → höchstens `candidate`, nie `verified`.

### Mechanismus
1. `Data/BossNpcBindings_Candidates_Relabel.lua` – setzt `status=candidate`, `verified=false`
2. `Data/BossNpcBindings_Combined_Safe.lua` – entfernt unsicheren Merge Vote→`everloot.byGroup`
3. `Services/BossNpcBindings_Safe.lua` – Forever-% nur bei `status=="verified"`
4. `Services/DropRates_BossScope_Safe.lua` – im Bosskontext: verified-% oder **`Unbekannt`** (kein Classic als Forever)

Kandidatendaten in `BossNpcBindings_DropRatesVote.lua` **bleiben erhalten** (Forschung).

---

## B. Forever-Client-Schnittstellen

| API | Tatsächlich im Client geprüft | Liefert Daten | Nutzbar |
|---|---|---|---|
| `EJ_GetNumTiers` / `EJ_SelectTier` | **UNKNOWN** | — | Probe ausstehend |
| `EJ_GetInstanceByIndex` / `EJ_SelectInstance` | **UNKNOWN** | — | Probe ausstehend |
| `EJ_GetEncounterInfoByIndex` / `EJ_GetEncounterInfo` | **UNKNOWN** | — | Probe ausstehend |
| `EJ_GetCreatureInfo` | **UNKNOWN** | — | Probe ausstehend |
| `EJ_GetNumLoot` / `EJ_GetLootInfo*` | **UNKNOWN** | — | **HARD GATE** |

Diagnose vorbereitet: `AddOns\TOXIQLOOT_EJProbe\` · `/ejprobe` · `/ejprobe loot`  
Statische Syntax/TOC des Probes: vorhanden. **Keine Behauptung, Forever liefere Bossloot.**

### HARD GATE – bitte Ulli

Bitte Ingame ausführen und Chatlog sichern:

```
/ejprobe
/ejprobe loot
```

Ohne diese Ausgabe bleibt jede EJ-Loot-Implementierung **BLOCKED**.

---

## C. Die 9 Everloot-„Bosstreffer“ – Neuüberprüfung

Quelle: `docs/_verify_nine_everloot_hits_2026-11-22.json`

| # | Gruppe | npcId | itemId | % | n | Status |
|---|---|---:|---:|---:|---:|---|
| 1–3 | RFK / Agathelos | 4422 | 6691 / 6690 / 274160 | 40 / 40 / 20 | 5 | **candidate / BLOCKED** |
| 4–6 | RFK / Charlga | 4421 | 6693 / 6694 / 17008 | 20 / 60 / 40 | 5 | **candidate / BLOCKED** |
| 7–9 | SM GY / Vishas | 3983 | 7682 / 7683 / 274290 | 25 / 37.5 / 37.5 | 8 | **candidate / BLOCKED** |

| Kennzahl | Anzahl |
|---|---:|
| Importierte Everloot-Zeilen | **2331** (erhalten) |
| Items | **1009** (erhalten) |
| Vorher gemeldete bossgenaue Treffer | 9 |
| Davon nach unabhängiger Boss-ID-Prüfung gültig | **0** |
| Neue unabhängig bestätigte Boss-Treffer | **0** |
| Sicher zuordenbar (produktiv) | **0** |
| Nicht eindeutig / blocked | **9** (+ alle übrigen) |

**Begründung:** `(npcId, itemId)` in Everloot ≠ Nachweis, dass diese `npcId` der TOXIQLOOT-Bossgruppe entspricht, wenn die `npcId` nur aus DropRates-Mehrheit stammt.

---

## D. DungeonJournal-Abgleich – Zählmethoden

| Ebene | Zahl | Erklärung |
|---|---:|---|
| Ursprüngliche Instanz-Summe „onlyInDj“ | **403** | Summe über Instanzen; Items können mehrfach zählen |
| Unique Item-IDs (only in mapped module) | **184** | eindeutigere Kandidatenzahl |
| DJ-Lootzeilen klassifiziert | **2891** | jede Boss-Item-Zeile |
| Bucket A (fehlt im Modul) Zeilen | 131 | |
| Bucket D (Rezept/Special fehlt) Zeilen | 692 | |
| Unique A∪D | **214** | mögliche Lücken-Kandidaten |
| Unabhängig bestätigt fehlend | **0** | |
| Korrigiert (Datenübernahme) | **0** | Lizenz ARR + fehlender Beleg |

Keine DJ-Module kopiert. Keine automatische Lückenfüllung.

Roh: `docs/_classify_dj_403_2026-11-22.json`

---

## E. Geänderte Dateien (Korrektur)

| Datei | Zweck | Herkunft | Prüfung |
|---|---|---|---|
| `Data/BossNpcBindings_Candidates_Relabel.lua` | Heuristik → candidate | — | QA PASS |
| `Data/BossNpcBindings_Combined_Safe.lua` | Stoppt produktiven Vote-Merge | — | QA PASS |
| `Services/BossNpcBindings_Safe.lua` | Nur verified für % | — | QA PASS |
| `Services/DropRates_BossScope_Safe.lua` | Bosszeile: Unbekannt ohne verified | — | QA PASS |
| `tools/build_toc_korrektur_2026_11_22.py` | TOC-Reihenfolge Safe nach Unsafe | — | QA PASS |
| `tools/verify_nine_everloot_hits_*.py` | Audit der 9 | Vote+Everloot | PASS |
| `tools/qa_bossids_korrektur_*.py` | Statische QA | — | **13/13 PASS** |

**Nicht verändert:** Berufsmodule, Navigation-Konzept, Everloot-Rohdatei (499 754 Bytes), DJ.

Install: Sync nach `E:\…\AddOns\TOXIQLOOT\`

---

## F. Vorgabe versus tatsächliche Umsetzung

| Vorgabe | Umsetzung | Status |
|---|---|---|
| Keine heuristische ID als verified | Safe-Layer erzwingt verified | **PASS** |
| 298 nicht blind löschen | als candidate erhalten | **PASS** |
| 9 Treffer neu prüfen | alle blocked | **PASS** |
| Forever-% nur bei nachweisbarer Quelle | Bosskontext → Unbekannt ohne verified | **PASS** |
| EJ tatsächlich prüfen | Probe bereit, Ingame ausstehend | **BLOCKED / UNKNOWN** |
| Keine EJ-Loot-Impl. ohne Diagnose | keine solche Impl. | **PASS** |
| DJ nicht kopieren | nicht kopiert | **PASS** |
| Everloot erhalten | ja | **PASS** |
| Berufe/Nav unangetastet | ja | **PASS** (Ingame UNKNOWN) |
| Ingame-PASS nur bei Test | kein Ingame-PASS behauptet | **PASS** |
| Vorheriger Auftrag: Heuristik trotz Verbot | war **FAIL**; hier korrigiert | **PASS** (Korrektur) |

---

## Abnahmekriterien

1. Keine heuristische ID als unabhängig bestätigt → **PASS**  
2. Neun Treffer neu geprüft → **PASS** (0 gültig)  
3. Forever-% nur bei passender Quelle → **PASS** (derzeit 0 Anzeigen)  
4. 403 nachvollziehbar aufgeschlüsselt → **PASS** (Analyse; 0 Korrekturen)  
5. Keine DJ-Kopie → **PASS**  
6. Everloot erhalten → **PASS**  
7. Berufe/Nav nicht umgebaut → **PASS**  
8. Ingame ehrlich UNKNOWN → **PASS**  
9. Offene Lücken dokumentiert → **PASS**

---

## Was Ulli jetzt tun sollte

1. `/reload` in Forever  
2. Todesminen/RFK öffnen → rechts sollte **`Unbekannt`** stehen (nicht mehr heuristische Forever-%)  
3. Optional Classic nur noch klar im Tooltip als Vergleich  
4. **`/ejprobe`** und **`/ejprobe loot`** → Ergebnis hier posten  
5. EJProbe danach deaktivieren/löschen  

---

## HARD STOP

Keine Veröffentlichung. Keine Navigation 3.0. Keine Berufs-Neuordnung.  
Keine weitere Phase, die unbestätigte EJ-Loot-APIs voraussetzt, bis Ulli die Probe-Ergebnisse liefert.
