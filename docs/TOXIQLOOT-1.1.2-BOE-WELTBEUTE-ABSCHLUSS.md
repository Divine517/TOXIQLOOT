# TOXIQLOOT 1.1.2 – BoE-Weltbeute Abschlussbericht

**Auftraggeber:** Divine517  
**Koordination:** Cursor Auto  
**Datum:** 2026-11-26  
**Addon-Stand:** lokal 1.1.2 · Interface 16001  
**Ingame-Abnahme durch Divine517:** **OFFEN**

---

## Kurzfassung

Unter der Hauptkategorie **Welt** gibt es neben den unveränderten **Weltbossen** (62 Unique-IDs) eine neue, eigenständige Navigation **BoE-Weltbeute** mit **2584** bestätigten Ausrüstungsgegenständen (Episch / Selten / Ungewöhnlich), unterteilt in **59** Untergruppen nach Qualität, Ausrüstungstyp und – bei Ungewöhnlich – Stufenband.

---

## Pflichtkennzahlen

| Kennzahl | Wert |
|---|---:|
| BoE-Weltbeutegegenstände (unique, übernommen) | **2584** |
| davon Episch | **53** |
| davon Selten | **221** |
| davon Ungewöhnlich | **2310** |
| Übernommene Item-IDs (Vorkommen = unique) | **2584** |
| Untergruppen | **59** |
| Nicht bestätigte / abgelehnte Kandidaten | **485** |
| Weltboss-Unique-IDs nachher | **62** (unverändert) |
| Überlappung BoE ∩ Weltbosse | **0** |
| Interne Duplikate in BoE | **0** |
| AtlasLoot-WorldEpics in BoE enthalten | **53 / 53** |

### Ablehnungsgründe (485)

| Grund | Anzahl |
|---|---:|
| Qualität nicht Ungewöhnlich/Selten/Episch (weiß/grau/ohne belegte Q 2–4) | 483 |
| Explizit BoP in ItemSparse (`Bonding=1`) | 1 |
| Kein ausrüstbarer Waffen-/Rüstungs-Class | 1 |

Unbestätigte IDs: `docs/_boe_weltbeute_rejected_2026_11_26.json` (nicht stillschweigend übernommen).

---

## Geprüfte Quellen (tatsächlich genutzt)

| Quelle | Rolle |
|---|---|
| **AtlasLoot Classic Forever** `WorldEpics` (GPLv2) | Vollständige epische BoE-Weltbeute (53 IDs) |
| **AllTheThings Forever** `world drops__world drops.lua` (MIT) | Weltbeute-Ausrüstungskatalog (Stoff/Leder/Kette/Platte/Waffen/Schilde/Schmuck) |
| **ATT ItemDB-Export** (MIT) | Qualität / Ausrüstbarkeit, soweit vorhanden |
| **Wago Forever Item** `1.60.1.71037` | Client-Existenz, ClassID, Subclass, InventoryType |
| **Wago Forever ItemSparse** `1.60.1.71037` | Bonding/Qualität/RequiredLevel, soweit Zeile vorhanden |
| **ForeverDB item** (nur Research-Qualität) | Qualitätszahl, wenn Sparse + ItemDB fehlen; **kein** ForeverDB-Datenimport ins Addon |
| **TOXIQLOOT WorldBosses.lua** | Ausschlussliste / Integritätscheck |
| **TOXIQLOOT WorldEpics.lua** | Abgleich der 53 AtlasLoot-Epics |

**Nicht** als Import genutzt (Katalog/Lizenz): ForeverDB-Welt-Tabelle als Datenquelle, Wowhead-Massenabruf, Raid-Beute.

**Bindungsregel:** Fehlende Sparse-Bindung ≠ „kein BoE“. Explizites `Bonding=1` → Ausschluss. Runtime-Tooltip zeigt die Client-Bindung.

---

## Navigation / Kategorien

Hauptkategorie **Welt**:

1. **Weltbosse** (`WorldBosses`, `level = { 1 }`) – unveränderte Bossgruppen  
2. **BoE-Weltbeute** (`BoEWeltbeute`, `level = { 2 }`) – neu

Untergruppen (Beispiele):

- Episch · Einhandwaffen / Zweihandwaffen / Distanzwaffen / Schilde / Hals / Finger / Schmuckstücke / Stoff / Leder / Kette / Platte / Umhänge  
- Selten · … (nach Ausrüstungstyp)  
- Ungewöhnlich · … · 1–20 / 21–40 / 41–60  

Nav3: Kategorie `world` ist in der Mid-Tree-Expansion aktiv (`Main-nav3-dyn.lua`, `Main-nav3-expand.lua`), analog Instanzen.

**Sammlungen / Weltepics:** `Data/Collections/WorldEpics.lua` bleibt auf der Platte als AtlasLoot-Referenz, ist in beiden TOC-Dateien **auskommentiert**, damit Suche/Favoriten keine Doppel-Einträge aus Sammlungen + Welt erzeugen.

---

## Geschützte Bereiche (nicht angefasst bzw. geprüft)

| Bereich | Status |
|---|---|
| Herstellbare Sets – Variante A / 82 Sets / 575 Teile | unberührt (`CraftableSets` vorhanden) |
| Berufsstruktur / Spezialisierungen | unberührt |
| Dungeon-Beutelisten | unberührt |
| PvP / Fraktionen | unberührt |
| Suche / Favoriten (Code) | unberührt; profitieren von Registry-Einträgen |
| Qualitätsfarben / Tooltips | bestehende Itemzeilen-UI; Offline: IDs + Qualität gruppiert |
| Materialien / Rezepte / Händlerpreise / Dropchancen | unberührt |
| Weltboss-Gegenstände | **62 Unique erhalten**, 0 Verlust, 0 BoE-Übernahme |

---

## Offline-Prüfung

Skript: `tools/smoke_boe_weltbeute_1_1_2.py` → **29 PASS / 0 FAIL**

Zusatz: `tools/_qa_boe_weltbeute_client_2026_11_26.py`

- Alle 2584 IDs in Client-`Item_1.60.1.71037`  
- 0 explizite Sparse-BoP in der übernommenen Menge  
- Sparse deckt nur einen Teil der IDs ab (bekannt unvollständig); fehlende Sparse-Zeile wurde nicht als Ungültigkeit gewertet  

**Qualitätsfarben, Tooltips, Nav:** Offline strukturell OK (Registry-Entry, Gruppen, TOC, Nav3-Tree). Visuelle Ingame-Prüfung durch Divine517 steht aus.

---

## Geänderte / neue Dateien

| Datei | Aktion |
|---|---|
| `Data/World/BoEWeltbeute.lua` | **neu** |
| `tools/build_boe_weltbeute_v1_2026_11_26.py` | **neu** (Generator) |
| `tools/smoke_boe_weltbeute_1_1_2.py` | **neu** |
| `tools/_qa_boe_weltbeute_client_2026_11_26.py` | **neu** |
| `docs/_boe_weltbeute_build_2026_11_26.json` | **neu** |
| `docs/_boe_weltbeute_rejected_2026_11_26.json` | **neu** |
| `TOXIQLOOT.toc` / `TOXIQLOOT_Forever.toc` | BoE geladen; WorldEpics auskommentiert |
| `UI/Main-nav3-dyn.lua` / `UI/Main-nav3-expand.lua` | `world` in Tree-Expansion |
| `Data/World/WorldBosses.lua` | nur `level = { 1 }` für Nav-Reihenfolge; **keine Item-Änderung** |

---

## Grenzen dieses Auftrags

- Keine allgemeine EN→DE-Lokalisierung  
- Keine erfundenen Fundorte / Dropchancen in der UI  
- Kein CodeRabbit, kein Commit, kein Push, kein GitHub-Release  
- Ingame-Abnahme: **offen**

---

## Build-Repro

```text
python tools/build_boe_weltbeute_v1_2026_11_26.py
python tools/smoke_boe_weltbeute_1_1_2.py
```
