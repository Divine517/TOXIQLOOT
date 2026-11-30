# TOXIQLOOT – QA-Fortsetzung Abschlussbericht

**Datum:** 2026-11-22  
**Auftraggeber:** Ulli  
**Projektpfad:** `C:\Users\Divin\WoW Addon\TOXIQLOOT\`  
**Ingame:** UNKNOWN (keine Neuinstallation; kein Ingame-Test in dieser Sitzung)  
**Arbeitszeit (nachvollziehbar):** Fortsetzung der QA-Sitzung nach Kontextbruch; produktive Prüf-/Korrekturarbeit in dieser Fortsetzung ca. 60–90 Minuten (nicht 8h-Füllung).

Grundlage: vorheriger Master-Entwicklungsauftrag + Zwischenbericht (~30–40 Min) → dieser Bericht behandelt das Zwischenergebnis als nicht abgenommen und sichert die Daten ab.

---

## 1. Boss-Daten (224 „verified“)

| Kennzahl | Anzahl | Status |
|---|---:|---|
| Zuvor als `verified` gemeldet | 224 | FAIL (Überbewertung) |
| Nach Audit weiterhin `verified` | **0** | PASS (korrekt zurückgestuft) |
| `candidate` | **217** | — |
| `conflicting` (Classic-Smell, z. B. BFD) | **7** | — |
| Unabhängige Forever-NPC-Bestätigung | **0** | — |
| Sichere bossgenaue Forever-% jetzt anzeigbar | **0** | PASS (ehrlich) |

**Nachweise / Maßnahmen**

- Audit: `docs/_qa_spyglass_audit_2026-11-22.json`
- Aktive Kandidaten: `Data/BossNpcBindings_Spyglass_Candidates_v2.lua` (TOC geladen)
- Spyglass-Verified-Pack geleert: `Data/BossNpcBindings_Verified_Spyglass_v2.lua`
- Produktiv: `Services/BossNpcBindings_Safe.lua` akzeptiert nur `status=="verified"` und verweigert `source=spyglass` / `trust=spyglass_name_match`
- Name-Match + positive NPC-ID ≠ verified (Vorgabe erfüllt)

**Hinweis BFD:** Spyglass-IDs weichen von Classic-Referenz ab (`conflicting`). Das ist ein Smell-Test, kein Forever-Beweis und kein Freibrief für `%`.

---

## 2. Gegenstandszuordnungen (988)

| Kennzahl | Anzahl |
|---|---:|
| Ursprünglich gemeldete Ergänzungen | 988 |
| Tatsächlich neue eindeutige Beziehungen vs. Basismodule | 988 |
| Bereits vorhandene Beziehungen (Basis) | 2217 |
| Exact-Name-Boss-Adds | 977 |
| Soft-Name-Adds (initial) | 11 |
| Soft-Adds entfernt (Scholomance) | **11** |
| Verbleibend nach Soft-Strip | **977** |
| Fachlich bestätigte Forever-Ergänzungen | **0** |
| Unklare Kandidaten (Spyglass exact, Anzeige ohne Forever-%) | **977** |
| Fehlerhafte Zuordnungen entfernt/deaktiviert | **11** |

Quellen: `docs/_qa_spyglass_audit_2026-11-22.json`, `docs/_qa_soft_strip_2026-11-22.json`, `docs/_qa_item_audit_final_2026-11-22.json`

**Lizenz:** Spyglass MIT – für Kandidatenlisten dokumentiert nutzbar; keine Forever-%-Aktivierung.

**Anzeige:** Boss-Kontext → `Unbekannt` ohne verified Binding (`DropRates_BossScope_Safe.lua`).

---

## 3. Everloot × NPC

| Prüfung | Ergebnis |
|---|---|
| Everloot-Datensätze unverändert | **2331** (Datei bleibt) |
| NPC-Überschneidung mit Spyglass-Kandidaten | **10** NPCs / **44** Items / **47** Zeilen |
| Davon Stichprobe ≥ 5 | 29 |
| TOXIQLOOT-Bossidentität confirmed? | **Nein** (nur candidate/conflicting) |
| Produktive Boss-% über verified Binding | **0** |

Datei: `docs/_qa_everloot_intersection_2026-11-22.json`  
NPC-Overlap ≠ bestätigte Boss-Dropchance → Anzeige bleibt `Unbekannt`.

---

## 4. Berufe / Alchemie-Widerspruch

Aktive TOC-Dateien: `Data/Crafting/*_complete_v3.lua` (registriert).

| Beruf | Rezepte (spellId) | Sonstiges v3 | Sonstiges vorher | Rezeptverlust |
|---|---:|---:|---:|---|
| Alchemy | 202 | **2** | 16 | 0 |
| Blacksmithing | 512 | **0** | 66 | 0 |
| Cooking | 133 | 4 | 4 | 0 |
| FirstAid | 32 | 9 | 9 | 0 |
| Leatherworking | 593 | 3 | 8 | 0 |
| Tailoring | 471 | 4 | 6 | 0 |

**Alchemie:** Vorher-Nachher `16 → 2` ist korrekt; „weiterhin 16“ im alten Bericht war **FAIL/veraltet**. Verbleibend in Sonstiges: SpellIDs `1263005`, `1263078` (Forever-Labor/Sonstiges, kein Verlust).

**Schmiede:** `Sonstiges = 0` über ItemClass/InvType-Klassifikation; kein Rezeptverlust. Stichprobenhaft sinnvolle Waffen-/Rüstungsgruppen in v3 vorhanden – kein kosmetisches Leeren von Sonstiges ohne Umverteilung.

### Rezeptquellen (Priorität A)

| Kennzahl | Anzahl |
|---|---:|
| Früher auflösbare Fundorte (Loot/DropRates) | ~288 |
| Importierte Source-Zeilen (LibProfessionDB via Tradebook MIT) | **1867** |
| Überlappung mit TOXIQLOOT `*_complete_v3` Spells | **1863** |
| Davon nutzbar (nicht `unknown`) | **1661** |
| Forever-Händler geprüft (`RecipeVendors`) | **710** |
| `isBorrowed` (Vanilla-Quelle) | **1171** |

Dateien:

- `Data/Crafting/ProfessionRecipeSources_v1.lua`
- `Services/RecipeSource_ProfessionDB.lua`
- Attribution MIT (Pimptasty / Tradebook) im Dateikopf
- Statistik: `docs/_qa_profession_sources_import_2026-11-22.json`

Messbare Verbesserung: Fundort-Text für deutlich mehr Rezepte (Trainer/Händler/Drop/Quest), mit sichtbarer Vanilla-Kennzeichnung wo `isBorrowed`.

---

## 5. Architektur

| Maßnahme | Status |
|---|---|
| `BossNpcBindings_Combined.lua` (vote→everloot) in TOC deaktiviert | PASS |
| `Combined_Safe` + `BossNpcBindings_Safe` + `DropRates_BossScope_Safe` bleiben | erforderlich |
| Spyglass-Candidates statt falscher Verified-Pack | PASS |
| `Services/DataModel.lua` + `DataModel_Wiring.lua` geladen | PARTIAL (Fassade angebunden; UI ruft weiterhin überwiegend `ns:`-APIs, die Safe/DM nutzen) |
| Keine neuen `_v4`/`_v5`/zusätzliche Safe-Schichten | PASS |
| Doppelte unsichere Vote-Promotion entfernt | PASS |

---

## 6. All The Things (Priorität B)

ATT lokal vorhanden (`tools/_external_data_2026-11-22/AllTheThings`, MIT). Sparse/Checkout ohne Classic-Dungeon-Lua in dieser Umgebung → **kein Merge**. Stichprobe: BFD Spyglass +126 vs Basis (bereits im Item-Audit). Status: **PARTIAL / BLOCKED** (Datenbaum unvollständig für gezielten Gap-Import).

---

## 7. Qualitätssicherung (Checkliste)

| Vorgabe | Ergebnis |
|---|---|
| Keine unbestätigten Boss-IDs als `verified` | **PASS** |
| Keine falschen Forever-Boss-% | **PASS** (0) |
| Soft-Spyglass-Items entfernt | **PASS** (11) |
| Keine Rezeptverluste v3 | **PASS** |
| TOC: Candidates + Sources + Wiring | **PASS** |
| Keine neuen Runtime-Abhängigkeiten | **PASS** |
| Keine weitere Installation | **PASS** |
| Ingame-Test | **UNKNOWN** |
| Mehrheitsheuristik DropRates-vote | weiterhin gesperrt (**PASS**) |

---

## 8. Umsetzung / Offen

**Umgesetzt**

1. 224 Bindings auditiert und zurückgestuft; Safe-Schicht verschärft  
2. 988 Item-Adds ausgewertet; 11 Soft-Fehler entfernt; 977 als Kandidaten belassen  
3. Everloot-Overlap geprüft → 0 produktive Boss-%  
4. Alchemie-Widerspruch geklärt (2 ist aktiv)  
5. Combined-Unsafe deaktiviert; DataModel verdrahtet  
6. LibProfessionDB-Quellen via Tradebook MIT importiert (1867 / ~1661 nutzbar)

**Nachweisbar funktionsfähig (statisch)**

- TOC-Ladekette konsistent  
- Safe-API verweigert Spyglass-%  
- Berufsmodule ohne Spellverlust  
- Rezeptquellen-Datei + Bridge geladen

**Ingame:** UNKNOWN  

**Weiter offen (genehmigter Umfang)**

- Unabhängige Forever-Boss-NPC-Verifikation (für echte %)  
- ATT-Gap-Import sobald Classic-Dungeon-Daten vollständig lokal  
- Feinschliff Berufs-Klassifikation (FirstAid Sonstiges 9, Cooking 4)  
- PvP/Fraktionen/Händler/Weltbeute nur mit belegten Daten  
- Navigation 3.0 nachrangig  
- Install erst nach ausdrücklicher Freigabe / Ingame-Bestätigung

**Warum nicht „alles fertig“:** Ohne unabhängige Forever-NPC-Identitäten dürfen keine Boss-% aktiviert werden; LibProfessionDB-Paket lag nicht lokal vor (Tradebook-MIT-Ableitung genutzt); ATT-Dungeonbaum unvollständig; Ingame-Umgebung hier nicht getestet; keine Installation laut Sicherheitsvorgabe.

---

## 9. Bewertungsraster

| Thema | Urteil |
|---|---|
| Boss-ID-Qualität (224) | **FAIL** ursprünglich → **PASS** nach Downgrade |
| Item-988-Qualität | **PARTIAL** (977 Kandidaten, 0 Forever-bestätigt, 11 entfernt) |
| Everloot Boss-% | **PASS** (korrekt 0) |
| Alchemie-Berichtswiderspruch | **PASS** (2 aktiv) |
| Architektur-Vereinfachung | **PARTIAL** |
| LibProfessionDB-Quellen | **PASS** (messbar, MIT, IsBorrowed) |
| ATT | **BLOCKED** / PARTIAL |
| Installation | bewusst nicht (**PASS** zur Vorgabe) |
| Ingame | **UNKNOWN** |

---

## 10. Fortsetzungshinweis

Keine Neuinstallation empfohlen, bis Ulli die Safe-Anzeige (`Unbekannt` bei Bossen ohne verified NPC) und Berufs-Fundorte ingame prüft. Bei Sitzungsende: Auftrag im Repo fortsetzen über denselben Projektpfad; Audit-JSONs und TOC sind die Ankerpunkte.
