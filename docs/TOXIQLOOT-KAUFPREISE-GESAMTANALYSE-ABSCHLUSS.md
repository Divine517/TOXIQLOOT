# TOXIQLOOT – Kaufpreise Gesamtanalyse – Abschluss (2026-11-23)

Modell: Claude Opus (Cursor-Agent). Backup vorher: `_backup_kaufpreise_gesamt_2026-11-23/`.
Inventur vorher: `docs/_analysis_kaufpreise_inventar_2026-11-23.md`.
**INGAME: UNKNOWN** – alle Ergebnisse stammen aus Offline-Smokes (lupa + WoW-Mocks); im Spiel nicht geprüft.

## A – Ergebnis in Kürze

- Item-Zeilen mit Kaufpreis: **119 → 642** von 4965 (unique, ohne Rezepte).
- Rezeptzeilen mit Kaufpreis: **490 → 507** von 2526.
- PvP: **75 → 538** von 1153 (Ehre, Marken, Darkspear-Abzeichen, Gold).
- Datenzeilen in `Data/VendorBuyPrices_v2.lua`: 1515 (v1: 861). Alle 861 Tradebook-Zeilen sind unverändert übernommen.
- Verkaufspreis als Kaufpreis: 0 Fälle (`equalsSellPrice(only)=0` bei 575 Kupferzeilen).
- 1 echter Quellenkonflikt (Spyglass ↔ ATT), sichtbar als „?“ und im Tooltip als „unbestätigt“ markiert.

## B – Kategorie-Tabelle (unique Items je Kategorie, Smoke-Zählung)

| Kategorie | Items | vorher | nachher | Rezepte vorher → nachher | ATT-Händler gelistet, ohne Preis |
|---|---:|---:|---:|---|---:|
| PvP | 1153 | 75 | **538** | – | 246 |
| Dungeons | 1904 | 34 | **41** | – | 3 |
| Raids | 981 | 0 | 0 | – | 0 |
| Berufe | 0 (Rezeptzeilen) | – | – | **490 → 507** von 2526 | 0 |
| Fraktionen | 156 | 0 | 0 | – | 22 |
| Sammlungen | 1166 | 10 | **63** | – | 72 |
| Welt | 62 | 0 | 0 | – | 0 |
| Weitere (Favoriten/Suche) | dynamisch | – | – | – | – |
| **Gesamt** | **4965** | **119** | **642** | **490 → 507** | – |

Die Kategorie „Weitere“ hat keine eigenen Items: Favoriten und Suche zeigen dieselben Item-IDs und dieselben Preise.

Welche Kostenarten in den bepreisten Zeilen vorkommen (nachher):

| Kategorie | Ehre | Marken/Token | Tausch | Währung | Kupfer | Gunst |
|---|---:|---:|---:|---:|---:|---:|
| PvP | 283 | 463 | 0 | 0 | 75 | 0 |
| Dungeons | 0 | 1 | 1 | 0 | 7 | 33 |
| Sammlungen | 0 | 42 | 6 | 9 | 12 | 0 |

Maschinenlesbar: `docs/_kaufpreise_coverage_2026-11-23.json` (Kategorien, vorher/nachher, Kostenarten, Stichproben ohne Preis).
Quellenbericht: `docs/_kaufpreise_sources_2026-11-23.json` (Treffer je Quelle, Konflikte, Kosten-Items, ATT-Kontext).

## C – Quellen und Merge-Regeln

| Quelle | Lizenz | Genutzt | Zeilen in v2 |
|---|---|---|---:|
| Tradebook CommunityVendors (aus v1) | MIT | Kupfer, Kupferspanne, Händlergunst, Händleranzahl | 861 (851 nur Tradebook, 10 mit ATT) |
| Spyglass `db/generated/**` mit `costs =` | MIT | `pvp/honor_gear` (489), `collections/tarnished_undermine_real` (37), `reputation/barkskin_burrow` (10) – mehr Dateien mit `costs` gibt es nicht | 536 (373 nur Spyglass, 163 identisch mit ATT) |
| AllTheThings Forever (DB-Probe) | MIT | `cost=` direkt an `i(...)`-Knoten | 285 Items (112 nur ATT) |
| AtlasLootClassic Forever `data.lua` | GPLv2 | 6× `PRICE_EXTRA money:` (Düsterbruch: 18487, 18269, 18284, 18287, 18288, 9260) | 6 |

Regeln:

1. Tradebook hat Vorrang bei Kupfer und Gunst, weil es Forever-Händlerfenster-Scans sind. Andere Quellen ergänzen nur Komponenten, die Tradebook nicht hat (z. B. Ehre). Abweichungen: 0.
2. Spyglass und ATT werden je Fraktion (A/H/ohne) verglichen. Sind sie gleich, gilt `src="spyglass+att"`. Bei einem Widerspruch wird nicht geraten: Beide Varianten kommen in die Zeile, `unc=true`, die Zeile zeigt „?“, der Tooltip „Quellen widersprechen sich – Preis unbestätigt“.
3. ATT: Kosten an Quests (`q(...)`, 3 Fälle, Abgaben) und alle Dateien `crafted items__*`, `profession db__*`, `professions__*`, `.config__*`, `.nyi__*`, `.hqt__*` sind ausgeschlossen (12 Dateien, enthalten u. a. `ClassicCost`-Herstellungsreagenzien). Die Präprozessor-Blöcke `#if AFTER TBC` und `#if NOT OBJECTIVES` werden als inaktiv behandelt.
4. Tausch (`trade=true`, 61 Zeilen): Die Kosten bestehen nur aus Gegenständen, keiner davon ist ein bekannter Token, und das Item steht in keiner Quelle unter einem Händler. Beispiele sind Dunkelmond-Kartendecks (8 Karten), Beckoning-Insignien und Liebesgeflüster-Sammlungen. Die Zeile zeigt dann „Tausch: …“ statt eines Goldkaufs.
5. Händler-Token (keine Tauschware): WSG 20558, AB 20559, AV 20560, Darkspear 274895, Untermine-Real 226404, Deadwood-Perlen 263439 (Barkskin) und Dunkelmond-Ticket 19182. Item-Kosten unter einem ATT- oder Spyglass-Händler gelten ebenfalls als Händlerwährung, z. B. Carved Centaur Totem.
6. Fraktion: Ist nur eine Seite belegt, steht `side="A"|"H"` im Feld (Tooltip „Händler: nur Allianz“). Bei verschiedenen A/H-Kosten zeigt die Zeile die Kosten zu `ns:GetResolvedFaction()`. In der Ansicht „beide“ zeigt sie die erste Variante plus „…“, der Tooltip beide Seiten. In den echten Daten gibt es aktuell keine Zeile mit abweichenden A/H-Kosten; die Logik ist per synthetischer Zeile im Smoke getestet.
7. ATT nennt für manche Items mehrere Händler mit verschiedenen Preisen (`Xmulti`, z. B. 249486 kostet 15 oder 60 Totems, je nach Clan-Quartiermeister). Die Zeile zeigt die erste Variante plus „…“, der Tooltip alle Varianten mit dem Zusatz „Preis je nach Händler“.
8. Nicht verwendet: ItemSparse BuyPrice/SellPrice als Quelle (nur zum Abgleich), ForeverDB (GPL-3), AtlasLoot `data-tbc.lua` (steht zwar in der Forever-TOC, enthält aber BCC-Preise; 22539 und 25725 bewusst verworfen) sowie die Wrath-/SoD-Tabellen.

## D – Implementierung

| Datei | Art | Inhalt |
|---|---|---|
| `Data/VendorBuyPrices_v2.lua` | neu, generiert | `byItem` mit `copper*`, `favor*`, `honor`, `items={{id,n}}`, `cur={{id,n}}`, `trade`, `A/H/X` (+`multi`), `unc`, `side`, `rank`, `src`. Dazu `costItems` (312 Kosten-Items mit englischem Namen und Icon-FileID) und `recipeItemBySpell` (aus v1). |
| `Services/BuyPrice_Costs.lua` | neu | Ersetzt `ns:GetItemBuyPriceText/Tooltip` (lädt nach `BuyPrice.lua`). Die Rezeptpreise laufen automatisch mit. Kompakt höchstens 2 Bestandteile plus „…“, Tooltip vollständig und mehrzeilig (Fraktion, Rang, Varianten, Quelle). |
| `tools/build_vendor_costs_2026_11_23.py` | neu | Generator: Spyglass/ATT per lupa mit Stub-Umgebung ausgeführt, AtlasLoot per Regex, Merge mit v1 und Bericht als JSON. |
| `tools/smoke_kaufpreise_gesamt_2026_11_23.py` | neu | Gesamt-Smoke: Vorher/Nachher-Abdeckung (zwei TOC-Läufe), Stichproben, Fraktionswahl, Länge der Kompaktzeile, Abgleich mit dem Verkaufspreis. |
| `TOXIQLOOT.toc`, `TOXIQLOOT_Forever.toc` | geändert (wie beauftragt) | `Services\BuyPrice_Costs.lua` ergänzt, `Data\VendorBuyPrices_v1.lua` auskommentiert und durch `v2` ersetzt, `X-Data-Attribution` um Spyglass MIT, AllTheThings MIT und AtlasLootClassic GPLv2 erweitert. |

Unverändert bleiben `Services/BuyPrice.lua`, `UI/Main-nav3-dyn.lua` (rechtsbündige Preiszeile, Hook für den Tooltip), `Services/Faction.lua`, Rezeptquellen, Icon und der Nav3-Kern. `Data/VendorBuyPrices_v1.lua` bleibt als Datei erhalten, wird aber nicht mehr geladen.

Kompaktformat: `10×Darkspear + 12000 Ehre`, `20×AV + 22500 Ehre`, `100g`, `240 Gunst`, `125×Real`, `Tausch: 1×<Icon> + 1×<Icon> …`. Unbekannte Kosten-Items erscheinen kompakt als Icon (`GetItemIcon` oder Icon aus den Daten). Im Tooltip steht der Name (deutsch über `GetItemInfo`, falls im Cache, sonst der englische Name aus den Daten).

## E – Stichproben (Smoke, Fraktionsansicht Allianz)

| Item | Kategorie | Zeile | Tooltip (gekürzt) |
|---|---|---|---|
| 272693 Premier GM Longsword | PvP | `10×Darkspear + 12000 Ehre` | 10× Darkspear-Abzeichen + 12000 Ehre · nur Allianz · Rang 14 · Spyglass, AllTheThings |
| 272840 Premier GM Sunderer | PvP | `20×AV + 22500 Ehre` | Rang 14 |
| 18241 Black War Steed Bridle | PvP | `100g` | Tradebook, AllTheThings · nur Allianz |
| 15198 | PvP | `3g 60s` | Spyglass · nur Allianz |
| 274445 | PvP | `5250 Ehre + 1g 35s? …` | 1g 35s (Spyglass) oder 1g 50s (ATT) – unbestätigt |
| 272437 Adaptive Combat Assistant | Sammlungen | `125×Real` | Angelaufener Untermine-Real |
| 19228 Beasts Deck | Sammlungen | `Tausch: 1×<ic> + 1×<ic> …` | Tausch: Ace…Eight of Beasts |
| 249486 Formula: Lesser Agility | – | `15×<ic> …` | 15 / 60 Carved Centaur Totem, je nach Händler |
| 13517 Recipe: Alchemist's Stone | Berufe | `10×<ic>` | 10× Deadwood Tribal Beads (Barkskin, Spyglass) |
| 18487 Pattern: Mooncloth Robe | Dungeons | `4g` | AtlasLoot |
| 22014 Hallowed Brazier | – | `150g` | AllTheThings |
| Rezept 1213622 | Berufe | `240 Gunst` | Händlergunst |
| 85 | CommunityVendors | `62k` | 62k (3 Händler) · Tradebook |
| 159 | CommunityVendors | `ab 23k` | 23k – 25k (116 Händler) |
| 18832, 16800 (MC/Raid-Drop) | Raids | kein Preis | – |

## F – Ehrlich: was offen bleibt

- **Drops ohne Kauf (korrekt ohne Preis):** fast alle Raid-Items (981, 0 bepreist), Dungeon-Bossdrops (1904, davon nur 41 käuflich) und Welt-Drops (62).
- **Käuflich, aber ohne Preis (ATT listet das Item unter einem Händler, ohne `cost`):** PvP 246 (z. B. Zandalar-Belohnungen 19312, 19315, 19308–19311, 19325, 21563), Fraktionen 22 (z. B. Argent-Dawn-Mäntel 18169–18173, 18182, Blessed Sunfruit 13810/13813), Sammlungen 72 (Haustiere von Händlern: 10392, 8497, 10360, 10361, 8495, 8496, 11026, 11027) und Dungeons 3 (7742, 11325, 13501). Keine der MIT-Quellen nennt dafür einen Preis, deshalb wird er nicht angezeigt.
- **PvP ohne Preis insgesamt:** 615 von 1153. Neben den 246 oben sind das vor allem alte Rangausrüstung und Sets aus `Data/PvP/*`, für die weder Spyglass noch ATT Forever-Kosten führen, und Questbelohnungen.
- **Fraktionen 0 → 0:** Ruf-Belohnungen der klassischen Fraktionen stehen in keiner Quelle mit Kosten (Tradebook hat diese Händler nicht gescannt).
- **Berufe +17:** Rezepte, die über Barkskin oder ATT-Händler gegen Token oder Gold verkauft werden. Lehrer-Rezepte und gedroppte Rezepte bleiben ohne Preis.
- **Konflikt:** 274445, Spyglass 13500 Kupfer gegen ATT 15000 Kupfer (jeweils + 5250 Ehre). Vermutlich ein Ruf-Rabatt, nicht verifiziert.
- Der Spyglass-Panel-Text nennt für Allianz-Mounts „90 gold“, Tradebook und ATT haben 100g für 18241. Angezeigt wird der Scanwert von 100g; der Panel-Text ist keine strukturierte Kostenangabe.

## G – Qualität und Smokes

| Smoke | Ergebnis |
|---|---|
| `smoke_kaufpreise_gesamt_2026_11_23.py` (neu) | Lua checks=24 fails=0, PY checks=22 fails=0 (Dev und Install) |
| `smoke_nav3_repair_2026_11_22.py` | checks=152 fails=0 |
| `smoke_fraktionen_2026_11_22.py` | checks=96 fails=0 (inkl. NAV3 Allianz/Horde je 152/0) |
| `smoke_rezeptquellen_2026_11_22.py` | checks=2532 fails=0 |
| `smoke_ui_preise_icon_2026_11_22.py` | Lua 24/0, PY 12/0; COVERAGE 642 Items, 507 Rezepte |

- `GetSellPrice` wird nie aufgerufen; in `BuyPrice*.lua` und `VendorBuyPrices_v2.lua` steht kein SellPrice.
- Abgleich mit ItemSparse: 575 Kupferzeilen, 549 gleich dem BuyPrice, **0 gleich nur dem SellPrice**.
- Alle 1515 Zeilen haben einen Tooltip; kein Kompakttext ist länger als 34 Zeichen.

Install-Sync nach `E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\TOXIQLOOT\` (SHA-256, erste 16 Zeichen, Dev = Install):

| Datei | Hash |
|---|---|
| `TOXIQLOOT.toc` | `4CFD5E7F0E2EB68E` |
| `TOXIQLOOT_Forever.toc` | `4CFD5E7F0E2EB68E` |
| `Services/BuyPrice_Costs.lua` | `CDE798941D93AF3A` |
| `Data/VendorBuyPrices_v2.lua` | `1965DCFB5CAA2655` |

## H – Attribution und Lizenzen

- Spyglass © Karl-Heinz Schneider, MIT: Ehre, Marken und Token-Kosten (`honor_gear`, `tarnished_undermine_real`, `barkskin_burrow`).
- AllTheThings © AllTheThings WoW Addon, MIT: `cost`-Felder der Forever-DB.
- Tradebook (Decoupled Lane Studio), MIT: CommunityVendors-Kupfer und -Gunst.
- AtlasLootClassic, GPLv2: 6 Düsterbruch-PRICE_EXTRA aus der Forever-geladenen `data.lua`.
- Eingetragen in `## X-Data-Attribution` beider TOCs und in `ns.VendorBuyPrices.attribution`. ForeverDB (GPL-3) wurde nicht verwendet.

Neu erzeugen: `py tools/build_vendor_costs_2026_11_23.py [lupa_dir]`, danach `py tools/smoke_kaufpreise_gesamt_2026_11_23.py . [lupa_dir]`.
