# TOXIQLOOT – Agent Context

## Mission
Independent WoW Forever addon: AtlasLoot functional scope + fully new Modern UI (BiS-inspired look, not BiS code).

## Hard rules
- No AtlasLoot runtime dependency (`AtlasLoot` global, modules, frames).
- No AtlasLoot skin/wrapper/`/al` relay.
- No invented item IDs, sources, prices, or drop rates.
- No Wowhead mass scraping; Wowhead Forever is verification/reference only.
- Forever Leveling BiS is visual reference only (ARR – no code/assets copy).
- GPL-2 attribution required for AtlasLoot-derived data.
- Interface `16001` for Forever 1.60.1.

## Failure lessons
1. Own DB with broken UI bindings → empty item panes (FAIL).
2. AtlasLoot skin/wrapper → not the product (FAIL).

## Layout
- `Core/` lifecycle
- `DB/` registry + indexes
- `Data/` shipped Lua modules (generated)
- `Services/` search, filter, items, nav
- `UI/` modern frames only
- `tools/` offline converters/validators (Python)
- `docs/` state, architecture, tests

## Success bar
Addon loads and shows real linked loot without AtlasLoot installed.
