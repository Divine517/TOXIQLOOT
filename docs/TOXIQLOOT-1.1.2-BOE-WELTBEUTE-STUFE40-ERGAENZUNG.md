# TOXIQLOOT 1.1.2 – BoE-Weltbeute ab Stufe 40 (Ergänzungsbericht)

**Auftraggeber:** Divine517  
**Modus:** Datenanalyse + kurze Nav-Empfehlung – **keine Implementierung**  
**Datum:** 2026-11-27  
**Ausgangsmenge:** 274 (53 Episch + 221 Selten) aus `Data/World/BoEWeltbeute.lua`  
**Rohdaten:** `docs/_boe_stufe40_analyse_2026_11_27.json`, `docs/_boe_stufe40_rows_2026_11_27.json`

---

## 1. Stufenlage (RequiredLevel)

Maß: erforderliche Charakterstufe zum Anlegen. ItemLevel / Gegnerstufe wurden **nicht** als RequiredLevel verwendet.

| Klasse | Gesamt | Episch | Selten |
|---|---:|---:|---:|
| **RequiredLevel ≥ 40** | **140** | **43** | **97** |
| **RequiredLevel &lt; 40** | **134** | **10** | **124** |
| **Ungeklärt / widersprüchlich** | **0** | **0** | **0** |

Unter den 53 AtlasLoot-Weltepics liegen **10** nachweislich unter 40 (u. a. 867, 868, 869, 870, 873, 1204, 1980, 1981, 1982, 2825). Die Annahme „epische Weltbeute erst ab 40“ ist damit **widerlegt**.

Keine ID wurde wegen fehlender Stufe stillschweigend verworfen; bei dieser Ausgangsmenge blieb nach Quellabgleich **kein** Stufen-Rest ungeklärt.

---

## 2. Stufenquellen und Zuverlässigkeit

| Quelle | Feld | Treffer in den 274 | Rolle |
|---|---|---:|---|
| Wago ItemSparse 1.60.1.71037 | `RequiredLevel` | **7** | Primärbeleg Client, wenn Zeile existiert |
| ATT Forever ItemDB | `lvl` | **182** | Erforderliche Stufe (nicht ItemLevel) |
| ForeverDB Research `D.item` | 3. Wert = reqLevel (4. = itemLevel) | **274** | Research-Abgleich; kein Addon-Import |
| AtlasLoot Classic Forever WorldEpics | — | **0** Stufenwerte | Nur Item-IDs / Gruppen, keine RequiredLevel |
| Wago Item 71037 | Class / Subclass / Inv | **274** | Nur Slot-/Art-Zuordnung |

**Feldnachweis `att_lvl` = RequiredLevel:** Bei allen **7** IDs mit Sparse **und** ATT `lvl` gilt `lvl == Sparse.RequiredLevel` und **nie** `lvl == Sparse.ItemLevel`.  
**Quellkongruenz RequiredLevel:** Sparse↔ATT 7/7, Sparse↔FDB 7/7, ATT↔FDB 182/182, **0 Konflikte**.

### Vertrauensstufen der ≥40-Menge (140)

| Einstufung | Bedeutung | Anzahl |
|---|---|---:|
| `confirmed_multi` | Sparse + mind. eine weitere Quelle, gleich | 1 |
| `derived_agree` | ATT `lvl` + FDB reqLevel gleich, kein Sparse | 56 |
| `derived_single` | nur FDB reqLevel (kein ATT `lvl`, kein Sparse) | 83 |
| Sparse allein unter ≥40 | — | 0 weitere |

**Lesart:** Stufe ≥40 ist für alle 140 belegbar, aber nur **1** ID clientseitig per Sparse doppelt gestützt. **83** hängen allein an ForeverDB-Research-reqLevel (plausibel, weil konfliktfrei zu ATT wo überlappend) – das ist **abgeleitet**, nicht client-Sparse-„confirmed“.

---

## 3. Bindung (BoE) und Weltbeute-Herkunft

### Bindung in der ≥40-Menge (140)

| Status | Anzahl | Bemerkung |
|---|---:|---|
| BoE per Sparse (`Bonding=2`) bestätigt | **1** | Item **810** |
| BoP per Sparse bestätigt | **0** | — |
| Bindung **ungeklärt** (kein Sparse-Bonding, kein belastbares ATT-`b=2`) | **139** | Fehlende Bindung ≠ bestätigtes BoE |

Unter allen 274 gibt es nur **7** Sparse-BoE-Treffer insgesamt; sechs davon liegen **unter** Stufe 40 bzw. außerhalb der ≥40-Empfehlungsmenge.

### Weltbeute-Herkunft

Alle 274 stammen bereits aus dem BoE-Weltbeute-Modul (AtlasLoot WorldEpics und/oder ATT Forever WorldDrops). Das ist **Herkunftsbeleg für die Kandidatenliste**, ersetzt aber **nicht** die Bindungsprüfung.

**Empfehlung Datenpolitik:** ≥40-Navigation nur aus den 140 Stufen-Treffern speisen; Bindung 139× ungeklärt **offen dokumentieren**, nicht still als BoE verbuchen und nicht still löschen.

---

## 4. AtlasLoot-Fünf – nur RequiredLevel ≥ 40

Vorläufige Zuordnung über Client `ClassID` / `SubclassID` / `InventoryType` (Wago Item). Rand: keine `rand_waffe` / `rand_sonst` in der ≥40-Menge.

| Gruppe | Gesamt | Episch | Selten |
|---|---:|---:|---:|
| Einhandwaffen | 29 | 11 | 18 |
| Zweihandwaffen | 23 | 8 | 15 |
| Distanzwaffen & Schilde | 18 | 6 | 12 |
| Schmuck, Finger & Hals | 18 | 8 | 10 |
| **Ausrüstung** | **52** | 10 | 42 |
| **Summe** | **140** | **43** | **97** |

**Ausrüstung intern (52):** Stoff 9, Leder 11, Kette 11, Platte 15, Umhang 4, sonst. Subclass0 2.  
**Bewertung:** 52 ist die größte Gruppe, aber mit Sortierung nach RequiredLevel und Qualitätsfarbe noch **spielbar**. Ein Split Stoff/Leder/Kette/Platte/Umhang wäre Komfort, kein Muss. Klassifikation der 140 ohne uneindeutige Restkategorie.

---

## 5. Navigation – kurze Spielerempfehlung

Bevorzugter Ansatz: **Welt → BoE-Weltbeute (Stufe 40+) → fünf AtlasLoot-Arten**, Liste nach RequiredLevel, Lila/Blau über Farbe.

| Frage | Antwort anhand 140 Items |
|---|---|
| Flache Nav sinnvoll? | **Ja.** Ø ~28 Items/Gruppe; Maximum Ausrüstung 52. |
| Noch Stufenbereiche nötig? | **Nein.** Verteilung 40–60 relativ gleichmäßig; Farbe + Sortierung reichen. |
| Ausrüstung weiter teilen? | **Optional**, nicht erforderlich für den ersten Wurf. |
| Fundgeschwindigkeit | **Hoch:** 2 Klicks bis Liste, dann Scrollen nach Stufe. |
| Ist RequiredLevel in der UI sichtbar? | **Schwach.** Zeile zeigt Icon, Qualitätsname, Gruppenname, oft Drop „Unbekannt“ – **keine** Stufenanzeige in der Zeile; Stufe nur im Client-Tooltip. Für „nach Stufe sortiert“ sollte die Sortierung stimmen; sichtbare Stufe in der Zeile wäre UX-Plus, aber **kein** Muss für diese Entscheidung und **keine** Impl. hier. |

**Abschließende Empfehlung:** Aktive BoE-Nav auf die **140** mit belegtem RequiredLevel ≥ 40 und Qualität 3/4 zuschneiden; Struktur **Art-zuerst (AtlasLoot-5)** ohne 15er-Bänder. Die **134** &lt;40 und die **2310** Grünen aus der aktiven BoE-Nav nehmen. Die **139** ungeklärten Bindungen in der ≥40-Menge separat führen (Bericht/Status), bis Sparse oder eine zulässige Zweitquelle BoE bestätigt – nicht als stillschweigend bestätigt behandeln.

---

## 6. Grenzen dieses Schritts

Nur statische Auswertung vorhandener Dateien. Keine Lua-Änderungen, keine neuen Testprogramme im Addon, kein Ingame, kein Commit/Push/Release, keine Lokalisierung.  
Umsetzung erst nach gemeinsamer Entscheidung.
