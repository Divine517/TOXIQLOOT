# Database

## Primary source
AtlasLoot Classic Forever v1.4.6 (Sliccer), GPLv2  
Installed path used for conversion: `_forever_\Interface\AddOns\AtlasLootClassic_*`

## Canonical Forever loot
Forever dungeons/raids are registered in `AtlasLootClassic_DungeonsAndRaids/data.lua`
(`FOREVER_DUNGEON_CONTENT` / `FOREVER_RAID_CONTENT`).  
`forever.lua` exists on disk but is **not** loaded by any Forever TOC (orphan) — converter ignores it.

## Conversion
`python tools/convert_atlasloot.py`  
`python tools/validate_db.py`  
`python tools/build_toc.py`

## Coverage (generated)
See `tools/last_conversion.json` (post-fix: Forever entries classified via ContentType).  
Approx.: 106 entries, 789 groups, 6853 links, 5880 unique items.

## Wowhead Forever
Used as reference URL pattern only (`https://www.wowhead.com/forever/item=ID`).  
No bulk scrape/export (Wowhead terms). Gaps: MountHyjal / BarrowDeepsRaid / OnyxiasLairNew placeholders; empty ForeverMounts / ForeverInsignia.

## Manual additions
- Theramore / Darkspear PvP item ID lists → status `unconfirmed`
