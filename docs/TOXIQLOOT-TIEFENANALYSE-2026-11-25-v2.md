# TOXIQLOOT – Tiefenanalyse 2026-11-25 v2

**Auftraggeber:** Divine517  
**Version TOC / Init:** 1.1.2  
**Interface:** 16001  
**Modus:** Analyse + Bericht – **keine** produktiven Code-/Datenänderungen  
**Unterschied zu v1:** Auswertung gegen **Quellenkatalog A1 EN+DE** (zusammengeführt), Regel 10, und erneute lokale Statistik + neue EN/DE-Stichproben.

Regeln: `.cursor/rules/00|10|20-*.mdc`, `docs/TOXIQLOOT-QUELLENKATALOG.md` (A1).  
Rohdaten: `docs/_deep_analysis_stats_20261125_v2.json`, `docs/_deep_analysis_lw_mismatch_20261125_v2.json`  
Vorberichte: `TOXIQLOOT-TIEFENANALYSE-2026-11-25.md`, Beruf-Audit v2 + Architektur-Nachtrag  

---

## 1. Kurzfazit

TOXIQLOOT 1.1.2 ist als Forever-Loot-/Berufs-Browser mit Nav3 **funktional breit**: 178 TOC-Module, 13 Berufe (`*_effects_v1`), Everloot-Drops, Preise v3, Rezeptquellen-Kette, Chatlinks, **82** Herstellbare Sets.

Die Kernschwäche bleibt strukturell:

1. **Split-Trust** – Mid-Nav aus Effects/Spyglass, Badge/Mats aus Classic-first `ProfessionDB`.  
2. **Mindestens 6 LW-Rezepte** in Classic-DB mit `prof=2` (Schmiede) + Metall-Mats – **Wowhead Forever EN+DE** und TheWoWDB zeigen Lederverarbeitung + Leder-Reagenzien.  
3. **~320 Catch-all-Spells** + **397 Effects-Spells ohne ProfessionDB** → wirkt unsortiert / „falsch“.  
4. **Berufsspezialisierungen** (LW/BS Specs) existieren auf Wowhead Forever, sind im Addon aber **weder in ProfessionDB noch in Effects** und damit **nicht in der Mid-Nav**.  
5. **Metadaten veraltet** (`Catalog.lua` 1.1.0 / `*_complete.lua`; `LIMITATIONS.md` „No drop rates“).

**Gesamturteil: `PARTIAL`** – starke lokale Bestandsaufnahme + gezielte externe Forever-Stichproben (EN+DE); kein Vollabgleich aller IDs; keine Ingame-PASS; WebFetch Wowhead oft HTTP 500, Browser ok.

---

## 2. Quellenmatrix

| Quelle | Relevant | Tatsächlich geprüft | Ergebnis |
|---|---|---|---|
| A1 Wowhead Forever **EN** | Ja | **Ja** (Browser) | Specs + spell 16728: Leatherworking, Rugged Leather, Requires LW 300 |
| A1 Wowhead Forever **DE** | Ja | **Ja** (Browser) | DE-Namen bestätigt (s. u.); gleiche IDs |
| A2 Wago / Client | Ja | Teilweise (lokale `ProfessionDB*`, Dateiköpfe; kein neuer CSV) | Forever-Overlay ~882; Konfliktzeilen oft **ohne** Forever-Zeile |
| A3 Everloot | Ja | Ja (~1009 Top-Keys) | Aktiv geladen |
| A4 Spyglass | Ja | Ja (effects_v1, Dungeon fills) | Kategorien aktiv; Catch-alls + EN-Gruppenlabels |
| A5 AtlasLoot | Ja | Ja (Raids/PvP/Collections TOC) | Platzhalter-Raids/Mounts |
| A6 ATT | Ja (Preise) | Indirekt (v3-Attribution) | In Preisen |
| A7 LibProfessionDB | Ja | Indirekt (RecipeSources `isBorrowed`) | Classic-Leak-Risiko |
| A8 Tradebook | Ja | Indirekt | Quellen/Preise |
| A9 Ingame | Ja | **Nein** | Offline |
| B1 TheWoWDB | Ja | **Ja** (spell 16728) | Taught by Leatherworking; Leder-Reagenzien; Build 1.60.1.70532 (Seite nennt auch „Used by Blacksmithing“ – widersprüchlich; Wowhead EN+DE klarer) |

### Besuchte Wowhead-Forever-URLs (Browser, 2026-11-25)

| Sprache | URL | Befund (kurz) |
|---|---|---|
| EN | https://www.wowhead.com/forever/spell=10656 | Dragonscale Leatherworking |
| DE | https://www.wowhead.com/forever/de/spell=10656 | **Drachenlederverarbeitung** |
| DE | https://www.wowhead.com/forever/de/spell=10658 | **Elementarlederverarbeitung** |
| DE | https://www.wowhead.com/forever/de/spell=9788 | **Rüstungsschmied** |
| EN | https://www.wowhead.com/forever/spell=16728 | Leatherworking; Rugged Leather; Requires Leatherworking (300) |
| DE | https://www.wowhead.com/forever/de/spell=16728 | **Helm des großen Häuptlings**; Lederverarbeitung; Unverwüstliches Leder; Benötigt Lederverarbeitung (300) |

**TheWoWDB:** https://thewowdb.com/wow-forever/spell/16728 – Create Item 12636; Reagents Rugged Leather / Enchanted Leather / …; taught by Leatherworking.

Kein Massenscraping. WebFetch Wowhead → typisch HTTP 500; Prüfung über Browser.

---

## 3. Produktstand (lokal 1.1.2)

| Bereich | Stand |
|---|---|
| UI | nur `UI/Main-nav3-dyn.lua` |
| Tree-Mid-Nav | `crafting` \| `dungeons` \| `raids` |
| Crafting-UI | 13× `*_effects_v1.lua` (Spyglass) |
| Spell-DB | Classic `P[]` **2050**, Forever `F[]` **882** |
| Lookup | `GetProfessionSpell`: Classic **zuerst**, Forever nur Fallback (`Services/Profession.lua`) |
| Sets | `CraftableSets_v1` **82** Sets, **575** Spell/Item-Paare; Sammlungen + Beruf-Injection |
| Dungeons | 34 TOC `*_spyglass_v3.fill.lua`; ~112 weitere Dateien auf Disk **nicht** geladen |
| Raids | 7 confirmed mit Items; **3 incomplete** (0 Items): Hyjal, Barrow, OnyxiaNew |
| Drops | Everloot aktiv (`LIMITATIONS.md` dazu **falsch**) |
| Preise | `VendorBuyPrices_v3` **1832** Einträge |
| GitHub vs lokal | öffentlich zuletzt 1.1.0-Lage; lokal Funktionsstand 1.1.2 |

### PROF-ID-Mapping (UI-Badge)

| prof | DE-Name (`Profession.lua`) |
|---:|---|
| 2 | Schmiedekunst |
| 3 | Lederverarbeitung |

---

## 4. Berufe – Befund mit EN+DE

### 4.1 Zahlen (frisch, lokal)

| Metrik | Wert |
|---|---:|
| Effects-Rezeptzeilen | 2533 |
| Effects unique Spells | 2526 |
| Effects unique Items | 2067 |
| Classic DB Spells | 2050 |
| Forever DB Spells | 882 |
| Effects ohne jede ProfessionDB-Zeile | **397** |
| Catch-all-Spells | **320** |
| Classic↔Forever `prof`-Konflikte (beide vorhanden) | **0** |
| LW Effects mit Classic `prof≠3` | **6** |

Catch-alls nach Beruf (Spell-Zeilen): LW 81, BS 75, Tailoring 54, Engineering 39, Enchanting 37, Alchemy 23, Cooking 10, Mining 1.

Effects-Zeilen je Datei (Auszug): LW 593, BS 512, Tailoring 471, Engineering 275, Enchanting 262, Alchemy 202; Gathering Fishing/Herbalism/Skinning je **3**.

### 4.2 Die 6 Split-Trust-Fälle (LW Mid-Nav, Classic sagt Schmiede)

| spellId | itemId | Effects | ProfessionDB Classic | Wowhead Forever EN+DE |
|---:|---:|---|---|---|
| 16650 | 12624 | Leder | `prof=2`, Metall-Mats | (Prior/TheWoWDB: LW + Leder) |
| 16661 | 12632 | Leder | `prof=2`, Metall | Stichprobe Prior |
| **16728** | **12636** | Leder | `prof=2`, Thorium-Zeile | **EN+DE: Lederverarbeitung**, Unverwüstliches Leder / Rugged Leather, Skill 300 |
| 16746 | 12641 | Leder | `prof=2`, Metall | Prior-Audit |
| 23628 | 19043 | Leder | `prof=2`, Metall | Prior: LW |
| 23629 | 19048 | Leder | `prof=2`, Metall | Prior-Audit |

**Keine Forever-Zeile** für 16728 in `ProfessionDB_Forever.lua` → Classic-first liefert die **falsche** Zeile dauerhaft.

**Schluss:** Mid-Nav-Leder ist für diese Stichprobe forever-plausibel. Der sichtbare „Schmiedekunst“-Badge / Metall-Mats ist ein **DB-/Lookup-Fehler**, kein Beweis für falsche Effects-Platzierung.

### 4.3 Spezialisierungen (Wowhead Forever DE) – Addon-Lücke

| spellId | DE (Wowhead Forever) | EN | In Effects? | In ProfessionDB? | Mid-Nav Spec-Tier? |
|---:|---|---|---|---|---|
| 10656 | Drachenlederverarbeitung | Dragonscale Leatherworking | Nein | Nein | Nein |
| 10658 | Elementarlederverarbeitung | Elemental Leatherworking | Nein | Nein | Nein |
| 10660 | Stammeslederverarbeitung (Katalog A1) | Tribal Leatherworking | Nein | Nein | Nein |
| 9788 | Rüstungsschmied | Armorsmith | Nein | Nein | Nein |
| 9787 | (Waffenschmied, erwartet) | Weaponsmith | Nein | Nein | Nein |

BS Mid-Nav gruppiert nach Slot/Waffentyp (EN-Spyglass-Labels) + Catch-alls – **ohne** Spec-Hierarchie Rüstungsschmied / Waffenschmied / Waffenmeister. LW ähnlich ohne Drachen-/Elementar-/Stammes-Tier.

Das deckt die frühere UX-Empfehlung (kollabierbare Spec-Ebenen mit DE-Namen) als **weiterhin offen** ab – jetzt mit A1-DE-Belegen.

### 4.4 Weitere Berufsrisiken

- Classic-first Lookup ohne Forever-Override bei Konflikt → systematisch.  
- Catch-alls „Wirkung unbekannt“ / „Weitere Rezepte…“ dominieren Wahrnehmung.  
- Viele BS/LW-Gruppenlabels noch **Englisch** (Spyglass), während Spec-DE-Namen klar existieren.  
- RecipeSources: `isBorrowed` / Vanilla-Texte können Forever-Fundorte verwischen.  
- Generator-Risiko historisch: SkillLine-Filter wirkungslos → Catch-all-Inflation.

---

## 5. Loot / Instanzen / Preise / Sammlungen

| Thema | Befund | Belegstufe |
|---|---|---|
| Dungeons | 34 fills geladen; Disk-Sprawl 146 Dateien | Spyglass / forever_client |
| Raids | 7 befüllt; 3 Forever-Platzhalter leer | incomplete |
| Boss↔NPC | Everloot + Spyglass-Kandidaten; Encounter≠NPC beachten | forever_observed / candidates |
| Drop% | Everloot aktiv; Samplegröße beachten | forever_observed |
| Preise | v3 + Händlernachweis | forever_client + community |
| PvP | Overwrite-Kette `→_complete`; Mounts/Insignia oft leer incomplete | gemischt |
| Sets | 82 CraftableSets dual (Sammlungen + Beruf) | lokal bestätigt |
| Fraktionen | 9 Module + FactionTags | lokal |

Keine neue Vollprüfung aller Boss-NPC-IDs in dieser Session.

---

## 6. UX / „fühlt sich falsch an“

| Symptom | Ursache |
|---|---|
| Beruf vertauscht / falsches Badge | Split-Trust + Classic `prof=2` bei LW-Rezepten |
| Falsche Mats | Classic-DB-Reagenzien (Metall) vs Forever (Leder) |
| Chaos-Gruppen | ~320 Catch-alls |
| Keine Specs in Mid-Nav | Spec-Spells nirgends modelliert |
| EN-Gruppen unter DE-UI | Spyglass-Kategorienamen nicht lokalisiert |
| Dünne Gathering-Berufe | je 3 Camping-Zeilen, 0 DB |
| Docs lügen | Catalog 1.1.0/`complete`; LIMITATIONS ohne Drops |

---

## 7. Metadaten- und Repo-Hygiene

| Anspruch | Realität 1.1.2 |
|---|---|
| `Catalog.lua` version 1.1.0, Crafting `*_complete.lua` | TOC 1.1.2, nur `*_effects_v1` + CraftableSets |
| `LIMITATIONS.md` „No drop rates shipped“ | Everloot + DropRates geladen; TOC Attribution |
| `README` Version 1.1.0 | lokal 1.1.2 |
| `BuyPrice.lua` Header v1 | TOC lädt v3 |
| Backup-Ordner `_backup_*` | sehr groß (nicht TOC) – Arbeitsbaum unübersichtlich |

---

## 8. Was sich seit Analyse v1 geändert hat (Prozess)

- Quellenkatalog A1 und Regel 10 = **eine Wahrheit EN+DE**.  
- Regel 11 / A1-DE-Nachtrag nur noch Redirects.  
- Diese v2-Analyse hat **DE-Seiten parallel** besucht und DE-Namen dokumentiert (nicht geschätzt).  
- Frische Stats bestätigen Größenordnungen (320 Catch-alls, 6 LW↔DB-Mismatches, Specs fehlen weiterhin).  
- Produktcode unverändert gegenüber dem Auftrag (nur Analyseartefakte unter `docs/` + `tools/`).

---

## 9. Priorisierte Empfehlungen (kein Umsetzungsauftrag)

1. **P0 – ProfessionDB Forever-Korrektur** für die 6 Spells (mind. 16728): `prof=3` + Forever-Mats; optional Lookup-Policy „Forever vor Classic“ bei vorhandener F-Zeile.  
2. **P0 – UI-Konsistenz:** Badge/Mats an Entry-Beruf koppeln oder DB zuerst heilen – Effects nicht „zurückbauen“.  
3. **P1 – Spec-Tier Mid-Nav (LW/BS)** mit DE-Namen aus Wowhead Forever DE (Drachen-/Elementar-/Stammeslederverarbeitung; Rüstungsschmied/Waffenschmied).  
4. **P1 – Catch-alls** reduzieren / ehrlich labeln; Spyglass-Generator-Filter reparieren.  
5. **P1 – 397 DB-Lücken** in Forever-Overlay nachziehen.  
6. **P2 – Metadaten:** Catalog, LIMITATIONS, README an 1.1.2 anpassen.  
7. **P2 – Ingame-Checkliste:** die 6 Konfliktrezepte (Badge+Mats); ein Spec-Fehlen; eine Catch-all-Gruppe; Everloot-Zeile; ein CraftableSet.  
8. **Release:** 1.1.2 erst nach Ingame + Daten-Fixes, nicht nur Docs.

---

## 10. Was diese Analyse nicht ist

- Kein PASS über alle Item-/Spell-IDs.  
- Keine Ingame-Verifikation.  
- Keine Freigabe zum Daten-Rewrite.  
- Kein Ersatz für vollständigen Wago-Rebuild.  
- CodeRabbit nicht verwendet.

---

## 11. Gesamturteil

| Dimension | Urteil |
|---|---|
| Architektur / Nav3 | belastbar |
| Feature-Stand lokal 1.1.2 | reich vs. öffentliches 1.1.0 |
| Beruf DB ↔ UI | **kritisch** (Classic-first + falsche Zeilen) |
| Specs vs Wowhead Forever DE | **Lücke** (nicht modelliert) |
| Externe Stichprobe EN+DE | stützt LW-Platzierung; widerlegt Metall-Mats in Classic-DB |
| Drop/Preis-Pipelines | vorhanden |
| Dokumentation | teilweise veraltet |
| Quellenprozess | A1 EN+DE jetzt als Pflicht verankert |
| **Gesamt** | **PARTIAL** |

---

*Ende Bericht v2. Statistik: `docs/_deep_analysis_stats_20261125_v2.json`. Mismatch-Liste: `docs/_deep_analysis_lw_mismatch_20261125_v2.json`.*
