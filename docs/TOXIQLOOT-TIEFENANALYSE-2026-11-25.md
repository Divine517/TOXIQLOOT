# TOXIQLOOT – Tiefenanalyse 2026-11-25

**Auftraggeber:** Divine517  
**Koordinator:** Cursor Auto  
**Version im TOC:** 1.1.2 (lokal; GitHub-Release öffentlich weiterhin 1.1.0)  
**Interface:** 16001  
**Modus:** Analyse + Bericht – **keine** produktiven Code-/Datenänderungen  

Regeln beachtet: `.cursor/rules/00|10|20-*.mdc`, `docs/TOXIQLOOT-QUELLENKATALOG.md`, Prüfprotokoll-Matrix unten.

Rohstatistik: `docs/_deep_analysis_stats_20261125.json`  
Vorarbeit Beruf: `docs/TOXIQLOOT-BERUF-ITEM-ZUORDNUNG-AUDIT-2026-11-25-v2.md` + Architektur-Nachtrag  

---

## 1. Kurzfazit

TOXIQLOOT ist als **eigenständiges Forever-Loot-/Berufs-Addon** mit Nav3 funktional weit: 178 TOC-Dateien, 13 Berufe (`*_effects_v1`), Everloot-Drops, Preise v3, Rezeptquellen, Chatlinks, Herstellbare Sets (82).

Die größte strukturelle Schwäche ist **nicht** „alles falsch verdrahtet“, sondern:

1. **Zwei Wahrheiten** – UI-Beruf (Effects/Spyglass) vs. `ProfessionDB.prof` / Mats (Classic-first).  
2. **ProfessionDB Classic-Zeilen**, die gegen **Wowhead Forever** und TheWoWDB bei Stichproben **falschen Beruf und falsche Reagenzien** tragen.  
3. **~320 Catch-all-Rezepte** („Wirkung unbekannt“ / „Weitere Rezepte…“) + **398 Effects-Spells ohne ProfessionDB** → wirkt chaotisch und „falsch zugeordnet“.  
4. **Metadaten veraltet** (`Data/Catalog.lua` spricht noch von `*_complete.lua` / Version 1.1.0).  
5. Öffentliche Release-Lage (1.1.0) ≠ lokaler Funktionsstand (1.1.2).

Gesamturteil dieser Analyse: **`PARTIAL`** – starke lokale Bestandsaufnahme + externe Stichproben; kein vollständiger Forever-Vollabgleich aller IDs; Wowhead-API-Fetch 500, Browser-Zugriff ok.

---

## 2. Quellenmatrix (Pflicht)

| Quelle | Relevant | Tatsächlich geprüft | Ergebnis |
|---|---|---|---|
| A1 Wowhead Forever | Ja | **Ja** (Browser; WebFetch HTTP 500) | Stichproben: spell/item 12636/16728, item 19043 – Beruf **Leatherworking**, LW-Reagenzien |
| A2 Wago/Client | Ja | Teilweise (lokale `ProfessionDB*` / Dateiköpfe; kein neuer CSV-Download) | Forever-Overlay vorhanden; Classic-P-Zeilen problematisch |
| A3 Everloot | Ja (Drops) | Ja (Datei vorhanden, ~1009 Top-Keys, ~495 KB) | Aktiv geladen; Aussagekraft abhängig von Stichprobe |
| A4 Spyglass | Ja | Ja (effects_v1 + lokale Pfade) | Kategorien aktiv; Catch-alls + SkillLine-Filter-Lücke im Generator |
| A5 AtlasLoot | Ja | Ja (TOC-Datenmodule / LIMITATIONS) | Basislisten; Platzhalter-Raids |
| A6 ATT | Ja (Preise) | Indirekt (VendorBuyPrices_v3 Attribution) | In Preisen genutzt |
| A7 LibProfessionDB | Ja | Indirekt (RecipeSource*-Pipeline) | Classic/Borrowed-Risiko |
| A8 Tradebook | Ja | Indirekt (lokaler Bestand / Attribution) | Quellen/Namen/Preise |
| A9 Ingame | Ja | **Nein** in dieser Session | Offline/Browser only → keine Ingame-PASS |
| B1 TheWoWDB | Ja (Gegenprobe) | **Ja** | item 12636, 12624, 15062, 19043 – Forever-Client 1.60.1.70532 |

**Besuchte Wowhead-Forever-URLs (Browser, 2026-11-25):**

- https://www.wowhead.com/forever/item=12636/helm-of-the-great-chief  
- https://www.wowhead.com/forever/spell=16728/helm-of-the-great-chief  
- https://www.wowhead.com/forever/item=19043/heavy-timbermaw-belt  

**TheWoWDB:**

- https://thewowdb.com/wow-forever/item/12636  
- https://thewowdb.com/wow-forever/item/12624  
- https://thewowdb.com/wow-forever/item/15062  
- https://thewowdb.com/wow-forever/item/19043  

**Zugriffshürde:** `WebFetch` auf wowhead.com/forever → HTTP **500**. Prüfung über Cursor-Browser erfolgreich. Kein Massenscraping.

---

## 3. Produkt- und Architekturstand

| Bereich | Stand |
|---|---|
| UI | `UI/Main-nav3-dyn.lua` aktiv |
| Kategorien | Instanzen 34, Raids 10, Berufe 13, Fraktionen 9, PvP-Module 22 (TOC), Sammlungen 27, Welt 1 |
| Crafting-UI | nur `*_effects_v1.lua` (Spyglass SpellEffect) |
| Spell-DB | `ProfessionDB.lua` (~2050 P[]) + `ProfessionDB_Forever.lua` (~882 F[]) |
| Lookup | `GetProfessionSpell`: **Classic zuerst**, Forever nur Fallback → problematisch bei Konflikt |
| Sets | `CraftableSets_v1` 82 Sets; Sammlungen + Beruf-Injection |
| Drops | Everloot geladen (LIMITATIONS.md „No drop rates“ ist **veraltet**) |
| Preise | VendorBuyPrices_v3 |
| GitHub | Release v1.1.0; lokal viele ungecommittene 1.1.2-Änderungen |

### Split-Trust (bereits dokumentiert)

- **Nav-Liste:** `entry.id` aus Effects.  
- **Skill-/Berufsbadge:** `ProfessionDB.prof`.  
Folge: Bei DB-Falsch-`prof` zeigt die UI unter Leder den Badge „Schmiedekunst …“.

---

## 4. Berufe – Tiefenbefund (mit externer Korrektur)

### 4.1 Zahlen (lokal)

| Metrik | Wert |
|---|---:|
| Effects-Rezeptzeilen | 2533 |
| UI-Craft-Items | 2231 |
| DB-Craft-Items | 2071 |
| Effects ohne ProfessionDB | 398 Zeilen / 161 Items |
| Catch-all-Spells (unbekannt+weitere) | **320** |
| Spells in mehreren Entries | 7 |
| Items in mehreren Entries | 15 |

Catch-alls (Auswahl): LW unbekannt 79, BS 72, Tailoring 50, Engineering 29, Enchanting 22, Alchemy 21.

### 4.2 Früherer Audit vs. Wowhead Forever (wichtig)

Der Repo-Audit v2 markierte 6 Spells unter LW als „falsch“, weil `ProfessionDB.prof = 2` (Schmiede).

**Externe Forever-Stichprobe widerlegt diese Interpretation für den Kernfall:**

| ID | TOXIQLOOT Effects | ProfessionDB | Wowhead Forever | TheWoWDB Forever |
|---|---|---|---|---|
| spell **16728** / item **12636** Helm of the Great Chief | Leatherworking, skill 290 | `prof=2`, Mats **Thorium** u. a. | **Leatherworking (300)**; Mats **Rugged Leather**, Enchanted Leather, Jet Black Feather… | Requires **Leatherworking (290)**; Pattern mit Leder-Mats |
| item **12624** Wildthorn Mail | Leatherworking | `prof=2`, Metall-Mats | (nicht separat im Browser; TheWoWDB) | Requires **Leatherworking (245)**; Leder-Mats |
| item **19043** Heavy Timbermaw Belt | Leatherworking (Effects) | `prof=2` | Itemseite: **Leatherworking** unter Created/Taught | Forever-Seite; Retail-Rezept Leder (Forever-Beruf explizit im Wowhead-UI) |
| item **15062** Devilsaur Leggings | LW (korrekt erwartet) | `prof=3` | — | Requires **Leatherworking (290)** – passt zu DB |

**Schlussfolgerung:** Für diese Stichprobe ist die **Effects-/Spyglass-Platzierung unter Leder plausibel forever-korrekt**. Die **Classic-`ProfessionDB`-Zeilen** (Beruf + Reagenzien) sind hier die schwache/falsche Seite – nicht die Mid-Nav „Leder“.

Der Badge „Schmiedekunst“ bei diesen Rezepten wäre ein **DB-Fehler sichtbar in der UI**, kein Beweis dass LW die falsche Kategorie ist.

### 4.3 Weitere Berufsrisiken

- **398 Spells nur in Effects:** keine Mats/Skill aus DB; Forever-Camping bei Angeln/Kräuter/Kürschner (je 3) komplett ohne DB.  
- **Doppelungen:** Heiltränke Alchemy+FirstAid; Gordok 18258 LW+Tailoring (klassisch oft legitim); Barren Alchemy+Mining.  
- **Enchant 14810:** Effects-itemId Forever-Wand vs Classic DB-itemId – Classic-first Lookup.  
- **Generator:** Spyglass-Rebuild mit wirkungslosem SkillLine-Filter (`or True`) – Risiko für künftige Fehlgruppen.  
- **RoguePoisons:** SkillLine 40 fehlt in manchen Forever-DB-Generator-Maps.

---

## 5. Loot / Instanzen / Drops / Preise (Überblick)

| Thema | Befund | Belegstufe |
|---|---|---|
| Dungeon-Module | 34 spyglass_v3-Einträge geladen | forever_client / Spyglass-Merge |
| Raids | 10 Module; LIMITATIONS: Hyjal/Barrow/OnyxiaNew Platzhalter | classic_reference / incomplete |
| Boss-NPC | Everloot-Bindings + Spyglass-Kandidaten; Encounter≠NPC-Regel in Projektregeln | forever_observed / candidates |
| Drop% | Everloot aktiv; kleine Samples nicht als „sicher“ | forever_observed |
| Preise | v3 mit Händlernachweis-Logik | forever_client + ATT/Tradebook/Spyglass |
| Sammlungen | 27 inkl. neuer CraftableSets-Entry zur Laufzeit | gemischt |
| PvP | viele Module; Forever-Fraktionen Darkspear/Theramore | gemischt |

Keine neue Vollprüfung aller Boss-IDs in dieser Session.

---

## 6. UX / Datenwahrnehmung („fühlt sich falsch an“)

| Symptom | Ursache laut Analyse |
|---|---|
| „Wirkung unbekannt“ / „Weitere Rezepte…“ | ~320 Catch-all-Spells ohne Spyglass-Effektkategorie |
| Beruf wirkt vertauscht | Split-Trust: Liste ok, Badge aus ggf. falschem `ProfessionDB.prof` |
| Mats falsch | Classic-DB-Reagenzien vs Forever (Wowhead-Stichprobe) |
| Leere/dünne Gathering-Berufe | Fishing/Herbalism/Skinning je 3 Camping-Zeilen, 0 DB |
| Catalog/Notes lügen | `Catalog.lua` noch complete.lua / 1.1.0 |
| LIMITATIONS veraltet | behauptet keine Drop rates |

---

## 7. Regel- und Prozesslage

- Always-Apply-Regeln und Quellenkatalog seit 2026-11-25 vorhanden.  
- Dieser Auftrag hat Wowhead Forever **tatsächlich** (Browser) und TheWoWDB genutzt; reiner Repo-Audit allein wäre unzureichend gewesen.  
- CodeRabbit nicht verwendet.  
- Kein Commit/Release.

---

## 8. Priorisierte Empfehlungen (noch **kein** Umsetzungsauftrag)

1. **P0 – ProfessionDB Forever-Korrektur** für konfliktbehaftete Spells (mind. 16728/16650/…): `prof` + Mats an Forever (Wago SkillLineAbility + Wowhead-Stichprobe) ausrichten; Classic-first-Policy hinterfragen.  
2. **P0 – UI-Konsistenz:** Badge/Mats aus derselben Quelle wie der Entry-Beruf, oder DB-Zeile korrigieren, bevor man Effects „zurückbaut“.  
3. **P1 – Catch-alls reduzieren:** Spyglass-Generator-Filter reparieren; Rezepte nachkategorisieren oder ehrlich als „Unkategorisiert“ belassen mit Zähler.  
4. **P1 – 398 DB-Lücken:** Forever-Spells in ProfessionDB_Forever nachziehen (inkl. Poisons SkillLine).  
5. **P2 – Metadaten:** Catalog.lua, LIMITATIONS.md an 1.1.2 / effects_v1 / Everloot anpassen.  
6. **P2 – Ingame-Checkliste** Divine517: die 6 Konflikt-Rezepte Badge+Mats; Teufelssaurier; eine Catch-all-Gruppe; Everloot-Dropzeile.  
7. **Später:** gezielter Wowhead-Forever-Stichprobenplan (n IDs/Beruf), nicht Massenexport.

---

## 9. Was diese Analyse **nicht** ist

- Kein PASS über alle ItemIDs des Addons.  
- Keine Ingame-Verifikation.  
- Keine Freigabe zum Daten-Rewrite.  
- Kein Ersatz für einen vollständigen Wago-Rebuild.

---

## 10. Gesamturteil

| Dimension | Urteil |
|---|---|
| Architektur / Nav3 | belastbar |
| Feature-Stand lokal 1.1.2 | reichhaltig vs. Release 1.1.0 |
| Interne Konsistenz Beruf-DB↔UI | **kritisch** (DB-Fehler in Stichprobe) |
| Externe Forever-Stichprobe | Wowhead+TheWoWDB stützen LW-Platzierung; widerlegen Metall-Mats in Classic-DB |
| Drop/Preis-Pipelines | vorhanden, Regeln beachten |
| Dokumentation im Repo | teilweise veraltet |
| **Gesamt** | **PARTIAL** – handlungsrelevante Risiken klar, Vollabgleich offen |

---

*Ende Bericht. Statistik: `docs/_deep_analysis_stats_20261125.json`.*
