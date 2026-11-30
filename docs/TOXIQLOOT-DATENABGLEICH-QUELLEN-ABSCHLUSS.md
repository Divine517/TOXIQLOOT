# TOXIQLOOT – Originaldatenabgleich der Quellen – Abschluss (2026-11-23)

Modell: Claude Opus 5.5 (Cursor-Agent). Backup vorher: `_backup_datenabgleich_2026-11-23/` (TOCs, v2, BuyPrice-Services, AV/AB-Daten; Install-Stand vor dem Sync ist hashgleich mit diesem Backup).
**INGAME: UNKNOWN** – alle Ergebnisse stammen aus Offline-Auswertung und Offline-Smokes (lupa + WoW-Mocks).

Maschinenlesbar:
- `docs/_datenabgleich_ids_2026-11-23.json` – ID-Gegenüberstellung (56 IDs: 7 AV, 5 AB, 5 Gegenbeweise, je Kategorie bis zu 3 Stichproben pro Zustand v2/v3/ohne Preis), Feldbeschreibung, Ursachen A–H, Zählung je Kategorie.
- `docs/_datenabgleich_quellen_2026-11-23.json` – Quelleninventur mit Zählungen, Tradebook↔ItemSparse-Validierung, v3-Ausschlussgründe.
- `docs/_kaufpreise_v3_coverage_2026-11-23.json` – Abdeckung je Kategorie v2 → v3.

Generator: `py tools/datenabgleich_2026_11_23.py [lupa_dir]`, Smoke: `py tools/smoke_kaufpreise_v3_2026_11_23.py [root] [lupa_dir]`.

## A – Ergebnis in Kürze

**AV-Ursache:** Alle drei Quellen, die das AV-Ruf-Equipment überhaupt kennen (Spyglass `pvp/alterac_valley`, ATT `n(VENDORS)`, AtlasLoot PvP), belegen den Händler, aber **keine** trägt ein strukturiertes Preisfeld – und der v2-Generator übernahm ausschließlich `costs=`/`cost=`/`PRICE_EXTRA`, nie ItemSparse. Ursache A (Quelle ohne Preisfeld), nicht ein Fehler der Verknüpfung.

- Korrektur: **ja**. `Data/VendorBuyPrices_v3.lua` = alle 1515 v2-Zeilen byte-identisch + **317 neue Zeilen** mit `ev="forever_itemsparse_buyprice"`.
- Bepreiste Items (unique, UI-Registry): **642 → 959** von 4965. PvP 538 → 773, Sammlungen 63 → 129, Fraktionen 0 → 22, Dungeons 41 → 44. Rezeptzeilen mit Preis: 507 → 519 (Holzschlund-/Argentum-Rezepte).
- AV-Referenz: 19312, 19315, 19308, 19309, 19310, 19311 → **50g**, 19325 → **75g 55s 55k**; Tooltip: „Benötigt Ruf: Ehrfürchtig“, „Mit Rufrabatt (−10 %): 45g (rechnerisch)“.
- AB-Referenz: 20061 → 12g 85s 5k, 20073 → 12g 13s 95k, 20070 → 44g 23s 62k, 20069 → 55g 9s 95k, 20132 → 5g (jeweils „nur Allianz“).
- Ausgeschlossen trotz Händlerbeleg: 14 Darkspear-Items (nur Forever-eigene Quartiermeister), 73 mit BuyPrice 0, 67 nicht in ItemSparse, 370 nicht in der Registry.
- Korrektur zum früheren Kaufpreis-Bericht: Dort stehen 19312, 19315, 19308–19311, 19325, 21563 als „Zandalar-Belohnungen“. Das ist falsch; es sind AV-Ruf-Belohnungen (Stormpike/Frostwolf-Versorgungsoffiziere).

## B – Phase A: Quelleninventur

| Quelle | Pfad | Lizenz | Geprüft | Nicht geprüft / Grenzen | Schlüsselbedeutung |
|---|---|---|---|---|---|
| Spyglass | `tools/_external_data_2026-11-22/WoW-Spyglass/Spyglass/db/generated/**` (90 Dateien ohne `locales`) | MIT (© 2026 Karl-Heinz Schneider) | Alle `AddListLoot`- und `AddBossLoot`-Zeilen per lupa ausgeführt (0 Ladefehler): 1387 Listen-Items, 1405 Bossloot-Items. `costs=` nur in `pvp/honor_gear` (489/497), `collections/tarnished_undermine_real` (37/37), `reputation/barkskin_burrow` (10/10). | Panel-Freitexte (z. B. „Price per mount 90 gold“) sind keine strukturierten Kosten. Ruflisten unter `reputation/*` nennen „Rewards“, keinen Händler – daher **kein** Händlerbeweis. | `AddBossLoot(<key>)`: Encounter-/Journal-ID, **keine NPC-ID** (z. B. 3403 Overseer Wrex). `AddListLoot(cat,key)`: Listen-Schlüssel; `standing` = Ruf, `side` = Fraktion. |
| AllTheThings Forever (DB-Probe) | `tools/_external_data_2026-11-22/AllTheThings_Forever_db_probe/*.lua` | MIT (© 2026 AllTheThings WoW Addon) | 142 Dateien (ohne `.config/.nyi/.hqt/crafted items/profession*`) per lupa-Stub, 0 Fehler. 9299 Items gesehen, 1219 unter `n(VENDORS)>n(NPC)`, davon nur 72 mit `cost=`, **1147 ohne**. | `sym=`-Verweise werden nicht aufgelöst (13217 Thanthaldis → 13216, 13219 Jekyll → 13218; textuell belegt). `#if`-Blöcke außer ANYCLASSIC als inaktiv. | `n(<zahl>)` = NPC-ID, `i(<zahl>)` = Item-ID, `races` = Fraktion. |
| Tradebook CommunityVendors | `tools/_external_data_2026-11-22/Tradebook-Data/CommunityVendors.lua` | MIT (© 2026 Decoupled Lane Studio) | 622 Händler, 1351 Items, `p` laut Datei „highest reported, i.e. before reputation discounts“, `c` = Token-Kosten (312 Items). | Keine AV-/AB-/WSG-Händler gescannt (0 Treffer für alle Referenz-IDs). | `[npcID]`, `items[itemID]`. |
| Everloot | `Data/LootSources_Everloot.lua` (+ `Services/LootSources.lua`, `DropRates_Bridge.lua`, `BossNpcBindings*.lua`) | CC BY-SA 4.0 | 1009 Items mit Drop-Beziehung; für alle AV/AB-Referenz-IDs **0** Einträge (kein Drop). | Nur als Drop-Indikator für Ursache C benutzt; keine Raten verändert, keine Spyglass-verified-Reaktivierung. | `sourceId` + `sourceKind="npc"`. |
| AtlasLootClassic PvP (Forever) | `E:\…\AddOns\AtlasLootClassic_PvP\data.lua` | GPLv2 | 457 Item-IDs, alle AV-/AB-Referenzen enthalten; **0** `money:`-PRICE_EXTRA. | Keine Preisquelle für PvP. | `{ slot, itemId }`. |
| Wago ItemSparse | `tools/cache/wago/ItemSparse_1.60.1.70790.csv` | Forever-Clientdaten (Build 1.60.1.70790) | `BuyPrice`, `SellPrice`, `VendorStackCount`, `MinFactionID`, `MinReputation` für alle IDs. | Enthält keinen Händler; BuyPrice allein beweist keinen Kauf (Ursache E). | `ID` = Item-ID. |
| Wowhead | classic/forever item=19312 | – | 2026-11-23 erneut je 1 Abruf: **Forever 500**, **Classic 200** (Text: „can be purchased in Alterac Mountains and Alterac Valley“, ohne Preiszahl). Früherer Classic-Abruf: 403. Kommentar „45 gold“ nur aus WebSearch. | Kein Massen-Scraping, nur Verifikation. | – |
| ForeverDB | – | GPL-3 | **Nicht verwendet.** | – | – |

## C – Phase B: AV/AB-Gegenbeweis

| Merkmal | AV (19312 …) | AB (20061 …) | honor_gear (272693) |
|---|---|---|---|
| In TOXIQLOOT-Registry | ja (`AlteracValley`, Gruppe Ehrfürchtig) | ja | ja |
| Spyglass-Zeile | `standing="Exalted"`, **ohne costs** | `standing="Exalted"`, **ohne costs** | `rank=14`, `costs={10×274895, 12000 Ehre}` |
| ATT | unter Händler 13216 (A) / 13218 (H), **ohne cost** | unter 15127 (A), **ohne cost**; 20132 nicht unter ATT-Händler | nicht unter ATT-Händler |
| Tradebook | – | – | 1 Scan |
| ItemSparse | Buy 500000, Sell 125000, kein MinFaction | Buy 128505, Sell 25701, MinFaction 509, MinRep 7 (Ehrfürchtig) | **Buy 0**, Sell 0 |
| v2 | kein Eintrag | kein Eintrag | `10×Darkspear + 12000 Ehre` |

Warum honor_gear funktioniert und AV/AB nicht: Spyglass führt nur in `honor_gear` strukturierte Kosten (489 von 497 Zeilen). Alle vier BG-Händlerlisten haben **0** `costs=` (AV 0/50, AB 0/154, WSG 0/120, Darkspear 0/112). „AB funktioniert, AV nicht“ ist als Preisunterschied also falsch – beide hatten in v2 keinen Preis. Honor-Gear-Items haben dagegen meist BuyPrice 0 im Client; dort ist der Kauf ausschließlich über `costs=` belegt.

Konflikt Classic-Kommentar ↔ Forever-Client aufgelöst: 45g = 50g × 0,9. Die Tradebook-Scans zeigen den Classic-Rufrabatt von genau 10 % (siehe D). Wer ein Ehrfürchtig-Item kauft, hat den Rabatt immer. Der Kommentar nennt also den rabattierten Preis, der Client den Grundpreis. Die 45g wurden **nicht** als Preis übernommen; sie stehen nur als rechnerischer Hinweis im Tooltip.

Gleiches Muster in v2 (unverändert gelassen): 15198 Spyglass 3g 60s = 0,9 × ItemSparse 4g. Der einzige v2-Konflikt 274445 (Spyglass 1g 35s gegen ATT 1g 50s) ist ebenfalls genau der 10-%-Rabatt.

## D – Begründung: ItemSparse.BuyPrice gilt für Forever (bei Händlerbeleg)

Abgleich aller Tradebook-Händlerscans (ohne Token-Kosten) mit ItemSparse Build 1.60.1.70790:

| Händlertyp | exakt gleich | genau −10 % (Rufrabatt) | höher als ItemSparse | sonstige |
|---|---:|---:|---:|---:|
| Klassische NPCs (ID < 250000) | 6648 | 452 | 0 | 1 |
| Forever-eigene NPCs (ID ≥ 250000) | 720 | 0 | **20** | 0 |

- Bei klassischen Händlern erklärt ItemSparse 7100 von 7101 Ingame-Scans. Der Client-BuyPrice ist dort der Forever-Grundpreis.
- Die 20 Abweichungen liegen alle bei drei Forever-eigenen NPCs (254089, 255897, 263384, z. B. Black Lotus 50g statt 40s). Deshalb zählen Händler mit NPC ≥ 250000 **nicht** als Beleg. Betroffen sind die 14 Darkspear-Items (Quartiermeister 263569/263570).
- `SellPrice` wird nie als Preis verwendet. Alle 317 neuen Zeilen haben BuyPrice > 0 und BuyPrice ≠ SellPrice (Smoke-geprüft).

## E – Phase C: Korrekturen (nur belegt)

Regel für eine neue v3-Zeile: Das Item hat **keine** v2-Zeile, es gibt einen Händlerbeleg (ATT unter klassischem NPC oder Spyglass-Liste AV/AB/WSG), BuyPrice > 0 und ≠ SellPrice, kein Tradebook-Token und es ist in der Registry.

| Quelle (`src`) | Zeilen |
|---|---:|
| `itemsparse+att_vendor+spyglass_wsg` | 110 |
| `itemsparse+att_vendor` | 86 |
| `itemsparse+att_vendor+spyglass_ab` | 61 |
| `itemsparse+att_vendor+spyglass_av` | 46 |
| `itemsparse+spyglass_ab` | 8 |
| `itemsparse+spyglass_wsg` | 6 |
| **Summe** | **317** |

Nach Kategorie: PvP 235, Sammlungen 66 (Reittier- und Haustierhändler), Fraktionen 22 (Argentumdämmerung 11536, Holzschlund 11557/11555), Dungeons 3 (7742, 11325, 13501).
Zusatzfelder: `stack` (20 Zeilen; Preis gilt für N Stück, z. B. 19316 = 60s für 200), `rep` (Freundlich 27, Wohlwollend 88, Respektvoll 79, Ehrfürchtig 50), `side`, `npc`.

Ausgeschlossen (mit Händlerbeleg, ohne v2-Zeile): 370 nicht in der Registry, 73 BuyPrice 0, 67 nicht in ItemSparse, 14 nur Forever-eigener Händler.

Dateien:

| Datei | Art |
|---|---|
| `Data/VendorBuyPrices_v3.lua` | neu, generiert (v2 bleibt als Datei unverändert erhalten) |
| `Services/BuyPrice_Costs_v3.lua` | neu: erweitert nur den Tooltip von `ev`-Zeilen (deutsche Quellnamen, Stückzahl, Ruf, rechnerischer Rabatt ab Wohlwollend, Hinweis „Grundpreis aus Forever-Clientdaten, Händler belegt – nicht ingame gescannt“). Kompaktzeile und Multi-Kosten-Logik von `BuyPrice_Costs.lua` unverändert. |
| `tools/datenabgleich_2026_11_23.py` | neu: Inventur, Validierung, ID-JSON, v3-Generator |
| `tools/smoke_kaufpreise_v3_2026_11_23.py` | neu: Smoke v3 |
| `tools/_switch_toc_v3_2026_11_23.py` | neu: TOC-Umstellung |
| `TOXIQLOOT.toc`, `TOXIQLOOT_Forever.toc` | geändert (wie beauftragt): `Services\BuyPrice_Costs_v3.lua` nach `BuyPrice_Costs.lua`, v2 auskommentiert, v3 aktiv, Attribution ergänzt |

Nicht angefasst: UI, Nav3-Kern, Everloot-Daten, Boss-Kandidaten, `BuyPrice.lua`, `BuyPrice_Costs.lua`, v1/v2.

## F – Ursachenstatistik (Hauptursache je Registry-Item, 4965 unique)

| Ursache | Bedeutung | Anzahl |
|---|---|---:|
| A | Händler belegt, Quelle ohne Preisfeld → mit v3 korrigiert | 317 |
| B | Strukturierter Preis vorhanden, korrekt importiert (v2) | 642 |
| C | Kein Kaufweg – Drop/Quest/Belohnung, ohne Preis korrekt | 2897 |
| D | Nicht in der Registry (Händlerbeleg vorhanden, nicht in der UI) | 0 der 4965 (499 Items außerhalb) |
| E | Nur ItemSparse-BuyPrice, kein Händlerbeleg → nicht übernommen | 680 |
| F | Quellenkonflikt – nur Nebenursache: 274445 (v2, nicht in Registry); Classic-45g ↔ Client-50g als Rufrabatt aufgelöst | 0 als Hauptursache (1 Nebenursache) |
| G | Händler belegt, ItemSparse unbrauchbar oder nur Forever-eigener Händler | 25 |
| H | Weder Händlerbeleg noch BuyPrice; extern nicht prüfbar | 404 |

Je Kategorie: PvP A 235 / B 538 / E 290 / G 25 / H 64 / C 1; Sammlungen A 66 / B 63 / C 434 / E 303 / H 300; Fraktionen A 22 / C 3 / E 89 / H 42; Dungeons A 3 / B 41 / C 1860; Raids C 981; Welt C 62.
Die 7 AV-Referenzen tragen zusätzlich H (Wowhead Forever 500, Ingame unbekannt).

## G – Phase D: Smokes und Install

| Smoke | Dev | Install |
|---|---|---|
| `smoke_kaufpreise_v3_2026_11_23.py` (neu) | Lua 58/0, PY 24/0; alle 1515 v2-Zeilen rendern identisch | Lua 58/0, PY 24/0 |
| `smoke_nav3_repair_2026_11_22.py` | 152/0 | 152/0 |
| `smoke_fraktionen_2026_11_22.py` | 96/0 (NAV3 Allianz/Horde je 152/0) | – |
| `smoke_rezeptquellen_2026_11_22.py` | 2532/0 | – |
| `smoke_ui_preise_icon_2026_11_22.py` | Lua 24/0, PY 12/0; COVERAGE 959 Items, 519 Rezepte | – |
| `smoke_kaufpreise_gesamt_2026_11_23.py` (alt) | Lua 24/0, PY 22/**3** – erwartet, prüft fest „v2 aktiv in TOC“; ersetzt durch den v3-Smoke | – |

Hinweis: Der alte Smoke überschreibt beim Lauf `docs/_kaufpreise_coverage_2026-11-23.json`. Das ist einmal passiert. Die Datei wurde danach aus einer temporären Kopie mit der v2-TOC aus dem Backup neu erzeugt und zurückgespielt (Inhalt wieder 119 → 642 Items, 490 → 507 Rezepte, 22/0).

Install-Sync nach `E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\TOXIQLOOT\` (SHA-256, erste 16 Zeichen, Dev = Install):

| Datei | Hash |
|---|---|
| `TOXIQLOOT.toc` | `B9A9E4B548C75EC7` |
| `TOXIQLOOT_Forever.toc` | `B9A9E4B548C75EC7` |
| `Data/VendorBuyPrices_v3.lua` | `DCC027058A99D133` |
| `Services/BuyPrice_Costs_v3.lua` | `91A329F1BCB8CCA5` |

## H – Offen, Risiken, Attribution

- **Ingame unbekannt.** Ingame zu prüfen: 19312 beim Stormpike-Versorgungsoffizier (erwartet 45g bei Ehrfürchtig, Grundpreis 50g) und ein normales Reittier, z. B. 2414 Pinto Bridle (ItemSparse 20g). Für Reittiere gibt es keinen Forever-Scan. Sie folgen der Regel, sind aber am wenigsten durch Fremdscans gedeckt.
- Darkspear-Rufitems (14) bleiben ohne Preis, bis ein Forever-Scan vorliegt.
- 680 Items mit BuyPrice > 0 ohne Händlerbeleg (E) bleiben bewusst ohne Preis, z. B. alte Rang-Ausrüstung aus `Data/PvP/*` und Rufbelohnungen ohne ATT-Händler.
- Rabatt-Hinweis: Er wird nur bei geforderter Rufstufe ab Wohlwollend angezeigt und ist als „rechnerisch“ gekennzeichnet. Er beruht auf 452 Tradebook-Scans mit exakt −10 %; andere Stufen wurden nicht beobachtet.
- Attribution: Spyglass MIT, AllTheThings MIT, Tradebook MIT, AtlasLootClassic GPLv2, Everloot CC BY-SA 4.0. Die ItemSparse-Nutzung ist in `ns.VendorBuyPrices.attribution` und `## X-Data-Attribution` beider TOCs vermerkt. ForeverDB (GPL-3) wurde nicht verwendet.
