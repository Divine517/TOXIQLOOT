--[[
  TOXIQLOOT data catalog – local development snapshot 2026-11-26.
  Counts are approximate (Registry after TOC load). Not a substitute for /tox stats ingame.
  Public GitHub release may still be 1.1.0; this file tracks the local 1.1.2 workspace.
]]

TOXIQLOOT.Catalog = {
  version = "1.1.2-local",
  uniqueItems = 6277, -- baseline AL integration; crafting is mostly spellIds
  byCategory = {
    collections = { entries = 27, groups = 77, itemLinks = 1234, uniqueItems = 1166 },
    -- Crafting: 13 *_effects_v1 + CraftableSets injection + ProfessionSpecs mid groups
    crafting = { entries = 13, groups = 98, itemLinks = 2594, uniqueItems = 67, uniqueSpells = 2526 },
    dungeons = { entries = 34, groups = 372, itemLinks = 2210, uniqueItems = 1780 },
    factions = { entries = 9, groups = 29, itemLinks = 156, uniqueItems = 156 },
    pvp = { entries = 14, groups = 39, itemLinks = 1161, uniqueItems = 1153 },
    raids = { entries = 10, groups = 105, itemLinks = 1051, uniqueItems = 981 },
    world = { entries = 1, groups = 6, itemLinks = 62, uniqueItems = 62 },
  },
  notes = "Crafting UI: Data/Crafting/*_effects_v1.lua (Spyglass+Wago categories) + CraftableSets_v1 + ProfessionSpecs_v1. Profession mats/badge: ProfessionDB_Forever (Wago 1.60.1.71037) Forever-first over Classic ProfessionDB. Drops: LootSources_Everloot. Prices: VendorBuyPrices_v3. Nav: UI/Main-nav3-dyn.lua. Public release may lag this local catalog.",
}
