# TOXIQLOOT 1.1.2 – Vollständiger ID- und Datenabgleich (5 Kategorien)

**Auftraggeber:** Divine517  
**Koordination:** Cursor Auto  
**Datum:** 2026-11-26  
**Umfang:** Welt · Berufe · Dungeons · PvP · Fraktionen  
**Ausgeschlossen:** Raids · Sammlungen (außer Shared-IDs)  
**UX:** Variante A, Qualitätsfarben, Specs, Sets **unverändert**  
**Veröffentlichung:** kein Commit / Push / Release  

Rohdaten:
- `docs/_full_id_audit_5cats_v2_2026_11_26.json`
- `docs/_full_id_audit_5cats_v2_issues_2026_11_26.json`
- `docs/_full_id_audit_5cats_v2_summary_2026_11_26.md`
- Auditor: `tools/_full_id_audit_5cats_v2_2026_11_26.py`

---

## 1. Kurzfazit

Lokaler Vollabgleich aller **TOC-aktiven** Item-/Spell-IDs in den fünf Bereichen ist durchgeführt.

| Gesamt | Wert |
|---|---:|
| ID-Vorkommen geprüft | **11 437** |
| Unique Item-IDs | **5 536** |
| Unique Spell-IDs | **2 528** |
| Jeder Vorkommen mit Status | **ja (100 %)** |
| Wirklich fehlend in Forever-Client `Item_71037` | **0** |
| Wirklich fehlend in `SpellName_71037` | **0** |
| Ungewollte Gruppen-Duplikate | **0** |
| Berufszuordnungs-Konflikt (dokumentiert) | **1** (spell **461692**, dual) |

**Wichtig:** Eine frühere Sparse-only-Prüfung meldete ~1815 „fehlende“ Items. Das war ein **Export-Lücken-Artefakt** (`ItemSparse` ~19 400 Zeilen unvollständig). Existenzprüfung läuft korrekt über **`Item_1.60.1.71037.csv` (~32 009 IDs)**. Sparse-Lücke ≠ falsche ID.

Gesamturteil: **`PARTIAL`** – lokale ID-Existenz **vollständig** geprüft und grün; deutsche **Item**-Namen weiter client-runtime; Ingame-Abnahme offen; 461692 dual bewusst.

---

## 2. Quellenmatrix

| Quelle | Einsatz | Ergebnis |
|---|---|---|
| A2 Wago `Item_71037` + `ItemSparse_71037` | Existenz + Meta | Existenz 100 %; Sparse Meta-Lücke 1815 IDs |
| A2 SpellName EN + deDE 71037 | Spell-Existenz + DE | 0 fehlende Spells |
| A2 SkillLineAbility / ProfessionDB_Forever | Berufszuordnung | 1 Dual-Konflikt 461692 |
| A1 Wowhead Forever | Stichprobe spell 461692 | EN: Synthetic Gordok Ogre Suit; **Leatherworking + Tailoring** gelistet |
| B14 Forever Talent | Katalog/Vergleich (70753) | nicht zum Überschreiben von 71037 genutzt |
| B1 TheWoWDB | Stichprobe item 19132 | Classic-Seite; Forever-Existenz über Item_71037 bestätigt |

Kein Massenscrape.

---

## 3. Prüftabellen je Bereich

Abnahmeregel: 100 % der aktiven extrahierten IDs lokal erfasst und statusiert.

### A – Welt (BoE / Weltbosse)

| Kennzahl | Vorher* | Nachher |
|---|---:|---:|
| Aktive Einträge (ID-Vorkommen) | 125 | 125 |
| Lokal geprüfte IDs (unique) | 62 | 62 |
| Gültige Zuordnungen (in Client Item) | (Sparse-Fehlalarm) | **62** |
| Falsche / fehlende IDs | — | **0** |
| Fehlende deutsche Namen (eingebettet) | n/a (Client) | Client-runtime |
| Falsche Kategorien | 0 | 0 |
| Ungewollte Duplikate | 0 | 0 |
| Behobene Fehler | — | 0 ID-Korrekturen nötig |
| Ungeklärte Fälle | Sparse-Meta | Sparse-Meta ohne Existenzzweifel |

\*Vorher = Stand vor diesem Vollabgleich / Sparse-Fehlinterpretation.

TOC: `Data/World/WorldBosses.lua` (1 Datei).

### B – Berufe (13 Bereiche)

| Kennzahl | Vorher | Nachher |
|---|---:|---:|
| Aktive ID-Vorkommen | 6241 | 6241 |
| Unique Items | 2328 | 2328 |
| Unique Spells | 2528 | 2528 |
| Lokal geprüfte IDs | 4856 | 4856 |
| Gültig in Client | — | **4856** |
| Falsche IDs | — | **0** |
| Craft prof mismatch | — | **1** (461692) |
| Fehlende DE-Spellnamen (CSV→Addon) | Lücken | **+14** nachgezogen |
| Duplikate in Gruppen | 0 | 0 |
| Behobene Fehler | — | 14 DE-Spellnamen |
| Ungeklärt / bewusst | — | 461692 dual; SoD-Gruppenlabels; 3 Catch-all-Reste |

TOC: 13× `*_effects_v1` + CraftableSets/Specs/Support-Dateien (ohne P[]-Massenexpansion als UI).

**461692** – Synthetic Gordok Ogre Suit / DE: Synthetischer Ogeranzug der Gordok: Forever-SLA/`F[]` → Schneiderei (8); Effects auch unter Leder. Wowhead Forever listet **beide** Berufe. **Keine Löschung** – dokumentierter Dual-Eintrag.

### C – Dungeons

| Kennzahl | Vorher | Nachher |
|---|---:|---:|
| TOC-Dateien (nur aktive fills) | 34 | 34 |
| ID-Vorkommen | 3154 | 3154 |
| Unique Items | 1864 | 1864 |
| Lokal geprüft | 1864 | 1864 |
| Gültig in Client | — | **1864** |
| Falsche IDs | — | **0** |
| Duplikate in Gruppen | 0 | 0 |
| Behobene Fehler | — | 0 |
| Ungeklärt | Drop% Samplegröße; Encounter≠NPC Regeln unverändert | unverändert |

Nur `*_spyglass_v3*.lua` aus TOC – ~112 nicht geladene Disk-Dateien **nicht** mitgezählt.

### D – PvP

| Kennzahl | Vorher | Nachher |
|---|---:|---:|
| TOC-Dateien | 22 | 22 |
| ID-Vorkommen | 1756 | 1756 |
| Unique Items | 1153 | 1153 |
| Lokal geprüft | 1153 | 1153 |
| Gültig in Client | — | **1153** |
| Falsche IDs | — | **0** |
| Duplikate | 0 | 0 |
| Behobene Fehler | — | 0 |
| Ungeklärt / Inhalt | ForeverMounts/Insignia oft **incomplete/leer** | bleibt Inhaltslücke, keine ID-Falschaussage |

### E – Fraktionen

| Kennzahl | Vorher | Nachher |
|---|---:|---:|
| TOC-Dateien | 9 | 9 |
| ID-Vorkommen | 161 | 161 |
| Unique Items | 155 | 155 |
| Lokal geprüft | 155 | 155 |
| Gültig in Client | — | **155** |
| Falsche IDs | — | **0** |
| Duplikate | 0 | 0 |
| Behobene Fehler | — | 0 |
| Ungeklärt | Ruf/Händlertexte teils Classic-Referenz | Provenance beachten |

---

## 4. Tatsächliche Korrekturen

| Änderung | Detail |
|---|---|
| Methodik | Existenz = `Item_71037` (+ SpellName), nicht allein ItemSparse |
| `Data/SpellNames_deDE.lua` | **14** fehlende DE-Namen für Effects/Specs aus `SpellName_deDE.csv` ergänzt (`docs/_spellnames_dede_merge_2026_11_26.json`) |
| Keine ID-Löschungen | 0 ungültige IDs in den fünf Bereichen |
| 461692 | belassen (Wowhead Forever: LW + Tailoring) |

**Nicht geändert (Schutz):** Variante A, 82 Sets/575 Teile, Qualitätsfarben, Nav3, Specs-Injection, Chatlinks, Fraktionsfilter, Everloot/Preise-Pipelines.

---

## 5. ID-Beispiele

| ID | Bereich | Befund |
|---:|---|---|
| 19132 | Welt (Azuregos) | in `Item_71037`, **nicht** in unvollständigem ItemSparse → früher Fehlalarm |
| 12636 | Berufe | Item+Sparse OK; Forever LW |
| 461692 | Berufe | Dual LW/Tailoring; Wowhead Forever bestätigt beide |
| 16728 | Berufe | Forever Overlay OK |
| Dungeon-Items (1864 unique) | Dungeons | alle in Item_71037 |

---

## 6. Deutsche Namen – Klärung

| Typ | Quelle | Status |
|---|---|---|
| Spell-Anzeigenamen | SpellName_deDE + `SpellNames_deDE.lua` | ergänzt (+14); Rest bereits vorhanden oder CSV leer |
| Item-Anzeigenamen | Client `GetItemInfo` | **nicht** in DB2 Display_lang-DE im lokalen Cache; „Unbekannt“ ingame = Cache-Load, nicht fehlende TOC-ID |
| Gruppenlabels | Effects/Labels | Ketten bereits korrigiert (vorheriger Auftrag) |

---

## 7. Offline-Prüfungen

| Test | Ergebnis |
|---|---|
| `_full_id_audit_5cats_v2` | 11437/11437 statusiert; 0 missing Item/Spell |
| `smoke_craftablesets_variant_a` | **PASS** (82/575, 0 craftset auf Berufen) |
| `smoke_profession_specs_effects_v2` | **PASS** |

Ingame: **offen** (Divine517).

---

## 8. Verbleibend / PARTIAL

1. ItemSparse-Meta-Lücke (Qualität/Name EN) für 1815 IDs – Existenz trotzdem OK über Item-Tabelle.  
2. Spell **461692** Dual-Beruf.  
3. SoD-Kategorienamen; 3 Catch-all-Reste.  
4. PvP-Platzhalter ohne Items (Mounts/Insignia).  
5. Drop%/Händler: nur belegte Everloot/v3-Daten; keine neuen Classic-% als Forever.  
6. Ingame-Sicht „Unbekannt“ bei uncached Items.

---

## 9. Ingame-Checkliste

1. Weltbosse: Azuregos-Loot-Namen nach Mouseover (Cache).  
2. Berufe: 461692 unter LW **und** Schneiderei erwartbar.  
3. Dungeon-Stichprobe: Item-Tooltip Qualität.  
4. PvP Forever-Rüstung: Preise/Fraktion.  
5. Fraktion: Rufzeilen.  
6. Bestätigen: Sets-Variante A unverändert.

---

*Ende. Kein Commit/Push/Release. Raids bewusst nicht bearbeitet.*
