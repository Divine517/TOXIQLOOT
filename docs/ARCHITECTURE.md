# Architecture

## Independence
TOXIQLOOT does not require `AtlasLootClassic` or any AtlasLoot module at runtime.
No calls to `_G.AtlasLoot`, no shared frames, no slash-relay.

## Layers
| Layer | Role |
|---|---|
| Core | Init, settings, slash, minimap |
| DB/Registry | Entry registration + indexes |
| Data | Shipped Lua loot modules |
| Services | Items, search, filter, nav |
| UI | Modern 3-pane window |

## Data model
`Registry:Add({ id, category, name, level?, status, source, groups = { { id, name, status, items = { { itemId, status } } } } })`

## UI
Left categories → middle entries → right item rows (quality ring, tooltip, chat link, favourites).
