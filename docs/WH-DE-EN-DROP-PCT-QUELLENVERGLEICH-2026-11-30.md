# Wowhead DE/EN Drop% + Quellenvergleich (Phase 4 Vorarbeit)

**Datum:** 2026-11-30  
**Zweck:** Vor Phase 4 klären, was WoWhead Forever DE vs EN zeigt und wie TOXIQLOOT-Quellen dagegen stehen.  
**Regel:** Wowhead nur Prüfreferenz — kein Scrape/Import.

---

## 1. Wowhead Forever EN vs DE (gleiche Daten)

Stichprobe: Item **422** (EN *Dwarven Mild* / DE *Zwergenmild*), Forever-DB.

| UI | EN (`/forever/item=422`) | DE (`/forever/de/item=422`) |
|---|---|---|
| Drop-Tab | Dropped by (72) | Geplündert von (72) |
| Count-Spalte | Count · `1,456 out of 33,501` | Anzahl · `1,456 von 33,501` |
| %-Spalte | `%` (ganze Zahl, z. B. **4**) | `%` (gleiche Zahl **4**) |
| Level / Ort | Level / Location / React | Stufe / Ort / Einstellung |
| NPC-Name | Hillsbrad Farmer | Bauer von Hillsbrad |
| Zone | Hillsbrad Foothills | Vorgebirge von Hillsbrad |

**Fazit DE/EN:** Dieselbe Forever-Stichprobe und dieselbe %-Ganzzahl. Nur Labels und lokalisierte Namen unterscheiden sich. Dezimal-Komma kommt auf WH-Forever in der %-Spalte praktisch nicht vor (gerundet auf Integer).

Zweite Stichprobe Boss-Loot: Item **1937** *Buzz Saw*:

| | EN | DE (erwartet gleich) |
|---|---|---|
| NPC | Sneed's Shredder (642) | (lokalisierter Name) |
| Count | 2,275 out of 7,590 | … von … |
| % | **30** | **30** |

---

## 2. Gegenüberstellung anderer Quellen (Item 422 · NPC 2266)

| Quelle | Chance Farmer→Mild | Stichprobe / Basis | In TOXIQLOOT? |
|---|---:|---|---|
| Wowhead Forever | ~4 % (1456/33501) | groß, Client-Looter | nein (Referenz) |
| AHledger | ~4,6 % | 2521 loot windows | nein |
| foreverbase | ~4,7 % | DB-UI | nein |
| TheWoWDB / vmangos 1.12 | 4,7 % | Classic-Welt-DB | nein (Referenz) |
| **Everloot (Addon-Datei)** | **7,55 %** | **n=53** (4 drops) | **ja** `LootSources_Everloot` |

**Lesart:** Everloot und Wowhead messen beide Forever-Spiel, aber **andere Korpora**. Bei kleiner Everloot-n driftet die % klar (7,5 vs ~4–4,7). TOXIQLOOT zeigt Everloot ab `sampleSize >= 5` mit einer Nachkommastelle und deutschem Komma (`7,5 %`).

---

## 3. Boss-Beispiel 1937 Buzz Saw (Sneed’s Shredder 642)

| Quelle | Chance | In TOXIQLOOT? |
|---|---:|---|
| Wowhead Forever | **30 %** (2275/7590) | nein |
| AtlasLoot Classic `DropRates` | **9,48 %** | ja als `classic_reference` |
| Everloot Import | fehlt | — |

**Lesart:** Classic-Referenz und Forever-WH können weit auseinanderliegen. Boss-Zeilen in Nav3 nutzen `DropRates_BossScope_Safe`: Forever-% nur bei **verified** Boss→NPC-Bindung; sonst ehrlich **Unbekannt** (kein stilles Classic-als-Forever).

---

## 4. Inventur TOXIQLOOT-Quellen (Stand Checkpoint 1.1.2)

| Pack / Service | Rolle | Abdeckung (grob) |
|---|---|---|
| `Data/LootSources_Everloot.lua` | Forever-beobachtet, CC BY-SA 4.0 | ~1009 Items, ~2331 Rows, Stand 2026-11-22 |
| `Services/LootSources.lua` | `GetDropChanceDisplay` / Tooltip | Prefer Everloot; Classic optional |
| `Services/DropRates_BossScope_Safe.lua` | Boss-Kontext | verified only → sonst Unbekannt |
| `Services/BossNpcBindings_Safe.lua` | NPC-Bindung | Spyglass/Vote = candidates only |
| `Data/DropRates.lua` | AtlasLoot classic_reference | ~1696 Items; Overlap Everloot nur ~30 |
| `Services/ItemAcquisition.lua` | Expand: Drop·Name·Zone·% / Kauf / Katalog | bereits kompakt |
| Wowhead / TheWoWDB / AHledger / foreverbase | Prüfreferenz | **kein** Import |

Overlap Classic∩Everloot ist dünn; bei Overlap oft Everloot `n<5` → UI „Unbekannt“, Classic nur Tooltip/`allowClassic`.

---

## 5. Konsequenzen für Phase 4

1. **Anzeigeformat:** weiter DE `x,y %` (eine Nachkommastelle) aus Everloot — nicht WH-Integer nachbauen.  
2. **Keine neuen Massendaten** von Wowhead/AHledger/TheWoWDB.  
3. **Hauptzeile:** wo Forever-% fehlt, **Kurzquelle** aus bestehender Acquisition (bester Everloot-Name / Kauf / Katalog), statt nur graues „Unbekannt“.  
4. **Boss-Kontext:** kein Leak unscoped Everloot-% als Boss-Fakt; Unbekannt bleibt korrekt bis verified Binding.  
5. **Expand:** Detailzeilen behalten; Primärinfo der Hauptzeile nicht 1:1 als erste Expand-Zeile wiederholen, wenn identisch.

---

## 6. Stichproben-URLs

- EN 422: https://www.wowhead.com/forever/item=422  
- DE 422: https://www.wowhead.com/forever/de/item=422  
- EN 1937: https://www.wowhead.com/forever/item=1937  
