--[[
  TOXIQLOOT data – catalog counts after profession rebuild 2026-11-22.
  Unique items are approximate sums of distinct itemIds per category modules loaded by TOC.
]]

TOXIQLOOT.Catalog = {
  version = "1.1.0",
  uniqueItems = 6277, -- baseline AL integration; crafting now mostly spellIds
  byCategory = {
    collections = { entries = 27, groups = 77, itemLinks = 1234, uniqueItems = 1166 },
    crafting = { entries = 13, groups = 98, itemLinks = 2594, uniqueItems = 67, uniqueSpells = 2520 },
    dungeons = { entries = 34, groups = 372, itemLinks = 2210, uniqueItems = 1780 },
    factions = { entries = 9, groups = 29, itemLinks = 156, uniqueItems = 156 },
    pvp = { entries = 14, groups = 39, itemLinks = 1161, uniqueItems = 1153 },
    raids = { entries = 10, groups = 105, itemLinks = 1051, uniqueItems = 981 },
    world = { entries = 1, groups = 6, itemLinks = 62, uniqueItems = 62 },
  },
  notes = "Crafting modules use *_complete.lua (Wago 1.60.1.71037). PvP Theramore/Darkspear use *_complete.",
}
