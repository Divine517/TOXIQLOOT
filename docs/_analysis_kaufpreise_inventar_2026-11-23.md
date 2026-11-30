# Kaufpreis-Inventur (vor Erweiterung) – 2026-11-23

Backup: `_backup_kaufpreise_gesamt_2026-11-23`

## Ist-Stand

- `VendorBuyPrices_v1` + `BuyPrice.lua`: CommunityVendors-Kupfer + Händlergunst
- UI: 119 / 4965 Item-Zeilen, 490 / 2526 Rezepte
- Ursache: CommunityVendors deckt Stadt-Händler ab; die meisten Registry-Items sind Drops ohne Kaufpreis (0 fehlende Kupfer-Matches für TOXIQLOOT-Items)

## Gefundene MIT-Quellen (noch nicht integriert)

| Quelle | Lizenz | Inhalt |
|---|---|---|
| Spyglass `pvp/honor_gear.lua` + BG/collections/reputation mit `costs=` | MIT | Ehre (1792), Marken (Items), Kupfer; ~503 TOXIQLOOT-Treffer |
| AllTheThings Forever `.contrib/.db/forever/` (Probe in `%TEMP%\att_forever_probe`) | MIT | ~636 Items mit Kosten; 509 Match; 196 neu vs. VendorBuyPrices |
| AtlasLoot PRICE_EXTRA | GPLv2 | nur ~6 Dire-Maul-Einträge auf Forever; BCC-Tabellen laden nicht |
| ItemSparse BuyPrice | Client | kein Kaufnachweis allein; PvP oft 0 |

## Verboten

- Verkaufspreis als Kaufpreis
- ForeverDB GPL-3
- Erfundene Honor/Mark-Preise
- AtlasLoot BCC/Wrath-Preise ungeprüft als Forever

## Erwartete Decke nach Import (Schätzung Inventur)

- PvP: ~75 → ~580 / 1153 unique
- Collections: ~10 → ~78
- Raids/Dungeons-Drops: bleiben weitgehend ohne Kaufpreis (korrekt)
