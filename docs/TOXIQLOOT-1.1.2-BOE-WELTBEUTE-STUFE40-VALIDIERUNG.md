# Validierung – Stufe-40-Ergebnis gegen die gemeinsame Nav-Idee

**Geprüft:** `TOXIQLOOT-1.1.2-BOE-WELTBEUTE-STUFE40-ERGAENZUNG.md` (+ JSON-Rohdaten)  
**Idee (gemeinsam):** Welt → BoE-Weltbeute (Episch+Selten, RequiredLevel ≥ 40) → fünf AtlasLoot-Arten; Liste nach RequiredLevel; Qualität über Farbe; keine Grünen; keine 15er-Bänder nötig.  
**Datum:** 2026-11-27  
**Modus:** Validierung – keine Implementierung  

---

## Kurzfazit

| Prüffrage | Urteil |
|---|---|
| Rechnen die Mengen (140 / 134 / 0) nach? | **Ja** – Nachzählung 274 Unique, IDs deckungsgleich mit Analyse-JSON |
| Passt die flache AtlasLoot-5-Nav zur Menge 140? | **Ja** – max. 52 in Ausrüstung, übrige Gruppen 18–29 |
| Stützt das Ergebnis die gemeinsame Idee? | **Bedingt ja** – Struktur und Mengen passen; **Stufen- und BoE-Vertrauen sind schwächer als der Berichtston „0 ungeklärt“ nahelegt** |
| Größtes Risiko für die Idee | **83** der 140 ≥40-IDs (davon **41 Episch**) haben RequiredLevel **nur** aus ForeverDB-Research; **139/140** ohne bestätigtes Sparse-BoE |

**Validierungsnote der eigenen Stufe-40-Empfehlung als Entscheidungsgrundlage: 7/10**  
(Mengen und Nav-Logik belastbar; „0 ungeklärt“ und implizites BoE-Label überziehen.)

---

## 1. Zahlenintegrität (bestanden)

| Check | Ergebnis |
|---|---|
| 274 Unique Episch+Selten | OK |
| ≥40 = 43E + 97S = 140 | OK |
| &lt;40 = 10E + 124S = 134 | OK |
| AtlasLoot-WorldEpics 53 = 43 in ≥40 + 10 in &lt;40 | OK |
| Bucket-Summe ≥40 = 140, keine Restklasse | OK |
| Stichproben 810/867/873/2244/14555/20698/2801 | Stufenlage plausibel; 810 dreifach bestätigt (Sparse+ATT+FDB, BoE) |

Die Rohzählung im Ergänzungsbericht ist **korrekt**.

---

## 2. Was an der gemeinsamen Idee durch die Daten hält

1. **Grüne weg, nur Blau/Lila** – unverändert sinnvoll.  
2. **Cutoff RequiredLevel ≥ 40** – liefert **140** Items; klein genug für flache Art-Nav.  
3. **Keine 15er-Bänder** – bei 140 und Sortierung nach Stufe weiter richtig.  
4. **AtlasLoot-5** – alle ≥40-IDs eindeutig zuordenbar; Ausrüstung 52 kritischste, aber noch vertretbare Liste.  
5. **Qualität über Farbe statt Nav-Ebene** – bei max. ~52 Zeilen weiterhin der schnellere Spielerweg.  
6. **„Epics droppen erst ab 40“ nicht als Regel** – zu Recht verworfen (10 Weltepics &lt;40).

Damit ist die **Navigationsskizze** der gemeinsamen Idee durch die Mengen **bestätigt**.

---

## 3. Wo das eigene Ergebnis die Idee zu stark verkauft

### 3.1 „0 ungeklärt“ gilt nur bei großzügigem Stufenmaßstab

Der Bericht zählt eine ID als ≥40/&lt;40, sobald **irgendeine** RequiredLevel-Quelle (inkl. ForeverDB allein) einen Wert liefert.

Strengere Lesarten gegen denselben Datenbestand:

| Regel für „aktive Stufe bekannt“ | ≥40 (E/S) | Rest |
|---|---|---|
| A – wie im Bericht (FDB erlaubt) | **140** (43/97) | 134 &lt;40 |
| B – Sparse oder ATT `lvl` nötig (FDB-only = nicht nav-fertig) | **57** (2/55) | 134 &lt;40 + **83** stufentechnisch nur FDB (≥40) + 9 nur FDB (&lt;40) |
| C – nur Sparse | **1** unter den früheren ≥40-Treffern mit Multi-Confirm | praktisch unbrauchbar für die Idee |

**41 von 43** „≥40-Epics“ sind `derived_single` (nur FDB).  
Ohne ForeverDB-Research bricht die epische Hälfte der gemeinsamen Idee datenseitig zusammen.

Das ist kein Rechenfehler – aber die Formulierung **„0 ungeklärt“** verschleiert, dass die Stufe für die meisten Lila-Stücke **nicht client-Sparse- und oft nicht ATT-belegt** ist. Auftragskonform wäre klarer:

- bestätigt / abgeleitet mehrfach / **nur Research** / ungeklärt  

statt einer einzigen „ungeklärt = 0“-Zeile.

### 3.2 Kategorie heißt BoE – Bindung ist fast ungeklärt

Gemeinsame Idee und Modulname setzen **BoE** voraus. Fakt ≥40:

- BoE Sparse-bestätigt: **1**  
- Bindung ungeklärt: **139**  
- BoP Sparse: **0**  

Weltbeute-Herkunft (AtlasLoot/ATT WorldDrops) bleibt ein **Herkunfts**-Argument, kein Bindungsbeleg.  
Die Idee „BoE-Weltbeute 40+“ ist navigationsseitig ok, **datenethisch** aber nur mit Status „Bindung überwiegend ungeklärt“ ehrlich.

### 3.3 Sortierung nach RequiredLevel vs. Offline-Quellen

Die Idee sortiert Listen nach RequiredLevel. Offline kamen 83 ≥40-Stufen nur aus FDB.  
Ingame liefert der Client-Tooltip die echte Stufe – **Abweichungsrisiko** genau bei den FDB-only-IDs. Das im Ergänzungsbericht nur am Rande (UI zeigt Stufe nicht in der Zeile), nicht als Sortier-/Cutoff-Risiko.

### 3.4 Ausrüstung 52

Die Empfehlung „Split optional“ bleibt gültig. Validierung ändert nichts: für die gemeinsame flache Idee **kein Blocker**, für Scanner mit Rüstungsart-Fokus eher Komfort-Split später.

---

## 4. Abgleich Idee ↔ Empfehlung

| Baustein der Idee | Datenlage | Validierung |
|---|---|---|
| Episch + Selten | 274 Ausgang | OK |
| ≥ Stufe 40 | 140 bei FDB-zulässig | OK für Grobzuschnitt; **Vertrauensvorbehalt** bei 83 |
| AtlasLoot-5 flach | 29/23/18/18/52 | OK |
| Sortierung nach Stufe | Quellen gemischt | OK nur mit akzeptiertem FDB/ATT; Runtime-Check offen |
| Farbe statt Qualitäts-Nav | 43 Lila + 97 Blau in 140 | OK |
| Keine Stufenbänder | Mengen klein | OK |
| Label „BoE“ | 1/140 Sparse-BoE | **Idee überzieht den Beleg** |

---

## 5. Validierte Handlungsempfehlung (weiterhin ohne Impl.)

Die gemeinsame Nav-Idee **beibehalten**, aber Entscheidungsvorlage schärfen:

1. **Aktive Zielliste A (wie berichtet):** 140 – wenn ForeverDB-reqLevel als abgeleitete Stufe für den Cutoff akzeptiert wird.  
2. **Konservative Kernliste B:** 57 (2 Episch / 55 Selten) – nur Sparse/ATT-gestützte Stufe; Rest der 83 ≥40-FDB-only als **„Stufe research-only / Nav-Kandidat offen“** führen, nicht als „ungeklärt = 0“ verstecken.  
3. Bindung: parallel **ungeklärt** markieren; Modul nicht als 100 % BoE-verifiziert verkaufen.  
4. Nav unverändert: **Welt → BoE 40+ → fünf Arten**, keine 15er-Bänder.  
5. Vor Umsetzung klären: Reicht Liste A oder soll die erste Auslieferung Liste B + dokumentierte Research-Nachzügler sein?

---

## 6. Was an der eigenen Arbeit bestätigt / korrigiert wird

| Aussage im Stufe-40-Bericht | Validierung |
|---|---|
| 140 / 134 / 0 | Zählung OK; **„0 ungeklärt“ semantisch zu grob** |
| ATT `lvl` = RequiredLevel | An Sparse-Stichprobe OK |
| Keine Quellkonflikte | OK |
| Flache Nav sinnvoll | OK bei 140 |
| BoE größtenteils ungeklärt | OK und für die Idee **zentral** |
| Empfehlung Art-zuerst ohne Bänder | **Bestätigt** |

**Gesamt:** Das Ergebnis **validiert die gemeinsame Navigationsidee mengenmäßig**, unterschätzt aber die **Datenhärte** hinter Stufe und BoE. Für die Entscheidung „umsetzen?“: Nav-Konzept grün, Datenvertrag (A vs. B, Bindungsstatus) noch absprechen.
