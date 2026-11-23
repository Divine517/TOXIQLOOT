--[[
  TOXIQLOOT – Forever-observed drop rates (Everloot).
  Source: https://everloot.app/api/rollups/drops (+ /api/edges)
  Attribution: Data from Everloot (https://everloot.app), CC BY-SA 4.0.
  Licence: CC BY-SA 4.0 — ShareAlike applies to THIS data file.
  TOXIQLOOT addon code remains GPL-2.0-only; this attributed dataset is separable.
  dataAsOf: 2026-11-22T03:40:15.812Z
  importedAt: 2026-11-22T15:47:20Z
  rates: 2331  rows: 2331  items: 1009  kindKnown: 2120  skipped: 0
  Do not invent values. Do not present as official Blizzard drop rates.
]]

local _, ns = ...
ns.LootSources = ns.LootSources or {}
ns.LootSources.everloot = {
  dataAsOf = "2026-11-22T03:40:15.812Z",
  importedAt = "2026-11-22T15:47:20Z",
  attribution = {
    licence = "CC BY-SA 4.0",
    credit = "Data from Everloot (https://everloot.app), CC BY-SA 4.0.",
    source = "https://everloot.app/database/drops",
  },
  byItem = {
    [159] = {
      { sourceId = 1506, sourceKind = "npc", chance = 7.1429, sampleSize = 14, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 251448, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Al'Aketh Neophyte" },
    },
    [414] = {
      { sourceId = 95, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 590, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2849, sourceKind = "unknown", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Battered Chest" },
    },
    [422] = {
      { sourceId = 2266, sourceKind = "npc", chance = 7.5472, sampleSize = 53, drops = 4, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmer" },
      { sourceId = 2268, sourceKind = "npc", chance = 2.0000, sampleSize = 50, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Footman" },
      { sourceId = 2360, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmhand" },
      { sourceId = 2269, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Miner" },
      { sourceId = 2265, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Apprentice Blacksmith" },
      { sourceId = 2244, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Shadow Mage" },
      { sourceId = 2387, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Councilman" },
      { sourceId = 2404, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3698, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Food Crate" },
      { sourceId = 3715, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Alliance Chest" },
    },
    [555] = {
      { sourceId = 199, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [556] = {
      { sourceId = 428, sourceKind = "npc", chance = 1.8182, sampleSize = 55, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dire Condor" },
    },
    [723] = {
      { sourceId = 454, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [725] = {
      { sourceId = 500, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [730] = {
      { sourceId = 1024, sourceKind = "npc", chance = 31.2500, sampleSize = 16, drops = 5, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bluegill Murloc" },
      { sourceId = 1418, sourceKind = "npc", chance = 46.1538, sampleSize = 13, drops = 6, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bluegill Raider" },
      { sourceId = 1025, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bluegill Puddlejumper" },
      { sourceId = 4819, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1909, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Vile Fin Lakestalker" },
      { sourceId = 4820, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [732] = {
      { sourceId = 114, sourceKind = "npc", chance = 87.5000, sampleSize = 8, drops = 7, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 480, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [765] = {
      { sourceId = 1040, sourceKind = "npc", chance = 8.0000, sampleSize = 25, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 656161, sourceKind = "unknown", chance = 100.0000, sampleSize = 3, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [766] = {
      { sourceId = 1135, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wendigo" },
    },
    [768] = {
      { sourceId = 1397, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 251707, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ornery Galestrider" },
    },
    [769] = {
      { sourceId = 255851, sourceKind = "npc", chance = 34.4828, sampleSize = 29, drops = 10, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Brochepâle adulte" },
      { sourceId = 454, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [770] = {
      { sourceId = 1082, sourceKind = "npc", chance = 90.0000, sampleSize = 20, drops = 18, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sawtooth Crocolisk" },
      { sourceId = 1417, sourceKind = "npc", chance = 42.8571, sampleSize = 14, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Young Wetlands Crocolisk" },
      { sourceId = 1400, sourceKind = "npc", chance = 50.0000, sampleSize = 8, drops = 4, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wetlands Crocolisk" },
      { sourceId = 2089, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4342, sourceKind = "npc", chance = 75.0000, sampleSize = 4, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Drywallow Vicejaw" },
      { sourceId = 260796, sourceKind = "npc", chance = 75.0000, sampleSize = 4, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1150, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "River Crocolisk" },
      { sourceId = 259046, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Freshwater Crocolisk" },
      { sourceId = 4343, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Drywallow Snapper" },
      { sourceId = 1151, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Saltwater Crocolisk" },
      { sourceId = 260797, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [771] = {
      { sourceId = 454, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [774] = {
      { sourceId = 480, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [785] = {
      { sourceId = 1040, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3727, sourceKind = "unknown", chance = 100.0000, sampleSize = 13, drops = 13, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mageroyal" },
      { sourceId = 1620, sourceKind = "unknown", chance = 100.0000, sampleSize = 3, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mageroyal" },
      { sourceId = 2852, sourceKind = "unknown", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
    },
    [789] = {
      { sourceId = 3456, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Razormane Pathfinder" },
      { sourceId = 1259, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Gobbler" },
      { sourceId = 4065, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Sentry" },
    },
    [790] = {
      { sourceId = 4022, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Harpy" },
    },
    [805] = {
      { sourceId = 256092, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Shadowgale Shriekling" },
    },
    [814] = {
      { sourceId = 1032, sourceKind = "npc", chance = 25.0000, sampleSize = 8, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Black Ooze" },
      { sourceId = 480, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 271749, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [818] = {
      { sourceId = 480, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [829] = {
      { sourceId = 481, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [841] = {
      { sourceId = 290, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Furlbrow's Wardrobe" },
    },
    [856] = {
      { sourceId = 2849, sourceKind = "unknown", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Battered Chest" },
    },
    [858] = {
      { sourceId = 106319, sourceKind = "unknown", chance = 66.6667, sampleSize = 3, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2849, sourceKind = "unknown", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Battered Chest" },
    },
    [863] = {
      { sourceId = 258792, sourceKind = "npc", chance = 4.5455, sampleSize = 22, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 259979, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [865] = {
      { sourceId = 4532, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [878] = {
      { sourceId = 4040, sourceKind = "npc", chance = 20.0000, sampleSize = 10, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Cave Stalker" },
      { sourceId = 3821, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wildthorn Lurker" },
      { sourceId = 1111, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Leech Stalker" },
      { sourceId = 2563, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Plains Creeper" },
    },
    [921] = {
      { sourceId = 1562, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Marshal Haggard's Chest" },
    },
    [929] = {
      { sourceId = 3752, sourceKind = "npc", chance = 4.1667, sampleSize = 24, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Xavian Rogue" },
      { sourceId = 1007, sourceKind = "npc", chance = 11.7647, sampleSize = 17, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Gnoll" },
      { sourceId = 2360, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmhand" },
      { sourceId = 4025, sourceKind = "npc", chance = 13.3333, sampleSize = 15, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Ambusher" },
      { sourceId = 4054, sourceKind = "npc", chance = 16.6667, sampleSize = 12, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Laughing Sister" },
      { sourceId = 3755, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Xavian Felsworn" },
      { sourceId = 1032, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Black Ooze" },
      { sourceId = 615, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Tracker" },
      { sourceId = 3754, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Xavian Betrayer" },
      { sourceId = 437, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Renegade" },
      { sourceId = 3375, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bael'dun Foreman" },
      { sourceId = 4531, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 75299, sourceKind = "object", chance = 25.0000, sampleSize = 4, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 255072, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2855, sourceKind = "object", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 4028, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Charred Ancient" },
      { sourceId = 247016, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 255068, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2852, sourceKind = "unknown", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 3377, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bael'dun Rifleman" },
      { sourceId = 3765, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bleakheart Satyr" },
      { sourceId = 4490, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Grenka Bloodscreech" },
    },
    [932] = {
      { sourceId = 3864, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [954] = {
      { sourceId = 2266, sourceKind = "npc", chance = 1.8868, sampleSize = 53, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmer" },
      { sourceId = 1040, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1169, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1015] = {
      { sourceId = 3862, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3825, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ghostpaw Alpha" },
      { sourceId = 3861, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1074] = {
      { sourceId = 4378, sourceKind = "npc", chance = 45.4545, sampleSize = 11, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4376, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4411, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3821, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wildthorn Lurker" },
      { sourceId = 2565, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Giant Plains Creeper" },
      { sourceId = 260803, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highland Spider" },
    },
    [1080] = {
      { sourceId = 428, sourceKind = "npc", chance = 40.0000, sampleSize = 55, drops = 22, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dire Condor" },
    },
    [1081] = {
      { sourceId = 4040, sourceKind = "npc", chance = 40.0000, sampleSize = 10, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Cave Stalker" },
      { sourceId = 3821, sourceKind = "npc", chance = 50.0000, sampleSize = 6, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wildthorn Lurker" },
      { sourceId = 1111, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Leech Stalker" },
      { sourceId = 2350, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Forest Moss Creeper" },
      { sourceId = 2565, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Giant Plains Creeper" },
      { sourceId = 4007, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Deepmoss Venomspitter" },
      { sourceId = 3820, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wildthorn Venomspitter" },
      { sourceId = 3819, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wildthorn Stalker" },
      { sourceId = 1195, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2563, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Plains Creeper" },
    },
    [1179] = {
      { sourceId = 3989, sourceKind = "npc", chance = 4.7619, sampleSize = 21, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Venture Co. Logger" },
      { sourceId = 3991, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Venture Co. Deforester" },
      { sourceId = 2849, sourceKind = "unknown", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Battered Chest" },
      { sourceId = 5761, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 106319, sourceKind = "unknown", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1181] = {
      { sourceId = 251918, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highlands Bandit" },
      { sourceId = 252664, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Al'Aketh Stormchaser" },
      { sourceId = 252820, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bandit Highwayman" },
      { sourceId = 252802, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hungry Bandit" },
    },
    [1205] = {
      { sourceId = 2266, sourceKind = "npc", chance = 1.8868, sampleSize = 53, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmer" },
      { sourceId = 2268, sourceKind = "npc", chance = 2.0000, sampleSize = 50, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Footman" },
      { sourceId = 3999, sourceKind = "npc", chance = 3.8462, sampleSize = 26, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Windshear Digger" },
      { sourceId = 4022, sourceKind = "npc", chance = 8.0000, sampleSize = 25, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Harpy" },
      { sourceId = 1040, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3763, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Felmusk Shadowstalker" },
      { sourceId = 2360, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmhand" },
      { sourceId = 4025, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Ambusher" },
      { sourceId = 1418, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bluegill Raider" },
      { sourceId = 2261, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Watchman" },
      { sourceId = 1011, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Trapper" },
      { sourceId = 4093, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galak Wrangler" },
      { sourceId = 2373, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3759, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Felmusk Rogue" },
      { sourceId = 2244, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Shadow Mage" },
      { sourceId = 4099, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galak Marauder" },
      { sourceId = 247016, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 275046, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3806, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Forsaken Infiltrator" },
      { sourceId = 4519, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 12897, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Silverwing Warrior" },
      { sourceId = 3659, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Barrel of Melon Juice" },
      { sourceId = 3715, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Alliance Chest" },
      { sourceId = 74448, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1206] = {
      { sourceId = 4809, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 255071, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1210] = {
      { sourceId = 3991, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Venture Co. Deforester" },
    },
    [1288] = {
      { sourceId = 4040, sourceKind = "npc", chance = 20.0000, sampleSize = 10, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Cave Stalker" },
      { sourceId = 3821, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wildthorn Lurker" },
      { sourceId = 1111, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Leech Stalker" },
      { sourceId = 2349, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1292] = {
      { sourceId = 3886, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1366] = {
      { sourceId = 1667, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1367] = {
      { sourceId = 1506, sourceKind = "npc", chance = 7.1429, sampleSize = 14, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1369] = {
      { sourceId = 1134, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1372] = {
      { sourceId = 1506, sourceKind = "npc", chance = 7.1429, sampleSize = 14, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1374] = {
      { sourceId = 1505, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 251245, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Prideclaw" },
    },
    [1376] = {
      { sourceId = 1504, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1378] = {
      { sourceId = 1506, sourceKind = "npc", chance = 7.1429, sampleSize = 14, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1411] = {
      { sourceId = 251918, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highlands Bandit" },
      { sourceId = 252665, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Al'Aketh Footsoldier" },
    },
    [1412] = {
      { sourceId = 256092, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Shadowgale Shriekling" },
    },
    [1417] = {
      { sourceId = 252820, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bandit Highwayman" },
    },
    [1419] = {
      { sourceId = 252820, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bandit Highwayman" },
      { sourceId = 251676, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wind Hollow" },
    },
    [1420] = {
      { sourceId = 270201, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Al'Aketh Brawler" },
    },
    [1429] = {
      { sourceId = 256092, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Shadowgale Shriekling" },
    },
    [1464] = {
      { sourceId = 428, sourceKind = "npc", chance = 10.9091, sampleSize = 55, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dire Condor" },
      { sourceId = 2831, sourceKind = "npc", chance = 25.0000, sampleSize = 12, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Giant Buzzard" },
      { sourceId = 2580, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elder Mesa Buzzard" },
      { sourceId = 263343, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4692, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dread Swoop" },
      { sourceId = 4693, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dread Flyer" },
    },
    [1468] = {
      { sourceId = 1024, sourceKind = "npc", chance = 25.0000, sampleSize = 16, drops = 4, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bluegill Murloc" },
      { sourceId = 1418, sourceKind = "npc", chance = 23.0769, sampleSize = 13, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bluegill Raider" },
      { sourceId = 1025, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bluegill Puddlejumper" },
      { sourceId = 1259, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Gobbler" },
    },
    [1475] = {
      { sourceId = 4007, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Deepmoss Venomspitter" },
    },
    [1476] = {
      { sourceId = 1505, sourceKind = "npc", chance = 41.6667, sampleSize = 12, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1477] = {
      { sourceId = 696, sourceKind = "npc", chance = 3.7037, sampleSize = 27, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Lanceur de haches Skullsplitter" },
      { sourceId = 4834, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1485] = {
      { sourceId = 2266, sourceKind = "npc", chance = 5.6604, sampleSize = 53, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmer" },
      { sourceId = 2451, sourceKind = "npc", chance = 5.2632, sampleSize = 19, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Farmer Kalaba" },
    },
    [1495] = {
      { sourceId = 117, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1498] = {
      { sourceId = 114, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 117, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1499] = {
      { sourceId = 252664, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Al'Aketh Stormchaser" },
    },
    [1501] = {
      { sourceId = 589, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1509] = {
      { sourceId = 114, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1510] = {
      { sourceId = 500, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1512] = {
      { sourceId = 250927, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Shadowgale Ursera" },
    },
    [1520] = {
      { sourceId = 667, sourceKind = "npc", chance = 28.1250, sampleSize = 32, drops = 9, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Guerrier Skullsplitter" },
      { sourceId = 669, sourceKind = "npc", chance = 20.6897, sampleSize = 29, drops = 6, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur Skullsplitter" },
      { sourceId = 780, sourceKind = "npc", chance = 28.5714, sampleSize = 28, drops = 8, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mystique Skullsplitter" },
      { sourceId = 696, sourceKind = "npc", chance = 25.9259, sampleSize = 27, drops = 7, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Lanceur de haches Skullsplitter" },
      { sourceId = 782, sourceKind = "npc", chance = 31.2500, sampleSize = 16, drops = 5, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Eclaireur Skullsplitter" },
      { sourceId = 587, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodscalp Warrior" },
      { sourceId = 783, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Berserker Skullsplitter" },
      { sourceId = 784, sourceKind = "npc", chance = 25.0000, sampleSize = 8, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Belluaire Skullsplitter" },
      { sourceId = 697, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodscalp Shaman" },
      { sourceId = 781, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur de têtes Skullsplitter" },
      { sourceId = 670, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sorcier-docteur Skullsplitter" },
      { sourceId = 672, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur d’esprit Skullsplitter" },
      { sourceId = 1059, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ana'thek le Cruel" },
    },
    [1524] = {
      { sourceId = 667, sourceKind = "npc", chance = 31.2500, sampleSize = 32, drops = 10, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Guerrier Skullsplitter" },
      { sourceId = 669, sourceKind = "npc", chance = 13.7931, sampleSize = 29, drops = 4, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur Skullsplitter" },
      { sourceId = 780, sourceKind = "npc", chance = 17.8571, sampleSize = 28, drops = 5, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mystique Skullsplitter" },
      { sourceId = 696, sourceKind = "npc", chance = 22.2222, sampleSize = 27, drops = 6, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Lanceur de haches Skullsplitter" },
      { sourceId = 782, sourceKind = "npc", chance = 18.7500, sampleSize = 16, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Eclaireur Skullsplitter" },
      { sourceId = 783, sourceKind = "npc", chance = 20.0000, sampleSize = 10, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Berserker Skullsplitter" },
      { sourceId = 784, sourceKind = "npc", chance = 37.5000, sampleSize = 8, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Belluaire Skullsplitter" },
      { sourceId = 781, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur de têtes Skullsplitter" },
      { sourceId = 672, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur d’esprit Skullsplitter" },
    },
    [1528] = {
      { sourceId = 2724, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sack of Oats" },
    },
    [1529] = {
      { sourceId = 667, sourceKind = "npc", chance = 3.1250, sampleSize = 32, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Guerrier Skullsplitter" },
      { sourceId = 2359, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elemental Slave" },
      { sourceId = 4538, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 6426, sourceKind = "npc", chance = 5.5556, sampleSize = 18, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2566, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Boulderfist Brute" },
    },
    [1532] = {
      { sourceId = 671, sourceKind = "npc", chance = 61.1111, sampleSize = 18, drops = 11, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1625] = {
      { sourceId = 256795, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Fanatique du Crépuscule" },
    },
    [1630] = {
      { sourceId = 674, sourceKind = "npc", chance = 38.8889, sampleSize = 18, drops = 7, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 677, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1640] = {
      { sourceId = 258687, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1645] = {
      { sourceId = 782, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Eclaireur Skullsplitter" },
      { sourceId = 4149, sourceKind = "unknown", chance = 40.0000, sampleSize = 5, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 258102, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1686] = {
      { sourceId = 684, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 772, sourceKind = "npc", chance = 18.1818, sampleSize = 11, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1085, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elder Stranglethorn Tiger" },
      { sourceId = 767, sourceKind = "npc", chance = 28.5714, sampleSize = 7, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2406, sourceKind = "npc", chance = 66.6667, sampleSize = 6, drops = 4, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mountain Lion" },
    },
    [1687] = {
      { sourceId = 1085, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elder Stranglethorn Tiger" },
      { sourceId = 682, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Stranglethorn Tiger" },
      { sourceId = 2407, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1688] = {
      { sourceId = 684, sourceKind = "npc", chance = 25.0000, sampleSize = 12, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 772, sourceKind = "npc", chance = 18.1818, sampleSize = 11, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 767, sourceKind = "npc", chance = 71.4286, sampleSize = 7, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2732, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ridge Huntress" },
    },
    [1696] = {
      { sourceId = 2561, sourceKind = "npc", chance = 24.1379, sampleSize = 29, drops = 7, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highland Fleshstalker" },
    },
    [1697] = {
      { sourceId = 260800, sourceKind = "npc", chance = 20.0000, sampleSize = 10, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 260799, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 260801, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1015, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highland Raptor" },
      { sourceId = 1022, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mottled Scytheclaw" },
    },
    [1701] = {
      { sourceId = 4044, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackened Basilisk" },
      { sourceId = 4147, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Saltstone Basilisk" },
      { sourceId = 688, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Stone Maw Basilisk" },
    },
    [1702] = {
      { sourceId = 4041, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scorched Basilisk" },
    },
    [1705] = {
      { sourceId = 4025, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Ambusher" },
      { sourceId = 2373, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4421, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 269134, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 103711, sourceKind = "unknown", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Tin Vein" },
    },
    [1707] = {
      { sourceId = 2271, sourceKind = "npc", chance = 12.0000, sampleSize = 25, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dalaran Shield Guard" },
      { sourceId = 4287, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2242, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Spy" },
      { sourceId = 4299, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4283, sourceKind = "npc", chance = 14.2857, sampleSize = 14, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scarlet Sentry" },
      { sourceId = 937, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Kurzen Jungle Fighter" },
      { sourceId = 940, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Kurzen Medicine Man" },
      { sourceId = 2319, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Wizard" },
      { sourceId = 2358, sourceKind = "npc", chance = 22.2222, sampleSize = 9, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2247, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Enforcer" },
      { sourceId = 6487, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4282, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1708] = {
      { sourceId = 4308, sourceKind = "npc", chance = 10.0000, sampleSize = 30, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2893, sourceKind = "npc", chance = 9.5238, sampleSize = 21, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4287, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 6426, sourceKind = "npc", chance = 11.1111, sampleSize = 18, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 674, sourceKind = "npc", chance = 5.5556, sampleSize = 18, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2242, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Spy" },
      { sourceId = 4283, sourceKind = "npc", chance = 7.1429, sampleSize = 14, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scarlet Sentry" },
      { sourceId = 597, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 940, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Kurzen Medicine Man" },
      { sourceId = 2319, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Wizard" },
      { sourceId = 587, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodscalp Warrior" },
      { sourceId = 694, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodscalp Axe Thrower" },
      { sourceId = 2555, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Witherbark Witch Doctor" },
      { sourceId = 11561, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Undead Ravager" },
      { sourceId = 4654, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 263196, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2857, sourceKind = "object", chance = 60.0000, sampleSize = 5, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 2248, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Cave Yeti" },
      { sourceId = 2855, sourceKind = "object", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 3706, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Barrel of Sweet Nectar" },
      { sourceId = 3985, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1710] = {
      { sourceId = 780, sourceKind = "npc", chance = 3.5714, sampleSize = 28, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mystique Skullsplitter" },
      { sourceId = 2271, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dalaran Shield Guard" },
      { sourceId = 2242, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Spy" },
      { sourceId = 2319, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Wizard" },
      { sourceId = 4291, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2250, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mountain Yeti" },
      { sourceId = 1144, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosh'Ogg Witch Doctor" },
      { sourceId = 2857, sourceKind = "object", chance = 40.0000, sampleSize = 5, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 4149, sourceKind = "unknown", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 4296, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2855, sourceKind = "object", chance = 66.6667, sampleSize = 3, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 2721, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Forsaken Bodyguard" },
    },
    [1712] = {
      { sourceId = 2268, sourceKind = "npc", chance = 2.0000, sampleSize = 50, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Footman" },
      { sourceId = 3752, sourceKind = "npc", chance = 4.1667, sampleSize = 24, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Xavian Rogue" },
      { sourceId = 3762, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Felmusk Felsworn" },
      { sourceId = 2269, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Miner" },
      { sourceId = 2265, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Apprentice Blacksmith" },
      { sourceId = 4788, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Fallenroot Satyr" },
    },
    [1725] = {
      { sourceId = 75299, sourceKind = "object", chance = 25.0000, sampleSize = 4, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1733] = {
      { sourceId = 504, sourceKind = "npc", chance = 25.0000, sampleSize = 8, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1742] = {
      { sourceId = 3456, sourceKind = "npc", chance = 33.3333, sampleSize = 6, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Razormane Pathfinder" },
    },
    [1746] = {
      { sourceId = 4805, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1747] = {
      { sourceId = 4054, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Laughing Sister" },
    },
    [1748] = {
      { sourceId = 2266, sourceKind = "npc", chance = 1.8868, sampleSize = 53, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmer" },
      { sourceId = 3873, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1749] = {
      { sourceId = 1040, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1750] = {
      { sourceId = 4054, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Laughing Sister" },
    },
    [1753] = {
      { sourceId = 4003, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Windshear Geomancer" },
    },
    [1755] = {
      { sourceId = 4623, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1757] = {
      { sourceId = 2268, sourceKind = "npc", chance = 2.0000, sampleSize = 50, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Footman" },
      { sourceId = 246664, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1759] = {
      { sourceId = 246888, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1770] = {
      { sourceId = 3853, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1772] = {
      { sourceId = 2266, sourceKind = "npc", chance = 1.8868, sampleSize = 53, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmer" },
      { sourceId = 4820, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1774] = {
      { sourceId = 2266, sourceKind = "npc", chance = 1.8868, sampleSize = 53, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmer" },
      { sourceId = 2267, sourceKind = "npc", chance = 2.0000, sampleSize = 50, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Peasant" },
    },
    [1775] = {
      { sourceId = 3999, sourceKind = "npc", chance = 3.8462, sampleSize = 26, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Windshear Digger" },
      { sourceId = 3887, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1776] = {
      { sourceId = 4802, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackfathom Tide Priestess" },
    },
    [1777] = {
      { sourceId = 2266, sourceKind = "npc", chance = 1.8868, sampleSize = 53, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmer" },
      { sourceId = 4054, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Laughing Sister" },
      { sourceId = 4810, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3715, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Alliance Chest" },
    },
    [1778] = {
      { sourceId = 2266, sourceKind = "npc", chance = 1.8868, sampleSize = 53, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmer" },
      { sourceId = 1008, sourceKind = "npc", chance = 7.1429, sampleSize = 14, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Mongrel" },
      { sourceId = 615, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Tracker" },
      { sourceId = 4437, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1780] = {
      { sourceId = 260799, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1782] = {
      { sourceId = 3757, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Xavian Hellcaller" },
    },
    [1783] = {
      { sourceId = 3755, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Xavian Felsworn" },
    },
    [1784] = {
      { sourceId = 3932, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodtooth Guard" },
    },
    [1792] = {
      { sourceId = 3717, sourceKind = "npc", chance = 7.1429, sampleSize = 14, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wrathtail Sorceress" },
    },
    [1797] = {
      { sourceId = 3762, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Felmusk Felsworn" },
    },
    [1798] = {
      { sourceId = 4023, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Roguefeather" },
    },
    [1799] = {
      { sourceId = 6132, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Razorfen Servitor" },
    },
    [1801] = {
      { sourceId = 3458, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Razormane Seer" },
    },
    [1804] = {
      { sourceId = 3919, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Withered Ancient" },
    },
    [1805] = {
      { sourceId = 4442, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2387, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Councilman" },
    },
    [1808] = {
      { sourceId = 2269, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Miner" },
      { sourceId = 246602, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1809] = {
      { sourceId = 260800, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4541, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1811] = {
      { sourceId = 1169, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1813] = {
      { sourceId = 3840, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3851, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3914, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1818] = {
      { sourceId = 4026, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Windcaller" },
      { sourceId = 4093, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galak Wrangler" },
      { sourceId = 4812, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1819] = {
      { sourceId = 2451, sourceKind = "npc", chance = 5.2632, sampleSize = 19, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Farmer Kalaba" },
      { sourceId = 2403, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Farmer Getz" },
    },
    [1820] = {
      { sourceId = 2360, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmhand" },
      { sourceId = 1032, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Black Ooze" },
    },
    [1821] = {
      { sourceId = 4022, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Harpy" },
      { sourceId = 4025, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Ambusher" },
      { sourceId = 485, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Outrunner" },
      { sourceId = 4788, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Fallenroot Satyr" },
    },
    [1822] = {
      { sourceId = 3999, sourceKind = "npc", chance = 3.8462, sampleSize = 26, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Windshear Digger" },
      { sourceId = 1040, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4003, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Windshear Geomancer" },
    },
    [1823] = {
      { sourceId = 3458, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Razormane Seer" },
    },
    [1824] = {
      { sourceId = 3859, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1825] = {
      { sourceId = 4306, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2374, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Torn Fin Muckdweller" },
    },
    [1826] = {
      { sourceId = 255066, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2448, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Clerk Horrace Whitesteed" },
    },
    [1827] = {
      { sourceId = 3763, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Felmusk Shadowstalker" },
      { sourceId = 260800, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4440, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4424, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1829] = {
      { sourceId = 4428, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 246683, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [1831] = {
      { sourceId = 4100, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Screeching Harpy" },
    },
    [2005] = {
      { sourceId = 57, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Moon Over the Vale" },
    },
    [2006] = {
      { sourceId = 58, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Gri'lek the Wanderer" },
    },
    [2007] = {
      { sourceId = 52, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Fall of Gurubashi" },
    },
    [2008] = {
      { sourceId = 54, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "The Emperor's Tomb" },
    },
    [2070] = {
      { sourceId = 1506, sourceKind = "npc", chance = 7.1429, sampleSize = 14, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2077] = {
      { sourceId = 4515, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2080] = {
      { sourceId = 2251, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Giant Yeti" },
    },
    [2143] = {
      { sourceId = 19018, sourceKind = "unknown", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2215] = {
      { sourceId = 252664, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Al'Aketh Stormchaser" },
    },
    [2219] = {
      { sourceId = 1040, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3877, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2222] = {
      { sourceId = 4293, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3932, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodtooth Guard" },
      { sourceId = 4519, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2236] = {
      { sourceId = 260797, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2251] = {
      { sourceId = 4040, sourceKind = "npc", chance = 30.0000, sampleSize = 10, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Cave Stalker" },
      { sourceId = 3821, sourceKind = "npc", chance = 33.3333, sampleSize = 6, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wildthorn Lurker" },
      { sourceId = 1111, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Leech Stalker" },
      { sourceId = 2565, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Giant Plains Creeper" },
      { sourceId = 2350, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Forest Moss Creeper" },
      { sourceId = 3819, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wildthorn Stalker" },
      { sourceId = 2563, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Plains Creeper" },
    },
    [2287] = {
      { sourceId = 500, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 106319, sourceKind = "unknown", chance = 66.6667, sampleSize = 3, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2289] = {
      { sourceId = 697, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodscalp Shaman" },
    },
    [2290] = {
      { sourceId = 4100, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Screeching Harpy" },
    },
    [2295] = {
      { sourceId = 255851, sourceKind = "npc", chance = 13.7931, sampleSize = 29, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Brochepâle adulte" },
      { sourceId = 4511, sourceKind = "npc", chance = 33.3333, sampleSize = 18, drops = 6, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4514, sourceKind = "npc", chance = 12.5000, sampleSize = 16, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4512, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2299] = {
      { sourceId = 75299, sourceKind = "object", chance = 25.0000, sampleSize = 4, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2318] = {
      { sourceId = 1693, sourceKind = "npc", chance = 5.2632, sampleSize = 19, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2319] = {
      { sourceId = 686, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 75299, sourceKind = "object", chance = 25.0000, sampleSize = 4, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 856, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Young Lashtail Raptor" },
      { sourceId = 2852, sourceKind = "unknown", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
    },
    [2378] = {
      { sourceId = 202, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Skeletal Horror" },
    },
    [2447] = {
      { sourceId = 656160, sourceKind = "unknown", chance = 100.0000, sampleSize = 4, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1618, sourceKind = "unknown", chance = 100.0000, sampleSize = 3, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3724, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Peacebloom" },
    },
    [2449] = {
      { sourceId = 1040, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1619, sourceKind = "unknown", chance = 100.0000, sampleSize = 6, drops = 6, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3726, sourceKind = "unknown", chance = 100.0000, sampleSize = 4, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Earthroot" },
      { sourceId = 106319, sourceKind = "unknown", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3784, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Shadethicket Bark Ripper" },
      { sourceId = 765, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2450] = {
      { sourceId = 1621, sourceKind = "unknown", chance = 100.0000, sampleSize = 6, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Briarthorn" },
      { sourceId = 3729, sourceKind = "unknown", chance = 100.0000, sampleSize = 4, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Briarthorn" },
      { sourceId = 4028, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Charred Ancient" },
      { sourceId = 3715, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Alliance Chest" },
      { sourceId = 4029, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackened Ancient" },
    },
    [2452] = {
      { sourceId = 3782, sourceKind = "npc", chance = 25.0000, sampleSize = 8, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Shadethicket Stone Mover" },
      { sourceId = 1621, sourceKind = "unknown", chance = 50.0000, sampleSize = 6, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Briarthorn" },
      { sourceId = 3729, sourceKind = "unknown", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Briarthorn" },
      { sourceId = 5761, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2455] = {
      { sourceId = 117, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 500, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 106319, sourceKind = "unknown", chance = 66.6667, sampleSize = 3, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2466] = {
      { sourceId = 780, sourceKind = "npc", chance = 10.7143, sampleSize = 28, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mystique Skullsplitter" },
    },
    [2555] = {
      { sourceId = 3112, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2589] = {
      { sourceId = 2266, sourceKind = "npc", chance = 3.7736, sampleSize = 53, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmer" },
      { sourceId = 2268, sourceKind = "npc", chance = 10.0000, sampleSize = 50, drops = 5, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Footman" },
      { sourceId = 2267, sourceKind = "npc", chance = 8.0000, sampleSize = 50, drops = 4, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Peasant" },
      { sourceId = 4022, sourceKind = "npc", chance = 8.0000, sampleSize = 25, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Harpy" },
      { sourceId = 3374, sourceKind = "npc", chance = 9.0909, sampleSize = 22, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bael'dun Excavator" },
      { sourceId = 3989, sourceKind = "npc", chance = 4.7619, sampleSize = 21, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Venture Co. Logger" },
      { sourceId = 2451, sourceKind = "npc", chance = 10.5263, sampleSize = 19, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Farmer Kalaba" },
      { sourceId = 1010, sourceKind = "npc", chance = 11.7647, sampleSize = 17, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Fenrunner" },
      { sourceId = 1007, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Gnoll" },
      { sourceId = 2360, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmhand" },
      { sourceId = 3991, sourceKind = "npc", chance = 13.3333, sampleSize = 15, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Venture Co. Deforester" },
      { sourceId = 1506, sourceKind = "npc", chance = 42.8571, sampleSize = 14, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1008, sourceKind = "npc", chance = 7.1429, sampleSize = 14, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Mongrel" },
      { sourceId = 3762, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Felmusk Felsworn" },
      { sourceId = 2260, sourceKind = "npc", chance = 16.6667, sampleSize = 12, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Rogue" },
      { sourceId = 252664, sourceKind = "npc", chance = 18.1818, sampleSize = 11, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Al'Aketh Stormchaser" },
      { sourceId = 1011, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Trapper" },
      { sourceId = 2103, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dragonmaw Scout" },
      { sourceId = 4024, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Slayer" },
      { sourceId = 95, sourceKind = "npc", chance = 66.6667, sampleSize = 9, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 504, sourceKind = "npc", chance = 87.5000, sampleSize = 8, drops = 7, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 117, sourceKind = "npc", chance = 75.0000, sampleSize = 8, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2244, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Shadow Mage" },
      { sourceId = 4023, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Roguefeather" },
      { sourceId = 500, sourceKind = "npc", chance = 100.0000, sampleSize = 7, drops = 7, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 255069, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4798, sourceKind = "npc", chance = 33.3333, sampleSize = 6, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3875, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3988, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Venture Co. Operator" },
      { sourceId = 485, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Outrunner" },
      { sourceId = 590, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1397, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 502, sourceKind = "npc", chance = 100.0000, sampleSize = 3, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Benny Blaanco" },
      { sourceId = 3378, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bael'dun Officer" },
      { sourceId = 3392, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Prospector Khazgorm" },
      { sourceId = 4811, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 252665, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Al'Aketh Footsoldier" },
      { sourceId = 481, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1181, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mo'grosh Shaman" },
      { sourceId = 3111, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3377, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bael'dun Rifleman" },
      { sourceId = 4810, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 252068, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Al'Aketh Stormcaller" },
      { sourceId = 2044, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 251966, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Commander Cyclas" },
    },
    [2592] = {
      { sourceId = 2266, sourceKind = "npc", chance = 18.8679, sampleSize = 53, drops = 10, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmer" },
      { sourceId = 2267, sourceKind = "npc", chance = 32.0000, sampleSize = 50, drops = 16, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Peasant" },
      { sourceId = 2268, sourceKind = "npc", chance = 12.0000, sampleSize = 50, drops = 6, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Footman" },
      { sourceId = 4308, sourceKind = "npc", chance = 3.3333, sampleSize = 30, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3999, sourceKind = "npc", chance = 26.9231, sampleSize = 26, drops = 7, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Windshear Digger" },
      { sourceId = 4022, sourceKind = "npc", chance = 16.0000, sampleSize = 25, drops = 4, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Harpy" },
      { sourceId = 3752, sourceKind = "npc", chance = 12.5000, sampleSize = 24, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Xavian Rogue" },
      { sourceId = 3374, sourceKind = "npc", chance = 18.1818, sampleSize = 22, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bael'dun Excavator" },
      { sourceId = 3989, sourceKind = "npc", chance = 19.0476, sampleSize = 21, drops = 4, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Venture Co. Logger" },
      { sourceId = 3763, sourceKind = "npc", chance = 20.0000, sampleSize = 20, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Felmusk Shadowstalker" },
      { sourceId = 4287, sourceKind = "npc", chance = 10.0000, sampleSize = 20, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4442, sourceKind = "npc", chance = 10.0000, sampleSize = 20, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2451, sourceKind = "npc", chance = 10.5263, sampleSize = 19, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Farmer Kalaba" },
      { sourceId = 6426, sourceKind = "npc", chance = 11.1111, sampleSize = 18, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1010, sourceKind = "npc", chance = 29.4118, sampleSize = 17, drops = 5, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Fenrunner" },
      { sourceId = 2360, sourceKind = "npc", chance = 23.5294, sampleSize = 17, drops = 4, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmhand" },
      { sourceId = 4026, sourceKind = "npc", chance = 23.5294, sampleSize = 17, drops = 4, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Windcaller" },
      { sourceId = 1007, sourceKind = "npc", chance = 11.7647, sampleSize = 17, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Gnoll" },
      { sourceId = 2344, sourceKind = "npc", chance = 11.7647, sampleSize = 17, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1012, sourceKind = "npc", chance = 12.5000, sampleSize = 16, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Brute" },
      { sourceId = 4299, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3991, sourceKind = "npc", chance = 26.6667, sampleSize = 15, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Venture Co. Deforester" },
      { sourceId = 4025, sourceKind = "npc", chance = 13.3333, sampleSize = 15, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Ambusher" },
      { sourceId = 4623, sourceKind = "npc", chance = 13.3333, sampleSize = 15, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1008, sourceKind = "npc", chance = 42.8571, sampleSize = 14, drops = 6, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Mongrel" },
      { sourceId = 4283, sourceKind = "npc", chance = 7.1429, sampleSize = 14, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scarlet Sentry" },
      { sourceId = 2261, sourceKind = "npc", chance = 46.1538, sampleSize = 13, drops = 6, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Watchman" },
      { sourceId = 3762, sourceKind = "npc", chance = 15.3846, sampleSize = 13, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Felmusk Felsworn" },
      { sourceId = 2260, sourceKind = "npc", chance = 41.6667, sampleSize = 12, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Rogue" },
      { sourceId = 4054, sourceKind = "npc", chance = 41.6667, sampleSize = 12, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Laughing Sister" },
      { sourceId = 435, sourceKind = "npc", chance = 36.3636, sampleSize = 11, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Champion" },
      { sourceId = 1011, sourceKind = "npc", chance = 18.1818, sampleSize = 11, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Trapper" },
      { sourceId = 2265, sourceKind = "npc", chance = 18.1818, sampleSize = 11, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Apprentice Blacksmith" },
      { sourceId = 4093, sourceKind = "npc", chance = 18.1818, sampleSize = 11, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galak Wrangler" },
      { sourceId = 694, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodscalp Axe Thrower" },
      { sourceId = 2103, sourceKind = "npc", chance = 50.0000, sampleSize = 10, drops = 5, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dragonmaw Scout" },
      { sourceId = 4024, sourceKind = "npc", chance = 40.0000, sampleSize = 10, drops = 4, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Slayer" },
      { sourceId = 3755, sourceKind = "npc", chance = 20.0000, sampleSize = 10, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Xavian Felsworn" },
      { sourceId = 3458, sourceKind = "npc", chance = 33.3333, sampleSize = 9, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Razormane Seer" },
      { sourceId = 12856, sourceKind = "npc", chance = 33.3333, sampleSize = 9, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ashenvale Outrunner" },
      { sourceId = 4436, sourceKind = "npc", chance = 22.2222, sampleSize = 9, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2373, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3757, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Xavian Hellcaller" },
      { sourceId = 2244, sourceKind = "npc", chance = 50.0000, sampleSize = 8, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Shadow Mage" },
      { sourceId = 697, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodscalp Shaman" },
      { sourceId = 2556, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Witherbark Headhunter" },
      { sourceId = 4023, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Roguefeather" },
      { sourceId = 6427, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3932, sourceKind = "npc", chance = 42.8571, sampleSize = 7, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodtooth Guard" },
      { sourceId = 615, sourceKind = "npc", chance = 28.5714, sampleSize = 7, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Tracker" },
      { sourceId = 2387, sourceKind = "npc", chance = 28.5714, sampleSize = 7, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Councilman" },
      { sourceId = 4518, sourceKind = "npc", chance = 28.5714, sampleSize = 7, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3758, sourceKind = "npc", chance = 50.0000, sampleSize = 6, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Felmusk Satyr" },
      { sourceId = 2102, sourceKind = "npc", chance = 33.3333, sampleSize = 6, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dragonmaw Grunt" },
      { sourceId = 3988, sourceKind = "npc", chance = 33.3333, sampleSize = 6, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Venture Co. Operator" },
      { sourceId = 4463, sourceKind = "npc", chance = 33.3333, sampleSize = 6, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Summoner" },
      { sourceId = 2372, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mudsnout Gnoll" },
      { sourceId = 4515, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4798, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3457, sourceKind = "npc", chance = 60.0000, sampleSize = 5, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Razormane Stalker" },
      { sourceId = 485, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Outrunner" },
      { sourceId = 1169, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3375, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bael'dun Foreman" },
      { sourceId = 4027, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Storm Witch" },
      { sourceId = 4095, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galak Mauler" },
      { sourceId = 4435, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4516, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 437, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Renegade" },
      { sourceId = 4099, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galak Marauder" },
      { sourceId = 4296, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4525, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2404, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4004, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Windshear Overlord" },
      { sourceId = 4427, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4523, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4532, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 255066, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3392, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Prospector Khazgorm" },
      { sourceId = 3459, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Razormane Warfrenzy" },
      { sourceId = 4520, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4530, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4788, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Fallenroot Satyr" },
      { sourceId = 275046, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 6668, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Lord Cyrik Blackforge" },
      { sourceId = 202, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Skeletal Horror" },
      { sourceId = 2403, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Farmer Getz" },
      { sourceId = 3806, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Forsaken Infiltrator" },
      { sourceId = 4094, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galak Scout" },
      { sourceId = 4281, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scarlet Scout" },
      { sourceId = 4519, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 6132, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Razorfen Servitor" },
      { sourceId = 255774, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Redridge Scout" },
      { sourceId = 440, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Grunt" },
      { sourceId = 1889, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dalaran Wizard" },
      { sourceId = 3750, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Foulweald Totemic" },
      { sourceId = 3873, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4065, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Sentry" },
      { sourceId = 4112, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4799, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 7404, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galak Flame Guard" },
    },
    [2606] = {
      { sourceId = 1195, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2607] = {
      { sourceId = 1181, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mo'grosh Shaman" },
    },
    [2608] = {
      { sourceId = 4827, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2611] = {
      { sourceId = 1010, sourceKind = "npc", chance = 35.2941, sampleSize = 17, drops = 6, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Fenrunner" },
      { sourceId = 1012, sourceKind = "npc", chance = 18.7500, sampleSize = 16, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Brute" },
      { sourceId = 1011, sourceKind = "npc", chance = 36.3636, sampleSize = 11, drops = 4, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Trapper" },
    },
    [2633] = {
      { sourceId = 940, sourceKind = "npc", chance = 38.4615, sampleSize = 13, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Kurzen Medicine Man" },
    },
    [2634] = {
      { sourceId = 263, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Kurzen Supplies" },
      { sourceId = 264, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Kurzen Supplies" },
    },
    [2643] = {
      { sourceId = 256092, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Shadowgale Shriekling" },
      { sourceId = 480, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2644] = {
      { sourceId = 252820, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bandit Highwayman" },
    },
    [2645] = {
      { sourceId = 1135, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wendigo" },
    },
    [2648] = {
      { sourceId = 254596, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Al'Aketh Healer" },
    },
    [2650] = {
      { sourceId = 1505, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2651] = {
      { sourceId = 1505, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2652] = {
      { sourceId = 251245, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Prideclaw" },
      { sourceId = 250926, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scrawny Ursera" },
    },
    [2656] = {
      { sourceId = 1505, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2672] = {
      { sourceId = 525, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1547, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2674] = {
      { sourceId = 3814, sourceKind = "npc", chance = 40.7407, sampleSize = 27, drops = 11, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Spined Crawler" },
      { sourceId = 3812, sourceKind = "npc", chance = 37.0370, sampleSize = 27, drops = 10, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Clattering Crawler" },
      { sourceId = 4823, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2675] = {
      { sourceId = 3814, sourceKind = "npc", chance = 48.1481, sampleSize = 27, drops = 13, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Spined Crawler" },
      { sourceId = 3812, sourceKind = "npc", chance = 25.9259, sampleSize = 27, drops = 7, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Clattering Crawler" },
      { sourceId = 4823, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2676] = {
      { sourceId = 276, sourceKind = "unknown", chance = 100.0000, sampleSize = 5, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Shimmerweed Basket" },
      { sourceId = 1397, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2677] = {
      { sourceId = 4511, sourceKind = "npc", chance = 38.8889, sampleSize = 18, drops = 7, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4514, sourceKind = "npc", chance = 25.0000, sampleSize = 16, drops = 4, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 454, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2702] = {
      { sourceId = 1418, sourceKind = "npc", chance = 30.7692, sampleSize = 13, drops = 4, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bluegill Raider" },
    },
    [2725] = {
      { sourceId = 669, sourceKind = "npc", chance = 3.4483, sampleSize = 29, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur Skullsplitter" },
    },
    [2728] = {
      { sourceId = 667, sourceKind = "npc", chance = 6.2500, sampleSize = 32, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Guerrier Skullsplitter" },
      { sourceId = 669, sourceKind = "npc", chance = 3.4483, sampleSize = 29, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur Skullsplitter" },
      { sourceId = 780, sourceKind = "npc", chance = 3.5714, sampleSize = 28, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mystique Skullsplitter" },
      { sourceId = 671, sourceKind = "npc", chance = 5.5556, sampleSize = 18, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 940, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Kurzen Medicine Man" },
      { sourceId = 675, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 938, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Kurzen Commando" },
    },
    [2732] = {
      { sourceId = 669, sourceKind = "npc", chance = 3.4483, sampleSize = 29, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur Skullsplitter" },
      { sourceId = 696, sourceKind = "npc", chance = 3.7037, sampleSize = 27, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Lanceur de haches Skullsplitter" },
      { sourceId = 674, sourceKind = "npc", chance = 5.5556, sampleSize = 18, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 660, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 670, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sorcier-docteur Skullsplitter" },
      { sourceId = 1061, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Gan'zulah" },
    },
    [2735] = {
      { sourceId = 671, sourceKind = "npc", chance = 5.5556, sampleSize = 18, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 674, sourceKind = "npc", chance = 5.5556, sampleSize = 18, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2738] = {
      { sourceId = 667, sourceKind = "npc", chance = 3.1250, sampleSize = 32, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Guerrier Skullsplitter" },
      { sourceId = 696, sourceKind = "npc", chance = 3.7037, sampleSize = 27, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Lanceur de haches Skullsplitter" },
      { sourceId = 1142, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosh'Ogg Brute" },
    },
    [2740] = {
      { sourceId = 937, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Kurzen Jungle Fighter" },
      { sourceId = 940, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Kurzen Medicine Man" },
    },
    [2742] = {
      { sourceId = 780, sourceKind = "npc", chance = 3.5714, sampleSize = 28, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mystique Skullsplitter" },
      { sourceId = 262397, sourceKind = "npc", chance = 4.3478, sampleSize = 23, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Brinescale Skirmisher" },
      { sourceId = 587, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodscalp Warrior" },
    },
    [2744] = {
      { sourceId = 667, sourceKind = "npc", chance = 3.1250, sampleSize = 32, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Guerrier Skullsplitter" },
      { sourceId = 696, sourceKind = "npc", chance = 3.7037, sampleSize = 27, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Lanceur de haches Skullsplitter" },
    },
    [2745] = {
      { sourceId = 667, sourceKind = "npc", chance = 3.1250, sampleSize = 32, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Guerrier Skullsplitter" },
      { sourceId = 780, sourceKind = "npc", chance = 3.5714, sampleSize = 28, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mystique Skullsplitter" },
    },
    [2748] = {
      { sourceId = 587, sourceKind = "npc", chance = 18.1818, sampleSize = 11, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodscalp Warrior" },
      { sourceId = 660, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 677, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2749] = {
      { sourceId = 1142, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosh'Ogg Brute" },
    },
    [2750] = {
      { sourceId = 669, sourceKind = "npc", chance = 3.4483, sampleSize = 29, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur Skullsplitter" },
      { sourceId = 780, sourceKind = "npc", chance = 3.5714, sampleSize = 28, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mystique Skullsplitter" },
      { sourceId = 660, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2751] = {
      { sourceId = 937, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Kurzen Jungle Fighter" },
    },
    [2765] = {
      { sourceId = 435, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Champion" },
      { sourceId = 3457, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Razormane Stalker" },
      { sourceId = 3746, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Foulweald Den Watcher" },
      { sourceId = 4819, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2766] = {
      { sourceId = 4306, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3752, sourceKind = "npc", chance = 4.1667, sampleSize = 24, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Xavian Rogue" },
      { sourceId = 3757, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Xavian Hellcaller" },
      { sourceId = 3782, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Shadethicket Stone Mover" },
    },
    [2770] = {
      { sourceId = 1731, sourceKind = "object", chance = 100.0000, sampleSize = 31, drops = 31, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 103713, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Copper Vein" },
      { sourceId = 3763, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Copper Vein" },
    },
    [2771] = {
      { sourceId = 1732, sourceKind = "unknown", chance = 100.0000, sampleSize = 29, drops = 29, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Tin Vein" },
      { sourceId = 103711, sourceKind = "unknown", chance = 100.0000, sampleSize = 3, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Tin Vein" },
      { sourceId = 3764, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Tin Vein" },
    },
    [2772] = {
      { sourceId = 1735, sourceKind = "object", chance = 100.0000, sampleSize = 31, drops = 31, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2857, sourceKind = "object", chance = 40.0000, sampleSize = 5, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
    },
    [2773] = {
      { sourceId = 251676, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wind Hollow" },
    },
    [2775] = {
      { sourceId = 1733, sourceKind = "unknown", chance = 100.0000, sampleSize = 6, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Silver Vein" },
      { sourceId = 105569, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Silver Vein" },
    },
    [2776] = {
      { sourceId = 1734, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Gold Vein" },
    },
    [2780] = {
      { sourceId = 2849, sourceKind = "unknown", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Battered Chest" },
      { sourceId = 1181, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mo'grosh Shaman" },
    },
    [2782] = {
      { sourceId = 1012, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Brute" },
      { sourceId = 3875, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2783] = {
      { sourceId = 1010, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Fenrunner" },
      { sourceId = 1032, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Black Ooze" },
    },
    [2785] = {
      { sourceId = 4306, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 255066, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2786] = {
      { sourceId = 4306, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4442, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4525, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2816] = {
      { sourceId = 4428, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2819] = {
      { sourceId = 255070, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2835] = {
      { sourceId = 1731, sourceKind = "object", chance = 58.0645, sampleSize = 31, drops = 18, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 103713, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Copper Vein" },
    },
    [2836] = {
      { sourceId = 1732, sourceKind = "unknown", chance = 37.9310, sampleSize = 29, drops = 11, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Tin Vein" },
      { sourceId = 2857, sourceKind = "object", chance = 40.0000, sampleSize = 5, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 4035, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Furious Stone Spirit" },
      { sourceId = 103711, sourceKind = "unknown", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Tin Vein" },
      { sourceId = 3764, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Tin Vein" },
    },
    [2838] = {
      { sourceId = 1735, sourceKind = "object", chance = 41.9355, sampleSize = 31, drops = 13, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2359, sourceKind = "npc", chance = 45.0000, sampleSize = 20, drops = 9, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elemental Slave" },
    },
    [2843] = {
      { sourceId = 2252, sourceKind = "npc", chance = 50.0000, sampleSize = 8, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Crushridge Ogre" },
      { sourceId = 2253, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Crushridge Brute" },
    },
    [2858] = {
      { sourceId = 1547, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2878] = {
      { sourceId = 260802, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2885] = {
      { sourceId = 1667, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2924] = {
      { sourceId = 1693, sourceKind = "npc", chance = 57.8947, sampleSize = 19, drops = 11, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2934] = {
      { sourceId = 1693, sourceKind = "npc", chance = 5.2632, sampleSize = 19, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2939] = {
      { sourceId = 1693, sourceKind = "npc", chance = 5.2632, sampleSize = 19, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [2940] = {
      { sourceId = 2354, sourceKind = "npc", chance = 23.0769, sampleSize = 13, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Vicious Gray Bear" },
      { sourceId = 2351, sourceKind = "npc", chance = 27.2727, sampleSize = 11, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Gray Bear" },
      { sourceId = 3810, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elder Ashenvale Bear" },
    },
    [3010] = {
      { sourceId = 3812, sourceKind = "npc", chance = 44.4444, sampleSize = 27, drops = 12, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Clattering Crawler" },
      { sourceId = 3814, sourceKind = "npc", chance = 18.5185, sampleSize = 27, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Spined Crawler" },
      { sourceId = 4821, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3012] = {
      { sourceId = 2360, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmhand" },
      { sourceId = 1012, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Brute" },
    },
    [3013] = {
      { sourceId = 251918, sourceKind = "npc", chance = 18.1818, sampleSize = 11, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highlands Bandit" },
      { sourceId = 252665, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Al'Aketh Footsoldier" },
      { sourceId = 270201, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Al'Aketh Brawler" },
    },
    [3014] = {
      { sourceId = 435, sourceKind = "npc", chance = 18.1818, sampleSize = 11, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Champion" },
      { sourceId = 615, sourceKind = "npc", chance = 28.5714, sampleSize = 7, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Tracker" },
      { sourceId = 4463, sourceKind = "npc", chance = 50.0000, sampleSize = 6, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Summoner" },
      { sourceId = 437, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Renegade" },
      { sourceId = 4065, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Sentry" },
    },
    [3040] = {
      { sourceId = 3853, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3042] = {
      { sourceId = 4288, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3049] = {
      { sourceId = 2268, sourceKind = "npc", chance = 2.0000, sampleSize = 50, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Footman" },
    },
    [3155] = {
      { sourceId = 1571, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3169] = {
      { sourceId = 1196, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3172] = {
      { sourceId = 4511, sourceKind = "npc", chance = 33.3333, sampleSize = 18, drops = 6, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4514, sourceKind = "npc", chance = 31.2500, sampleSize = 16, drops = 5, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 454, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4512, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3174] = {
      { sourceId = 4040, sourceKind = "npc", chance = 50.0000, sampleSize = 10, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Cave Stalker" },
      { sourceId = 3821, sourceKind = "npc", chance = 66.6667, sampleSize = 6, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wildthorn Lurker" },
      { sourceId = 1111, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Leech Stalker" },
      { sourceId = 4007, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Deepmoss Venomspitter" },
      { sourceId = 3820, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wildthorn Venomspitter" },
      { sourceId = 3819, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wildthorn Stalker" },
    },
    [3175] = {
      { sourceId = 1043, sourceKind = "npc", chance = 13.3333, sampleSize = 15, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Lost Whelp" },
      { sourceId = 1069, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Crimson Whelp" },
      { sourceId = 1042, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Red Whelp" },
    },
    [3176] = {
      { sourceId = 1043, sourceKind = "npc", chance = 26.6667, sampleSize = 15, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Lost Whelp" },
      { sourceId = 1042, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Red Whelp" },
    },
    [3179] = {
      { sourceId = 1069, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Crimson Whelp" },
    },
    [3180] = {
      { sourceId = 260800, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 260799, sourceKind = "npc", chance = 57.1429, sampleSize = 7, drops = 4, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3636, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3181] = {
      { sourceId = 1693, sourceKind = "npc", chance = 26.3158, sampleSize = 19, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3182] = {
      { sourceId = 4040, sourceKind = "npc", chance = 20.0000, sampleSize = 10, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Cave Stalker" },
      { sourceId = 3821, sourceKind = "npc", chance = 33.3333, sampleSize = 6, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wildthorn Lurker" },
      { sourceId = 260803, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highland Spider" },
    },
    [3184] = {
      { sourceId = 1178, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mo'grosh Ogre" },
    },
    [3191] = {
      { sourceId = 4278, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3201] = {
      { sourceId = 4522, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3202] = {
      { sourceId = 2268, sourceKind = "npc", chance = 2.0000, sampleSize = 50, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Footman" },
    },
    [3210] = {
      { sourceId = 4283, sourceKind = "npc", chance = 7.1429, sampleSize = 14, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scarlet Sentry" },
    },
    [3211] = {
      { sourceId = 3862, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3213] = {
      { sourceId = 1693, sourceKind = "npc", chance = 5.2632, sampleSize = 19, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3214] = {
      { sourceId = 480, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3266] = {
      { sourceId = 1506, sourceKind = "npc", chance = 71.4286, sampleSize = 14, drops = 10, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1507, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3290] = {
      { sourceId = 252664, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Al'Aketh Stormchaser" },
    },
    [3299] = {
      { sourceId = 256092, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Shadowgale Shriekling" },
      { sourceId = 5829, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Snort the Heckler" },
    },
    [3300] = {
      { sourceId = 1547, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 250874, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Vuldren Alpha" },
    },
    [3301] = {
      { sourceId = 4128, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3862, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 565, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Rabid Dire Wolf" },
    },
    [3340] = {
      { sourceId = 1610, sourceKind = "unknown", chance = 100.0000, sampleSize = 3, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Incendicite Mineral Vein" },
      { sourceId = 1667, sourceKind = "unknown", chance = 100.0000, sampleSize = 3, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Incendicite Mineral Vein" },
    },
    [3348] = {
      { sourceId = 2089, sourceKind = "npc", chance = 100.0000, sampleSize = 6, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3349] = {
      { sourceId = 1032, sourceKind = "npc", chance = 25.0000, sampleSize = 8, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Black Ooze" },
    },
    [3355] = {
      { sourceId = 657387, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3357] = {
      { sourceId = 940, sourceKind = "npc", chance = 15.3846, sampleSize = 13, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Kurzen Medicine Man" },
      { sourceId = 269175, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3365] = {
      { sourceId = 1506, sourceKind = "npc", chance = 7.1429, sampleSize = 14, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3373] = {
      { sourceId = 251707, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ornery Galestrider" },
    },
    [3377] = {
      { sourceId = 1181, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mo'grosh Shaman" },
      { sourceId = 3840, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3378] = {
      { sourceId = 3999, sourceKind = "npc", chance = 3.8462, sampleSize = 26, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Windshear Digger" },
      { sourceId = 4022, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Harpy" },
      { sourceId = 2244, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Shadow Mage" },
    },
    [3380] = {
      { sourceId = 4515, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3381] = {
      { sourceId = 260804, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3385] = {
      { sourceId = 667, sourceKind = "npc", chance = 3.1250, sampleSize = 32, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Guerrier Skullsplitter" },
      { sourceId = 2451, sourceKind = "npc", chance = 5.2632, sampleSize = 19, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Farmer Kalaba" },
      { sourceId = 1024, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bluegill Murloc" },
      { sourceId = 4025, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Ambusher" },
      { sourceId = 1011, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Trapper" },
      { sourceId = 3755, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Xavian Felsworn" },
      { sourceId = 697, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodscalp Shaman" },
      { sourceId = 255069, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4463, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Summoner" },
      { sourceId = 2857, sourceKind = "object", chance = 20.0000, sampleSize = 5, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 4805, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4532, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4420, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3715, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Alliance Chest" },
      { sourceId = 3931, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Shadethicket Oracle" },
    },
    [3397] = {
      { sourceId = 1417, sourceKind = "npc", chance = 42.8571, sampleSize = 14, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Young Wetlands Crocolisk" },
    },
    [3399] = {
      { sourceId = 4154, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Salt Flats Scavenger" },
    },
    [3401] = {
      { sourceId = 1693, sourceKind = "npc", chance = 21.0526, sampleSize = 19, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 210107, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3402] = {
      { sourceId = 4128, sourceKind = "npc", chance = 20.0000, sampleSize = 10, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4304, sourceKind = "npc", chance = 28.5714, sampleSize = 7, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 255770, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Redridge Mystic" },
      { sourceId = 3862, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4248, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Pesterhide Hyena" },
      { sourceId = 3861, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3403] = {
      { sourceId = 255851, sourceKind = "npc", chance = 10.3448, sampleSize = 29, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Brochepâle adulte" },
      { sourceId = 4511, sourceKind = "npc", chance = 27.7778, sampleSize = 18, drops = 5, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4514, sourceKind = "npc", chance = 43.7500, sampleSize = 16, drops = 7, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 258331, sourceKind = "npc", chance = 28.5714, sampleSize = 7, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4512, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3404] = {
      { sourceId = 2831, sourceKind = "npc", chance = 33.3333, sampleSize = 12, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Giant Buzzard" },
      { sourceId = 2580, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elder Mesa Buzzard" },
      { sourceId = 263343, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4695, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Carrion Horror" },
      { sourceId = 4692, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dread Swoop" },
      { sourceId = 4693, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dread Flyer" },
    },
    [3467] = {
      { sourceId = 2427, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Jailor Eston" },
    },
    [3476] = {
      { sourceId = 2351, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Gray Bear" },
    },
    [3496] = {
      { sourceId = 2384, sourceKind = "npc", chance = 34.4828, sampleSize = 29, drops = 10, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Starving Mountain Lion" },
    },
    [3499] = {
      { sourceId = 2428, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3502] = {
      { sourceId = 1723, sourceKind = "unknown", chance = 100.0000, sampleSize = 12, drops = 12, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mudsnout Blossom" },
    },
    [3505] = {
      { sourceId = 2246, sourceKind = "npc", chance = 20.0000, sampleSize = 10, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Assassin" },
      { sourceId = 2247, sourceKind = "npc", chance = 37.5000, sampleSize = 8, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Enforcer" },
    },
    [3569] = {
      { sourceId = 4517, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3601] = {
      { sourceId = 2241, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Thief" },
    },
    [3611] = {
      { sourceId = 4819, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3618] = {
      { sourceId = 1259, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Gobbler" },
    },
    [3626] = {
      { sourceId = 2306, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3658] = {
      { sourceId = 2252, sourceKind = "npc", chance = 25.0000, sampleSize = 8, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Crushridge Ogre" },
      { sourceId = 2253, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Crushridge Brute" },
    },
    [3659] = {
      { sourceId = 1760, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Weathered Bookcase" },
    },
    [3667] = {
      { sourceId = 1082, sourceKind = "npc", chance = 55.0000, sampleSize = 20, drops = 11, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sawtooth Crocolisk" },
      { sourceId = 1417, sourceKind = "npc", chance = 35.7143, sampleSize = 14, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Young Wetlands Crocolisk" },
      { sourceId = 1400, sourceKind = "npc", chance = 37.5000, sampleSize = 8, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wetlands Crocolisk" },
      { sourceId = 2089, sourceKind = "npc", chance = 50.0000, sampleSize = 6, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4342, sourceKind = "npc", chance = 100.0000, sampleSize = 4, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Drywallow Vicejaw" },
      { sourceId = 260796, sourceKind = "npc", chance = 75.0000, sampleSize = 4, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1150, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "River Crocolisk" },
      { sourceId = 1152, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4343, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Drywallow Snapper" },
      { sourceId = 1151, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Saltwater Crocolisk" },
      { sourceId = 4341, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Drywallow Crocolisk" },
      { sourceId = 260797, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 274715, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3671] = {
      { sourceId = 256798, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Twilight Neophyte" },
      { sourceId = 256795, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Fanatique du Crépuscule" },
      { sourceId = 4541, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3672] = {
      { sourceId = 2320, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Nagaz" },
    },
    [3676] = {
      { sourceId = 1032, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Black Ooze" },
      { sourceId = 4020, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sap Beast" },
      { sourceId = 4541, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3640, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3685] = {
      { sourceId = 2561, sourceKind = "npc", chance = 68.9655, sampleSize = 29, drops = 20, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highland Fleshstalker" },
      { sourceId = 686, sourceKind = "npc", chance = 53.3333, sampleSize = 15, drops = 8, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 260800, sourceKind = "npc", chance = 30.0000, sampleSize = 10, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 260799, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 854, sourceKind = "npc", chance = 66.6667, sampleSize = 6, drops = 4, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Young Jungle Stalker" },
      { sourceId = 260801, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1020, sourceKind = "npc", chance = 100.0000, sampleSize = 3, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mottled Raptor" },
      { sourceId = 1015, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highland Raptor" },
    },
    [3688] = {
      { sourceId = 2414, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Kegan Darkmar" },
    },
    [3689] = {
      { sourceId = 2411, sourceKind = "npc", chance = 100.0000, sampleSize = 3, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ricter" },
    },
    [3690] = {
      { sourceId = 2412, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Alina" },
    },
    [3691] = {
      { sourceId = 2413, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dermot" },
    },
    [3692] = {
      { sourceId = 2266, sourceKind = "npc", chance = 9.4340, sampleSize = 53, drops = 5, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmer" },
      { sourceId = 2267, sourceKind = "npc", chance = 26.0000, sampleSize = 50, drops = 13, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Peasant" },
      { sourceId = 2268, sourceKind = "npc", chance = 24.0000, sampleSize = 50, drops = 12, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Footman" },
      { sourceId = 2451, sourceKind = "npc", chance = 57.8947, sampleSize = 19, drops = 11, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Farmer Kalaba" },
      { sourceId = 2265, sourceKind = "npc", chance = 27.2727, sampleSize = 11, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Apprentice Blacksmith" },
      { sourceId = 2387, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Councilman" },
      { sourceId = 2404, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2449, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Citizen Wilkes" },
    },
    [3693] = {
      { sourceId = 2344, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3702] = {
      { sourceId = 2351, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Gray Bear" },
      { sourceId = 2356, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elder Gray Bear" },
      { sourceId = 3811, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Giant Ashenvale Bear" },
    },
    [3704] = {
      { sourceId = 2431, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Jailor Borhuin" },
    },
    [3706] = {
      { sourceId = 1765, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Worn Wooden Chest" },
    },
    [3711] = {
      { sourceId = 2415, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Warden Belamoore" },
    },
    [3712] = {
      { sourceId = 260809, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highland Tortoise" },
    },
    [3714] = {
      { sourceId = 2271, sourceKind = "npc", chance = 36.0000, sampleSize = 25, drops = 9, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dalaran Shield Guard" },
      { sourceId = 2272, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dalaran Theurgist" },
    },
    [3715] = {
      { sourceId = 2359, sourceKind = "npc", chance = 25.0000, sampleSize = 20, drops = 5, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elemental Slave" },
    },
    [3716] = {
      { sourceId = 2376, sourceKind = "npc", chance = 22.2222, sampleSize = 9, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Torn Fin Oracle" },
    },
    [3730] = {
      { sourceId = 2354, sourceKind = "npc", chance = 30.7692, sampleSize = 13, drops = 4, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Vicious Gray Bear" },
      { sourceId = 2351, sourceKind = "npc", chance = 27.2727, sampleSize = 11, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Gray Bear" },
      { sourceId = 2356, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elder Gray Bear" },
      { sourceId = 3810, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elder Ashenvale Bear" },
      { sourceId = 3811, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Giant Ashenvale Bear" },
    },
    [3731] = {
      { sourceId = 2384, sourceKind = "npc", chance = 20.6897, sampleSize = 29, drops = 6, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Starving Mountain Lion" },
      { sourceId = 2406, sourceKind = "npc", chance = 33.3333, sampleSize = 6, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mountain Lion" },
      { sourceId = 2407, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3745] = {
      { sourceId = 2358, sourceKind = "npc", chance = 55.5556, sampleSize = 9, drops = 5, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3770] = {
      { sourceId = 4022, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Harpy" },
      { sourceId = 3752, sourceKind = "npc", chance = 4.1667, sampleSize = 24, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Xavian Rogue" },
      { sourceId = 1007, sourceKind = "npc", chance = 11.7647, sampleSize = 17, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Gnoll" },
      { sourceId = 1010, sourceKind = "npc", chance = 11.7647, sampleSize = 17, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Fenrunner" },
      { sourceId = 1008, sourceKind = "npc", chance = 7.1429, sampleSize = 14, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Mongrel" },
      { sourceId = 1011, sourceKind = "npc", chance = 18.1818, sampleSize = 11, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Trapper" },
      { sourceId = 4093, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galak Wrangler" },
      { sourceId = 3755, sourceKind = "npc", chance = 20.0000, sampleSize = 10, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Xavian Felsworn" },
      { sourceId = 3853, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 615, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Tracker" },
      { sourceId = 2372, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mudsnout Gnoll" },
      { sourceId = 3754, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Xavian Betrayer" },
      { sourceId = 2852, sourceKind = "unknown", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 4096, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galak Windchaser" },
      { sourceId = 3696, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Food Crate" },
      { sourceId = 4074, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "XT:9" },
    },
    [3771] = {
      { sourceId = 780, sourceKind = "npc", chance = 3.5714, sampleSize = 28, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mystique Skullsplitter" },
      { sourceId = 674, sourceKind = "npc", chance = 5.5556, sampleSize = 18, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1142, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosh'Ogg Brute" },
      { sourceId = 587, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodscalp Warrior" },
      { sourceId = 694, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodscalp Axe Thrower" },
      { sourceId = 2555, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Witherbark Witch Doctor" },
      { sourceId = 2566, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Boulderfist Brute" },
      { sourceId = 660, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2556, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Witherbark Headhunter" },
      { sourceId = 2857, sourceKind = "object", chance = 60.0000, sampleSize = 5, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 2855, sourceKind = "object", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
    },
    [3778] = {
      { sourceId = 4283, sourceKind = "npc", chance = 7.1429, sampleSize = 14, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scarlet Sentry" },
      { sourceId = 2240, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3985, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3779] = {
      { sourceId = 259979, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4298, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3780] = {
      { sourceId = 4288, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3781] = {
      { sourceId = 4283, sourceKind = "npc", chance = 7.1429, sampleSize = 14, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scarlet Sentry" },
      { sourceId = 2377, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Torn Fin Tidehunter" },
      { sourceId = 258042, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3782] = {
      { sourceId = 258799, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 258331, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 263196, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3783] = {
      { sourceId = 2271, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dalaran Shield Guard" },
      { sourceId = 2893, sourceKind = "npc", chance = 4.7619, sampleSize = 21, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 75300, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3784] = {
      { sourceId = 4306, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 262397, sourceKind = "npc", chance = 4.3478, sampleSize = 23, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Brinescale Skirmisher" },
      { sourceId = 4299, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3785] = {
      { sourceId = 255851, sourceKind = "npc", chance = 3.4483, sampleSize = 29, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Brochepâle adulte" },
      { sourceId = 258804, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4286, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3786] = {
      { sourceId = 258792, sourceKind = "npc", chance = 4.5455, sampleSize = 22, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1142, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosh'Ogg Brute" },
      { sourceId = 254560, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Twilight Shadowmancer" },
    },
    [3787] = {
      { sourceId = 258792, sourceKind = "npc", chance = 4.5455, sampleSize = 22, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4540, sourceKind = "npc", chance = 4.7619, sampleSize = 21, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2595, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 259987, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 6427, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 263196, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3792] = {
      { sourceId = 759, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3793] = {
      { sourceId = 2893, sourceKind = "npc", chance = 4.7619, sampleSize = 21, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4299, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3794] = {
      { sourceId = 6426, sourceKind = "npc", chance = 5.5556, sampleSize = 18, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 259981, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3795] = {
      { sourceId = 2271, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dalaran Shield Guard" },
      { sourceId = 4288, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 75299, sourceKind = "object", chance = 25.0000, sampleSize = 4, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3796] = {
      { sourceId = 258792, sourceKind = "npc", chance = 4.5455, sampleSize = 22, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4299, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 256798, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Twilight Neophyte" },
    },
    [3798] = {
      { sourceId = 937, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Kurzen Jungle Fighter" },
    },
    [3799] = {
      { sourceId = 4623, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 6427, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3802] = {
      { sourceId = 2857, sourceKind = "object", chance = 20.0000, sampleSize = 5, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
    },
    [3804] = {
      { sourceId = 4623, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4292, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3807] = {
      { sourceId = 4287, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 877, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Saltscale Forager" },
      { sourceId = 250187, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3809] = {
      { sourceId = 2590, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Conjuror" },
    },
    [3810] = {
      { sourceId = 4657, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3811] = {
      { sourceId = 2573, sourceKind = "npc", chance = 3.1250, sampleSize = 32, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Drywhisker Surveyor" },
      { sourceId = 2570, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Boulderfist Shaman" },
    },
    [3812] = {
      { sourceId = 6426, sourceKind = "npc", chance = 5.5556, sampleSize = 18, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 755, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3813] = {
      { sourceId = 4296, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3814] = {
      { sourceId = 4299, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3815] = {
      { sourceId = 4299, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3816] = {
      { sourceId = 258792, sourceKind = "npc", chance = 4.5455, sampleSize = 22, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4623, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2243, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Sentry" },
      { sourceId = 1096, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Venture Co. Geologist" },
    },
    [3817] = {
      { sourceId = 4306, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2596, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Daggerspine Sorceress" },
      { sourceId = 4842, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3818] = {
      { sourceId = 940, sourceKind = "npc", chance = 23.0769, sampleSize = 13, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Kurzen Medicine Man" },
    },
    [3820] = {
      { sourceId = 35591, sourceKind = "object", chance = 0.9772, sampleSize = 307, drops = 3, tier = "confirmed", settled = true, provenance = "forever_observed", source = "everloot" },
    },
    [3827] = {
      { sourceId = 4306, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4291, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2857, sourceKind = "object", chance = 20.0000, sampleSize = 5, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 2411, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ricter" },
    },
    [3838] = {
      { sourceId = 684, sourceKind = "npc", chance = 50.0000, sampleSize = 12, drops = 6, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3839] = {
      { sourceId = 772, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3857] = {
      { sourceId = 4022, sourceKind = "npc", chance = 12.0000, sampleSize = 25, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Harpy" },
      { sourceId = 4026, sourceKind = "npc", chance = 11.7647, sampleSize = 17, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Windcaller" },
      { sourceId = 4038, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Burning Destroyer" },
      { sourceId = 4044, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackened Basilisk" },
      { sourceId = 4028, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Charred Ancient" },
      { sourceId = 4035, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Furious Stone Spirit" },
    },
    [3858] = {
      { sourceId = 2040, sourceKind = "unknown", chance = 100.0000, sampleSize = 7, drops = 7, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3863] = {
      { sourceId = 687, sourceKind = "npc", chance = 31.9149, sampleSize = 47, drops = 15, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Jungle Stalker" },
    },
    [3864] = {
      { sourceId = 1735, sourceKind = "object", chance = 3.2258, sampleSize = 31, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 258799, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 259987, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3873] = {
      { sourceId = 6426, sourceKind = "npc", chance = 5.5556, sampleSize = 18, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3879] = {
      { sourceId = 729, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sin'Dall" },
    },
    [3904] = {
      { sourceId = 1061, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Gan'zulah" },
    },
    [3905] = {
      { sourceId = 1062, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3906] = {
      { sourceId = 2891, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3907] = {
      { sourceId = 2892, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3908] = {
      { sourceId = 2893, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3909] = {
      { sourceId = 1059, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ana'thek le Cruel" },
    },
    [3915] = {
      { sourceId = 694, sourceKind = "npc", chance = 63.6364, sampleSize = 11, drops = 7, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodscalp Axe Thrower" },
      { sourceId = 587, sourceKind = "npc", chance = 27.2727, sampleSize = 11, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodscalp Warrior" },
      { sourceId = 697, sourceKind = "npc", chance = 50.0000, sampleSize = 8, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodscalp Shaman" },
      { sourceId = 702, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodscalp Scavenger" },
    },
    [3916] = {
      { sourceId = 667, sourceKind = "npc", chance = 25.0000, sampleSize = 32, drops = 8, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Guerrier Skullsplitter" },
      { sourceId = 669, sourceKind = "npc", chance = 20.6897, sampleSize = 29, drops = 6, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur Skullsplitter" },
      { sourceId = 780, sourceKind = "npc", chance = 32.1429, sampleSize = 28, drops = 9, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mystique Skullsplitter" },
      { sourceId = 696, sourceKind = "npc", chance = 44.4444, sampleSize = 27, drops = 12, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Lanceur de haches Skullsplitter" },
      { sourceId = 782, sourceKind = "npc", chance = 25.0000, sampleSize = 16, drops = 4, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Eclaireur Skullsplitter" },
      { sourceId = 783, sourceKind = "npc", chance = 40.0000, sampleSize = 10, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Berserker Skullsplitter" },
      { sourceId = 784, sourceKind = "npc", chance = 37.5000, sampleSize = 8, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Belluaire Skullsplitter" },
      { sourceId = 781, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur de têtes Skullsplitter" },
      { sourceId = 670, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sorcier-docteur Skullsplitter" },
      { sourceId = 672, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur d’esprit Skullsplitter" },
      { sourceId = 1059, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ana'thek le Cruel" },
    },
    [3917] = {
      { sourceId = 674, sourceKind = "npc", chance = 27.7778, sampleSize = 18, drops = 5, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 677, sourceKind = "npc", chance = 60.0000, sampleSize = 5, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 676, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [3918] = {
      { sourceId = 688, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Stone Maw Basilisk" },
    },
    [3927] = {
      { sourceId = 4149, sourceKind = "unknown", chance = 60.0000, sampleSize = 5, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
    },
    [3928] = {
      { sourceId = 4149, sourceKind = "unknown", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
    },
    [3931] = {
      { sourceId = 4007, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Deepmoss Venomspitter" },
      { sourceId = 4006, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Deepmoss Webspinner" },
    },
    [3966] = {
      { sourceId = 669, sourceKind = "npc", chance = 3.4483, sampleSize = 29, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur Skullsplitter" },
    },
    [3967] = {
      { sourceId = 4149, sourceKind = "unknown", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
    },
    [4018] = {
      { sourceId = 4149, sourceKind = "unknown", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
    },
    [4021] = {
      { sourceId = 4149, sourceKind = "unknown", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
    },
    [4022] = {
      { sourceId = 782, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Eclaireur Skullsplitter" },
    },
    [4024] = {
      { sourceId = 782, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Eclaireur Skullsplitter" },
      { sourceId = 4149, sourceKind = "unknown", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
    },
    [4036] = {
      { sourceId = 2268, sourceKind = "npc", chance = 2.0000, sampleSize = 50, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Footman" },
    },
    [4038] = {
      { sourceId = 258792, sourceKind = "npc", chance = 4.5455, sampleSize = 22, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 259979, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4050] = {
      { sourceId = 260804, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4053] = {
      { sourceId = 1150, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "River Crocolisk" },
    },
    [4058] = {
      { sourceId = 669, sourceKind = "npc", chance = 3.4483, sampleSize = 29, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur Skullsplitter" },
    },
    [4064] = {
      { sourceId = 255069, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4071] = {
      { sourceId = 4283, sourceKind = "npc", chance = 7.1429, sampleSize = 14, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scarlet Sentry" },
    },
    [4096] = {
      { sourceId = 1114, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4104] = {
      { sourceId = 1152, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4234] = {
      { sourceId = 686, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2855, sourceKind = "object", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
    },
    [4306] = {
      { sourceId = 2266, sourceKind = "npc", chance = 3.7736, sampleSize = 53, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmer" },
      { sourceId = 667, sourceKind = "npc", chance = 40.6250, sampleSize = 32, drops = 13, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Guerrier Skullsplitter" },
      { sourceId = 2573, sourceKind = "npc", chance = 34.3750, sampleSize = 32, drops = 11, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Drywhisker Surveyor" },
      { sourceId = 4308, sourceKind = "npc", chance = 26.6667, sampleSize = 30, drops = 8, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 669, sourceKind = "npc", chance = 20.6897, sampleSize = 29, drops = 6, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur Skullsplitter" },
      { sourceId = 780, sourceKind = "npc", chance = 21.4286, sampleSize = 28, drops = 6, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mystique Skullsplitter" },
      { sourceId = 696, sourceKind = "npc", chance = 25.9259, sampleSize = 27, drops = 7, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Lanceur de haches Skullsplitter" },
      { sourceId = 3999, sourceKind = "npc", chance = 7.6923, sampleSize = 26, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Windshear Digger" },
      { sourceId = 4306, sourceKind = "npc", chance = 40.0000, sampleSize = 25, drops = 10, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2271, sourceKind = "npc", chance = 28.0000, sampleSize = 25, drops = 7, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dalaran Shield Guard" },
      { sourceId = 4022, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Harpy" },
      { sourceId = 3752, sourceKind = "npc", chance = 20.8333, sampleSize = 24, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Xavian Rogue" },
      { sourceId = 258792, sourceKind = "npc", chance = 27.2727, sampleSize = 22, drops = 6, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2893, sourceKind = "npc", chance = 28.5714, sampleSize = 21, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4540, sourceKind = "npc", chance = 14.2857, sampleSize = 21, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2574, sourceKind = "npc", chance = 40.0000, sampleSize = 20, drops = 8, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Drywhisker Digger" },
      { sourceId = 4287, sourceKind = "npc", chance = 40.0000, sampleSize = 20, drops = 8, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3763, sourceKind = "npc", chance = 25.0000, sampleSize = 20, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Felmusk Shadowstalker" },
      { sourceId = 4442, sourceKind = "npc", chance = 15.0000, sampleSize = 20, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 674, sourceKind = "npc", chance = 44.4444, sampleSize = 18, drops = 8, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 6426, sourceKind = "npc", chance = 16.6667, sampleSize = 18, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 671, sourceKind = "npc", chance = 11.1111, sampleSize = 18, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2242, sourceKind = "npc", chance = 41.1765, sampleSize = 17, drops = 7, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Spy" },
      { sourceId = 2344, sourceKind = "npc", chance = 29.4118, sampleSize = 17, drops = 5, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4026, sourceKind = "npc", chance = 17.6471, sampleSize = 17, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Windcaller" },
      { sourceId = 1010, sourceKind = "npc", chance = 11.7647, sampleSize = 17, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Fenrunner" },
      { sourceId = 259979, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4299, sourceKind = "npc", chance = 37.5000, sampleSize = 16, drops = 6, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 782, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Eclaireur Skullsplitter" },
      { sourceId = 1142, sourceKind = "npc", chance = 33.3333, sampleSize = 15, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosh'Ogg Brute" },
      { sourceId = 256952, sourceKind = "npc", chance = 26.6667, sampleSize = 15, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Twilight Raider" },
      { sourceId = 258799, sourceKind = "npc", chance = 26.6667, sampleSize = 15, drops = 4, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4623, sourceKind = "npc", chance = 20.0000, sampleSize = 15, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 597, sourceKind = "npc", chance = 46.1538, sampleSize = 13, drops = 6, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 937, sourceKind = "npc", chance = 38.4615, sampleSize = 13, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Kurzen Jungle Fighter" },
      { sourceId = 940, sourceKind = "npc", chance = 30.7692, sampleSize = 13, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Kurzen Medicine Man" },
      { sourceId = 259987, sourceKind = "npc", chance = 15.3846, sampleSize = 13, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 128403, sourceKind = "unknown", chance = 25.0000, sampleSize = 12, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2269, sourceKind = "npc", chance = 16.6667, sampleSize = 12, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Miner" },
      { sourceId = 2319, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Wizard" },
      { sourceId = 4054, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Laughing Sister" },
      { sourceId = 587, sourceKind = "npc", chance = 45.4545, sampleSize = 11, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodscalp Warrior" },
      { sourceId = 694, sourceKind = "npc", chance = 36.3636, sampleSize = 11, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodscalp Axe Thrower" },
      { sourceId = 4093, sourceKind = "npc", chance = 36.3636, sampleSize = 11, drops = 4, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galak Wrangler" },
      { sourceId = 4291, sourceKind = "npc", chance = 36.3636, sampleSize = 11, drops = 4, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 435, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Champion" },
      { sourceId = 2555, sourceKind = "npc", chance = 40.0000, sampleSize = 10, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Witherbark Witch Doctor" },
      { sourceId = 2566, sourceKind = "npc", chance = 40.0000, sampleSize = 10, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Boulderfist Brute" },
      { sourceId = 2246, sourceKind = "npc", chance = 30.0000, sampleSize = 10, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Assassin" },
      { sourceId = 783, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Berserker Skullsplitter" },
      { sourceId = 3755, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Xavian Felsworn" },
      { sourceId = 4024, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Slayer" },
      { sourceId = 4680, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Doomwarder Captain" },
      { sourceId = 11561, sourceKind = "npc", chance = 55.5556, sampleSize = 9, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Undead Ravager" },
      { sourceId = 3757, sourceKind = "npc", chance = 33.3333, sampleSize = 9, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Xavian Hellcaller" },
      { sourceId = 3759, sourceKind = "npc", chance = 33.3333, sampleSize = 9, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Felmusk Rogue" },
      { sourceId = 2373, sourceKind = "npc", chance = 22.2222, sampleSize = 9, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3458, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Razormane Seer" },
      { sourceId = 4436, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4834, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 660, sourceKind = "npc", chance = 37.5000, sampleSize = 8, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 784, sourceKind = "npc", chance = 37.5000, sampleSize = 8, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Belluaire Skullsplitter" },
      { sourceId = 2247, sourceKind = "npc", chance = 37.5000, sampleSize = 8, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Enforcer" },
      { sourceId = 2556, sourceKind = "npc", chance = 37.5000, sampleSize = 8, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Witherbark Headhunter" },
      { sourceId = 2252, sourceKind = "npc", chance = 25.0000, sampleSize = 8, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Crushridge Ogre" },
      { sourceId = 4293, sourceKind = "npc", chance = 25.0000, sampleSize = 8, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 6427, sourceKind = "npc", chance = 25.0000, sampleSize = 8, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 256798, sourceKind = "npc", chance = 25.0000, sampleSize = 8, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Twilight Neophyte" },
      { sourceId = 256799, sourceKind = "npc", chance = 25.0000, sampleSize = 8, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 697, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodscalp Shaman" },
      { sourceId = 760, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4023, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Roguefeather" },
      { sourceId = 2272, sourceKind = "npc", chance = 57.1429, sampleSize = 7, drops = 4, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dalaran Theurgist" },
      { sourceId = 2345, sourceKind = "npc", chance = 57.1429, sampleSize = 7, drops = 4, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4100, sourceKind = "npc", chance = 42.8571, sampleSize = 7, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Screeching Harpy" },
      { sourceId = 4097, sourceKind = "npc", chance = 28.5714, sampleSize = 7, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galak Stormer" },
      { sourceId = 4440, sourceKind = "npc", chance = 28.5714, sampleSize = 7, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4518, sourceKind = "npc", chance = 28.5714, sampleSize = 7, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3932, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodtooth Guard" },
      { sourceId = 4437, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4654, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 255772, sourceKind = "npc", chance = 50.0000, sampleSize = 6, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Redridge Trapper" },
      { sourceId = 2372, sourceKind = "npc", chance = 33.3333, sampleSize = 6, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mudsnout Gnoll" },
      { sourceId = 3754, sourceKind = "npc", chance = 33.3333, sampleSize = 6, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Xavian Betrayer" },
      { sourceId = 255770, sourceKind = "npc", chance = 33.3333, sampleSize = 6, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Redridge Mystic" },
      { sourceId = 3758, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Felmusk Satyr" },
      { sourceId = 4463, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Summoner" },
      { sourceId = 4657, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2588, sourceKind = "npc", chance = 60.0000, sampleSize = 5, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Prowler" },
      { sourceId = 4296, sourceKind = "npc", chance = 60.0000, sampleSize = 5, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4095, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galak Mauler" },
      { sourceId = 4099, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galak Marauder" },
      { sourceId = 4517, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4684, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Nether Sorceress" },
      { sourceId = 437, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Renegade" },
      { sourceId = 2572, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Drywhisker Kobold" },
      { sourceId = 2857, sourceKind = "object", chance = 20.0000, sampleSize = 5, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 4101, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Screeching Roguefeather" },
      { sourceId = 4149, sourceKind = "unknown", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 4302, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4435, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3376, sourceKind = "npc", chance = 75.0000, sampleSize = 4, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bael'dun Soldier" },
      { sourceId = 757, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2253, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Crushridge Brute" },
      { sourceId = 258797, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 258804, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2318, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Argus Shadow Mage" },
      { sourceId = 2404, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2554, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Witherbark Axe Thrower" },
      { sourceId = 2567, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2894, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4427, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4523, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4532, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4656, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 128308, sourceKind = "unknown", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 254560, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Twilight Shadowmancer" },
      { sourceId = 676, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2243, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Sentry" },
      { sourceId = 4295, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 759, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2503, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Foreman" },
      { sourceId = 2855, sourceKind = "object", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 4428, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4438, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 6168, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 256795, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Fanatique du Crépuscule" },
      { sourceId = 259052, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Rog'mar Poacher" },
      { sourceId = 261711, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Empowered Brute" },
      { sourceId = 275046, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4104, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Screeching Windcaller" },
      { sourceId = 1062, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2241, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Thief" },
      { sourceId = 2320, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Nagaz" },
      { sourceId = 2415, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Warden Belamoore" },
      { sourceId = 2448, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Clerk Horrace Whitesteed" },
      { sourceId = 2618, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hammerfall Peon" },
      { sourceId = 2852, sourceKind = "unknown", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 3806, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Forsaken Infiltrator" },
      { sourceId = 4096, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galak Windchaser" },
      { sourceId = 4281, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scarlet Scout" },
      { sourceId = 4292, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 5044, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 6035, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 6575, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 259258, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Converted Farmer" },
      { sourceId = 262169, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Twilight Ritualist" },
      { sourceId = 263899, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1059, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ana'thek le Cruel" },
      { sourceId = 2423, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Lord Aliden Perenolde" },
      { sourceId = 3696, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ran Bloodtooth" },
      { sourceId = 3743, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Foulweald Warrior" },
      { sourceId = 3765, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bleakheart Satyr" },
      { sourceId = 4280, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4490, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Grenka Bloodscreech" },
      { sourceId = 4668, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Burning Blade Summoner" },
      { sourceId = 257900, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 261710, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Twilight Brute" },
      { sourceId = 275044, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4337] = {
      { sourceId = 4376, sourceKind = "npc", chance = 20.0000, sampleSize = 10, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4338] = {
      { sourceId = 667, sourceKind = "npc", chance = 3.1250, sampleSize = 32, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Guerrier Skullsplitter" },
      { sourceId = 2573, sourceKind = "npc", chance = 3.1250, sampleSize = 32, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Drywhisker Surveyor" },
      { sourceId = 669, sourceKind = "npc", chance = 24.1379, sampleSize = 29, drops = 7, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur Skullsplitter" },
      { sourceId = 2893, sourceKind = "npc", chance = 4.7619, sampleSize = 21, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2574, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Drywhisker Digger" },
      { sourceId = 4287, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 671, sourceKind = "npc", chance = 11.1111, sampleSize = 18, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 782, sourceKind = "npc", chance = 25.0000, sampleSize = 16, drops = 4, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Eclaireur Skullsplitter" },
      { sourceId = 256952, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Twilight Raider" },
      { sourceId = 258799, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 597, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 259987, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 128403, sourceKind = "unknown", chance = 16.6667, sampleSize = 12, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 783, sourceKind = "npc", chance = 40.0000, sampleSize = 10, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Berserker Skullsplitter" },
      { sourceId = 4834, sourceKind = "npc", chance = 22.2222, sampleSize = 9, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 784, sourceKind = "npc", chance = 25.0000, sampleSize = 8, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Belluaire Skullsplitter" },
      { sourceId = 660, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 760, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 256798, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Twilight Neophyte" },
      { sourceId = 256799, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4657, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 255770, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Redridge Mystic" },
      { sourceId = 263196, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2857, sourceKind = "object", chance = 20.0000, sampleSize = 5, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 258687, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 670, sourceKind = "npc", chance = 75.0000, sampleSize = 4, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sorcier-docteur Skullsplitter" },
      { sourceId = 254560, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Twilight Shadowmancer" },
      { sourceId = 128308, sourceKind = "unknown", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 256795, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Fanatique du Crépuscule" },
      { sourceId = 675, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1061, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Gan'zulah" },
      { sourceId = 4286, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 5044, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 260353, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 263899, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 5046, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4350] = {
      { sourceId = 4026, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Windcaller" },
    },
    [4361] = {
      { sourceId = 114, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4402] = {
      { sourceId = 1043, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Lost Whelp" },
      { sourceId = 262473, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Cinderscale Whelp" },
    },
    [4419] = {
      { sourceId = 782, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Eclaireur Skullsplitter" },
      { sourceId = 128403, sourceKind = "unknown", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4424] = {
      { sourceId = 258792, sourceKind = "npc", chance = 4.5455, sampleSize = 22, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2893, sourceKind = "npc", chance = 4.7619, sampleSize = 21, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 783, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Berserker Skullsplitter" },
    },
    [4428] = {
      { sourceId = 4040, sourceKind = "npc", chance = 30.0000, sampleSize = 10, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Cave Stalker" },
      { sourceId = 2350, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Forest Moss Creeper" },
      { sourceId = 3819, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wildthorn Stalker" },
      { sourceId = 3820, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wildthorn Venomspitter" },
    },
    [4433] = {
      { sourceId = 2656, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Waterlogged Letter" },
    },
    [4435] = {
      { sourceId = 2573, sourceKind = "npc", chance = 18.7500, sampleSize = 32, drops = 6, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Drywhisker Surveyor" },
      { sourceId = 2574, sourceKind = "npc", chance = 45.0000, sampleSize = 20, drops = 9, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Drywhisker Digger" },
      { sourceId = 2572, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Drywhisker Kobold" },
    },
    [4459] = {
      { sourceId = 740, sourceKind = "npc", chance = 14.2857, sampleSize = 14, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4460] = {
      { sourceId = 263141, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scaldaron" },
    },
    [4461] = {
      { sourceId = 687, sourceKind = "npc", chance = 25.5319, sampleSize = 47, drops = 12, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Jungle Stalker" },
      { sourceId = 2561, sourceKind = "npc", chance = 51.7241, sampleSize = 29, drops = 15, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highland Fleshstalker" },
      { sourceId = 686, sourceKind = "npc", chance = 33.3333, sampleSize = 15, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 854, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Young Jungle Stalker" },
      { sourceId = 856, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Young Lashtail Raptor" },
      { sourceId = 4351, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4479] = {
      { sourceId = 2760, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Burning Exile" },
    },
    [4483] = {
      { sourceId = 2689, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Stone of West Binding" },
    },
    [4484] = {
      { sourceId = 2691, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Stone of East Binding" },
    },
    [4485] = {
      { sourceId = 2690, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Stone of Outer Binding" },
    },
    [4487] = {
      { sourceId = 2707, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Maiden's Folly Charts" },
    },
    [4488] = {
      { sourceId = 2708, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Spirit of Silverpine Charts" },
    },
    [4489] = {
      { sourceId = 2709, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Maiden's Folly Log" },
    },
    [4490] = {
      { sourceId = 2710, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Spirit of Silverpine Log" },
    },
    [4492] = {
      { sourceId = 2712, sourceKind = "unknown", chance = 100.0000, sampleSize = 12, drops = 12, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Calcified Elven Gem" },
    },
    [4513] = {
      { sourceId = 2561, sourceKind = "npc", chance = 20.6897, sampleSize = 29, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highland Fleshstalker" },
    },
    [4516] = {
      { sourceId = 2599, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4517] = {
      { sourceId = 2597, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4536] = {
      { sourceId = 3112, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4537] = {
      { sourceId = 2849, sourceKind = "unknown", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Battered Chest" },
    },
    [4538] = {
      { sourceId = 2266, sourceKind = "npc", chance = 35.8491, sampleSize = 53, drops = 19, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmer" },
      { sourceId = 3999, sourceKind = "npc", chance = 3.8462, sampleSize = 26, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Windshear Digger" },
      { sourceId = 4442, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2451, sourceKind = "npc", chance = 36.8421, sampleSize = 19, drops = 7, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Farmer Kalaba" },
      { sourceId = 4623, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3458, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Razormane Seer" },
      { sourceId = 4436, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 12856, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ashenvale Outrunner" },
      { sourceId = 4515, sourceKind = "npc", chance = 33.3333, sampleSize = 6, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3457, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Razormane Stalker" },
      { sourceId = 4516, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4525, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4531, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2403, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Farmer Getz" },
      { sourceId = 2852, sourceKind = "unknown", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 6132, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Razorfen Servitor" },
    },
    [4539] = {
      { sourceId = 2574, sourceKind = "npc", chance = 10.0000, sampleSize = 20, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Drywhisker Digger" },
      { sourceId = 2857, sourceKind = "object", chance = 20.0000, sampleSize = 5, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 75299, sourceKind = "object", chance = 25.0000, sampleSize = 4, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 75300, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4541] = {
      { sourceId = 106319, sourceKind = "unknown", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4542] = {
      { sourceId = 2344, sourceKind = "npc", chance = 11.7647, sampleSize = 17, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2345, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3376, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bael'dun Soldier" },
    },
    [4544] = {
      { sourceId = 2857, sourceKind = "object", chance = 20.0000, sampleSize = 5, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 75299, sourceKind = "object", chance = 25.0000, sampleSize = 4, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 75300, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4552] = {
      { sourceId = 2735, sourceKind = "npc", chance = 8.0000, sampleSize = 25, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4553] = {
      { sourceId = 2735, sourceKind = "npc", chance = 44.0000, sampleSize = 25, drops = 11, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2359, sourceKind = "npc", chance = 25.0000, sampleSize = 20, drops = 5, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elemental Slave" },
      { sourceId = 92, sourceKind = "npc", chance = 75.0000, sampleSize = 4, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2592, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Rumbling Exile" },
    },
    [4555] = {
      { sourceId = 2408, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Snapjaw" },
      { sourceId = 260810, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4556] = {
      { sourceId = 4143, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sparkleshell Snapper" },
    },
    [4561] = {
      { sourceId = 95, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4564] = {
      { sourceId = 256092, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Shadowgale Shriekling" },
    },
    [4582] = {
      { sourceId = 2729, sourceKind = "npc", chance = 30.0000, sampleSize = 30, drops = 9, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 259267, sourceKind = "npc", chance = 8.3333, sampleSize = 24, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Plains Coyote" },
      { sourceId = 4685, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ley Hunter" },
    },
    [4583] = {
      { sourceId = 2729, sourceKind = "npc", chance = 13.3333, sampleSize = 30, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4685, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ley Hunter" },
      { sourceId = 268831, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Rôdeur des vallées" },
      { sourceId = 2728, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4584] = {
      { sourceId = 262065, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4585] = {
      { sourceId = 4378, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4376, sourceKind = "npc", chance = 30.0000, sampleSize = 10, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4411, sourceKind = "npc", chance = 50.0000, sampleSize = 8, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4413, sourceKind = "npc", chance = 42.8571, sampleSize = 7, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2565, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Giant Plains Creeper" },
      { sourceId = 858, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4586] = {
      { sourceId = 687, sourceKind = "npc", chance = 25.5319, sampleSize = 47, drops = 12, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Jungle Stalker" },
      { sourceId = 2561, sourceKind = "npc", chance = 6.8966, sampleSize = 29, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highland Fleshstalker" },
      { sourceId = 854, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Young Jungle Stalker" },
    },
    [4587] = {
      { sourceId = 687, sourceKind = "npc", chance = 8.5106, sampleSize = 47, drops = 4, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Jungle Stalker" },
      { sourceId = 854, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Young Jungle Stalker" },
      { sourceId = 4351, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4599] = {
      { sourceId = 669, sourceKind = "npc", chance = 10.3448, sampleSize = 29, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur Skullsplitter" },
      { sourceId = 782, sourceKind = "npc", chance = 12.5000, sampleSize = 16, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Eclaireur Skullsplitter" },
      { sourceId = 670, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sorcier-docteur Skullsplitter" },
      { sourceId = 676, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4601] = {
      { sourceId = 4149, sourceKind = "unknown", chance = 60.0000, sampleSize = 5, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
    },
    [4602] = {
      { sourceId = 258042, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4603] = {
      { sourceId = 35591, sourceKind = "object", chance = 2.2801, sampleSize = 307, drops = 7, tier = "confirmed", settled = true, provenance = "forever_observed", source = "everloot" },
      { sourceId = 262397, sourceKind = "npc", chance = 4.3478, sampleSize = 23, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Brinescale Skirmisher" },
    },
    [4605] = {
      { sourceId = 2849, sourceKind = "unknown", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Battered Chest" },
    },
    [4606] = {
      { sourceId = 1040, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3875, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 269134, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3877, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 247016, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2852, sourceKind = "unknown", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 3834, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Crazed Ancient" },
      { sourceId = 74448, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4607] = {
      { sourceId = 4308, sourceKind = "npc", chance = 3.3333, sampleSize = 30, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2857, sourceKind = "object", chance = 40.0000, sampleSize = 5, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
      { sourceId = 75299, sourceKind = "object", chance = 75.0000, sampleSize = 4, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2412, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Alina" },
    },
    [4608] = {
      { sourceId = 4149, sourceKind = "unknown", chance = 40.0000, sampleSize = 5, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Solid Chest" },
    },
    [4614] = {
      { sourceId = 6427, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4626] = {
      { sourceId = 2735, sourceKind = "npc", chance = 40.0000, sampleSize = 25, drops = 10, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4627] = {
      { sourceId = 92, sourceKind = "npc", chance = 75.0000, sampleSize = 4, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4633] = {
      { sourceId = 255069, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 260799, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4523, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4634] = {
      { sourceId = 4287, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4636] = {
      { sourceId = 687, sourceKind = "npc", chance = 2.1277, sampleSize = 47, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Jungle Stalker" },
      { sourceId = 2574, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Drywhisker Digger" },
      { sourceId = 263196, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4303, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 263899, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4658] = {
      { sourceId = 1397, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4661] = {
      { sourceId = 246990, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4712] = {
      { sourceId = 246600, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4715] = {
      { sourceId = 2344, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1043, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Lost Whelp" },
    },
    [4719] = {
      { sourceId = 6427, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4724] = {
      { sourceId = 2345, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4729] = {
      { sourceId = 255769, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Redridge Brute" },
    },
    [4740] = {
      { sourceId = 2955, sourceKind = "npc", chance = 100.0000, sampleSize = 3, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Plainstrider" },
    },
    [4757] = {
      { sourceId = 251661, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galestrider" },
      { sourceId = 271712, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Cloudrunner" },
    },
    [4775] = {
      { sourceId = 428, sourceKind = "npc", chance = 20.0000, sampleSize = 55, drops = 11, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dire Condor" },
    },
    [4776] = {
      { sourceId = 428, sourceKind = "npc", chance = 12.7273, sampleSize = 55, drops = 7, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dire Condor" },
      { sourceId = 250927, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Shadowgale Ursera" },
    },
    [4784] = {
      { sourceId = 2735, sourceKind = "npc", chance = 56.0000, sampleSize = 25, drops = 14, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2359, sourceKind = "npc", chance = 40.0000, sampleSize = 20, drops = 8, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elemental Slave" },
      { sourceId = 92, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4035, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Furious Stone Spirit" },
      { sourceId = 2592, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Rumbling Exile" },
      { sourceId = 4499, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Rok'Alim the Pounder" },
    },
    [4787] = {
      { sourceId = 2760, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Burning Exile" },
    },
    [4791] = {
      { sourceId = 268321, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [4873] = {
      { sourceId = 254588, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Windsong Crawler" },
    },
    [4874] = {
      { sourceId = 3812, sourceKind = "npc", chance = 25.9259, sampleSize = 27, drops = 7, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Clattering Crawler" },
    },
    [4926] = {
      { sourceId = 3238, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chen's Empty Keg" },
    },
    [5003] = {
      { sourceId = 75299, sourceKind = "object", chance = 25.0000, sampleSize = 4, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5011] = {
      { sourceId = 258102, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5017] = {
      { sourceId = 3376, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bael'dun Soldier" },
      { sourceId = 3378, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bael'dun Officer" },
      { sourceId = 3377, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bael'dun Rifleman" },
    },
    [5018] = {
      { sourceId = 3376, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bael'dun Soldier" },
      { sourceId = 3378, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bael'dun Officer" },
      { sourceId = 3377, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bael'dun Rifleman" },
      { sourceId = 6668, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Lord Cyrik Blackforge" },
    },
    [5019] = {
      { sourceId = 3376, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bael'dun Soldier" },
      { sourceId = 3378, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bael'dun Officer" },
      { sourceId = 3377, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bael'dun Rifleman" },
    },
    [5051] = {
      { sourceId = 3444, sourceKind = "npc", chance = 100.0000, sampleSize = 6, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dig Rat" },
    },
    [5075] = {
      { sourceId = 3764, sourceKind = "unknown", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Tin Vein" },
    },
    [5092] = {
      { sourceId = 3458, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Razormane Seer" },
    },
    [5093] = {
      { sourceId = 3457, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Razormane Stalker" },
    },
    [5094] = {
      { sourceId = 3459, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Razormane Warfrenzy" },
    },
    [5113] = {
      { sourceId = 2242, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Spy" },
      { sourceId = 2319, sourceKind = "npc", chance = 25.0000, sampleSize = 12, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Wizard" },
      { sourceId = 2246, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Assassin" },
      { sourceId = 2241, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Thief" },
      { sourceId = 2591, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2590, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Conjuror" },
    },
    [5115] = {
      { sourceId = 4022, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Harpy" },
      { sourceId = 4024, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Slayer" },
    },
    [5116] = {
      { sourceId = 4022, sourceKind = "npc", chance = 12.0000, sampleSize = 25, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Harpy" },
      { sourceId = 4026, sourceKind = "npc", chance = 17.6471, sampleSize = 17, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Windcaller" },
      { sourceId = 4025, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Ambusher" },
      { sourceId = 2831, sourceKind = "npc", chance = 25.0000, sampleSize = 12, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Giant Buzzard" },
      { sourceId = 4023, sourceKind = "npc", chance = 25.0000, sampleSize = 8, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Roguefeather" },
      { sourceId = 4027, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Storm Witch" },
      { sourceId = 2580, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elder Mesa Buzzard" },
    },
    [5117] = {
      { sourceId = 4100, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Screeching Harpy" },
      { sourceId = 4101, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Screeching Roguefeather" },
      { sourceId = 4490, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Grenka Bloodscreech" },
    },
    [5120] = {
      { sourceId = 3864, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5124] = {
      { sourceId = 3637, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3636, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5128] = {
      { sourceId = 259046, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Freshwater Crocolisk" },
    },
    [5133] = {
      { sourceId = 3238, sourceKind = "npc", chance = 42.8571, sampleSize = 7, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Stormhide" },
    },
    [5136] = {
      { sourceId = 2384, sourceKind = "npc", chance = 44.8276, sampleSize = 29, drops = 13, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Starving Mountain Lion" },
      { sourceId = 4013, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Pridewing Skyhunter" },
    },
    [5137] = {
      { sourceId = 4124, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Needles Cougar" },
    },
    [5212] = {
      { sourceId = 428, sourceKind = "npc", chance = 1.8182, sampleSize = 55, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dire Condor" },
    },
    [5215] = {
      { sourceId = 263141, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scaldaron" },
    },
    [5383] = {
      { sourceId = 3660, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Athrikus Narassin" },
    },
    [5388] = {
      { sourceId = 3696, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ran Bloodtooth" },
    },
    [5431] = {
      { sourceId = 256952, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Twilight Raider" },
    },
    [5440] = {
      { sourceId = 18036, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bottle of Disease" },
    },
    [5461] = {
      { sourceId = 4619, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Geltharis" },
    },
    [5464] = {
      { sourceId = 19022, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5465] = {
      { sourceId = 1195, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5466] = {
      { sourceId = 3125, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5469] = {
      { sourceId = 251661, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galestrider" },
    },
    [5470] = {
      { sourceId = 3238, sourceKind = "npc", chance = 57.1429, sampleSize = 7, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Stormhide" },
    },
    [5475] = {
      { sourceId = 3834, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Crazed Ancient" },
    },
    [5481] = {
      { sourceId = 3763, sourceKind = "npc", chance = 35.0000, sampleSize = 20, drops = 7, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Felmusk Shadowstalker" },
      { sourceId = 3762, sourceKind = "npc", chance = 38.4615, sampleSize = 13, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Felmusk Felsworn" },
      { sourceId = 3759, sourceKind = "npc", chance = 22.2222, sampleSize = 9, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Felmusk Rogue" },
      { sourceId = 3758, sourceKind = "npc", chance = 33.3333, sampleSize = 6, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Felmusk Satyr" },
    },
    [5490] = {
      { sourceId = 3717, sourceKind = "npc", chance = 71.4286, sampleSize = 14, drops = 10, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wrathtail Sorceress" },
      { sourceId = 3713, sourceKind = "npc", chance = 70.0000, sampleSize = 10, drops = 7, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wrathtail Wave Rider" },
      { sourceId = 3715, sourceKind = "npc", chance = 75.0000, sampleSize = 4, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wrathtail Sea Witch" },
      { sourceId = 3711, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wrathtail Myrmidon" },
      { sourceId = 3712, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wrathtail Razortail" },
    },
    [5503] = {
      { sourceId = 19017, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Giant Clam" },
    },
    [5504] = {
      { sourceId = 19018, sourceKind = "unknown", chance = 100.0000, sampleSize = 4, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5508] = {
      { sourceId = 3931, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Shadethicket Oracle" },
    },
    [5519] = {
      { sourceId = 19021, sourceKind = "unknown", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Rusty Chest" },
    },
    [5520] = {
      { sourceId = 19877, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Velinde's Locker" },
    },
    [5523] = {
      { sourceId = 3812, sourceKind = "npc", chance = 40.7407, sampleSize = 27, drops = 11, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Clattering Crawler" },
      { sourceId = 3814, sourceKind = "npc", chance = 29.6296, sampleSize = 27, drops = 8, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Spined Crawler" },
      { sourceId = 3717, sourceKind = "npc", chance = 50.0000, sampleSize = 14, drops = 7, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wrathtail Sorceress" },
      { sourceId = 3713, sourceKind = "npc", chance = 30.0000, sampleSize = 10, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wrathtail Wave Rider" },
      { sourceId = 3711, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wrathtail Myrmidon" },
    },
    [5524] = {
      { sourceId = 262397, sourceKind = "npc", chance = 34.7826, sampleSize = 23, drops = 8, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Brinescale Skirmisher" },
      { sourceId = 1024, sourceKind = "npc", chance = 31.2500, sampleSize = 16, drops = 5, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bluegill Murloc" },
      { sourceId = 1418, sourceKind = "npc", chance = 46.1538, sampleSize = 13, drops = 6, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bluegill Raider" },
      { sourceId = 258574, sourceKind = "npc", chance = 70.0000, sampleSize = 10, drops = 7, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mudfin Warrior" },
      { sourceId = 2376, sourceKind = "npc", chance = 22.2222, sampleSize = 9, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Torn Fin Oracle" },
      { sourceId = 258573, sourceKind = "npc", chance = 50.0000, sampleSize = 8, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mudfin Oracle" },
      { sourceId = 2377, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Torn Fin Tidehunter" },
      { sourceId = 2408, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Snapjaw" },
      { sourceId = 4802, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackfathom Tide Priestess" },
      { sourceId = 258588, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Jumbo Crawfish" },
      { sourceId = 2374, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Torn Fin Muckdweller" },
      { sourceId = 4805, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2375, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Torn Fin Coastrunner" },
      { sourceId = 4823, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1025, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bluegill Puddlejumper" },
      { sourceId = 4803, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackfathom Oracle" },
      { sourceId = 1259, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Gobbler" },
      { sourceId = 4819, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4825, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5536] = {
      { sourceId = 19284, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5538] = {
      { sourceId = 3984, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5543] = {
      { sourceId = 2451, sourceKind = "npc", chance = 5.2632, sampleSize = 19, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Farmer Kalaba" },
    },
    [5569] = {
      { sourceId = 3814, sourceKind = "npc", chance = 48.1481, sampleSize = 27, drops = 13, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Spined Crawler" },
      { sourceId = 4823, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 258818, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5571] = {
      { sourceId = 3125, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5582] = {
      { sourceId = 4020, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sap Beast" },
    },
    [5635] = {
      { sourceId = 2384, sourceKind = "npc", chance = 3.4483, sampleSize = 29, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Starving Mountain Lion" },
      { sourceId = 4022, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Harpy" },
      { sourceId = 4538, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1043, sourceKind = "npc", chance = 13.3333, sampleSize = 15, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Lost Whelp" },
      { sourceId = 2354, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Vicious Gray Bear" },
      { sourceId = 256092, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Shadowgale Shriekling" },
      { sourceId = 260800, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 260799, sourceKind = "npc", chance = 28.5714, sampleSize = 7, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4100, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Screeching Harpy" },
      { sourceId = 4027, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Storm Witch" },
      { sourceId = 3636, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3825, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ghostpaw Alpha" },
    },
    [5636] = {
      { sourceId = 2831, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Giant Buzzard" },
      { sourceId = 263343, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4693, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dread Flyer" },
    },
    [5637] = {
      { sourceId = 687, sourceKind = "npc", chance = 4.2553, sampleSize = 47, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Jungle Stalker" },
      { sourceId = 2729, sourceKind = "npc", chance = 6.6667, sampleSize = 30, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2561, sourceKind = "npc", chance = 10.3448, sampleSize = 29, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highland Fleshstalker" },
      { sourceId = 259267, sourceKind = "npc", chance = 4.1667, sampleSize = 24, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Plains Coyote" },
      { sourceId = 684, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 767, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4413, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 259054, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wildplains Patriarch" },
      { sourceId = 2385, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Feral Mountain Lion" },
      { sourceId = 3825, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ghostpaw Alpha" },
      { sourceId = 2563, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Plains Creeper" },
    },
    [5734] = {
      { sourceId = 3988, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Venture Co. Operator" },
    },
    [5741] = {
      { sourceId = 2359, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elemental Slave" },
      { sourceId = 4035, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Furious Stone Spirit" },
      { sourceId = 4120, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Thundering Boulderkin" },
      { sourceId = 4499, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Rok'Alim the Pounder" },
    },
    [5784] = {
      { sourceId = 1024, sourceKind = "npc", chance = 12.5000, sampleSize = 16, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bluegill Murloc" },
      { sourceId = 1025, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bluegill Puddlejumper" },
      { sourceId = 1259, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Gobbler" },
      { sourceId = 4820, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5785] = {
      { sourceId = 4361, sourceKind = "npc", chance = 16.6667, sampleSize = 18, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4362, sourceKind = "npc", chance = 12.5000, sampleSize = 16, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4363, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4360, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 879, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Saltscale Hunter" },
      { sourceId = 4358, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5791] = {
      { sourceId = 19861, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Henrig Lonebrow's Journal" },
    },
    [5792] = {
      { sourceId = 4421, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5793] = {
      { sourceId = 4421, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5796] = {
      { sourceId = 877, sourceKind = "npc", chance = 100.0000, sampleSize = 4, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Saltscale Forager" },
      { sourceId = 871, sourceKind = "npc", chance = 100.0000, sampleSize = 3, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Saltscale Warrior" },
      { sourceId = 879, sourceKind = "npc", chance = 100.0000, sampleSize = 3, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Saltscale Hunter" },
    },
    [5797] = {
      { sourceId = 2893, sourceKind = "npc", chance = 33.3333, sampleSize = 21, drops = 7, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2894, sourceKind = "npc", chance = 75.0000, sampleSize = 4, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5798] = {
      { sourceId = 19870, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Rocket Car Rubble" },
      { sourceId = 19873, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Rocket Car Rubble" },
    },
    [5801] = {
      { sourceId = 4538, sourceKind = "npc", chance = 10.0000, sampleSize = 20, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5803] = {
      { sourceId = 740, sourceKind = "npc", chance = 42.8571, sampleSize = 14, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 741, sourceKind = "npc", chance = 30.0000, sampleSize = 10, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5805] = {
      { sourceId = 4306, sourceKind = "npc", chance = 24.0000, sampleSize = 25, drops = 6, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4540, sourceKind = "npc", chance = 9.5238, sampleSize = 21, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4299, sourceKind = "npc", chance = 12.5000, sampleSize = 16, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4283, sourceKind = "npc", chance = 57.1429, sampleSize = 14, drops = 8, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scarlet Sentry" },
      { sourceId = 3983, sourceKind = "npc", chance = 37.5000, sampleSize = 8, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4293, sourceKind = "npc", chance = 25.0000, sampleSize = 8, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4301, sourceKind = "npc", chance = 85.7143, sampleSize = 7, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4302, sourceKind = "npc", chance = 80.0000, sampleSize = 5, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4303, sourceKind = "npc", chance = 100.0000, sampleSize = 4, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4300, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4284, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scarlet Augur" },
    },
    [5810] = {
      { sourceId = 2384, sourceKind = "npc", chance = 3.4483, sampleSize = 29, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Starving Mountain Lion" },
    },
    [5825] = {
      { sourceId = 4530, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5829] = {
      { sourceId = 2831, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Giant Buzzard" },
      { sourceId = 263348, sourceKind = "npc", chance = 75.0000, sampleSize = 4, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 263343, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5834] = {
      { sourceId = 19904, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mok'Morokk's Snuff" },
    },
    [5835] = {
      { sourceId = 19905, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mok'Morokk's Grog" },
    },
    [5836] = {
      { sourceId = 19906, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mok'Morokk's Strongbox" },
    },
    [5837] = {
      { sourceId = 4548, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Steelsnap" },
    },
    [5843] = {
      { sourceId = 4490, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Grenka Bloodscreech" },
    },
    [5844] = {
      { sourceId = 4499, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Rok'Alim the Pounder" },
    },
    [5847] = {
      { sourceId = 4361, sourceKind = "npc", chance = 33.3333, sampleSize = 18, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4362, sourceKind = "npc", chance = 12.5000, sampleSize = 16, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4363, sourceKind = "npc", chance = 33.3333, sampleSize = 9, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4360, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5848] = {
      { sourceId = 4154, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Salt Flats Scavenger" },
    },
    [5851] = {
      { sourceId = 4723, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Foreman Cozzle" },
    },
    [5852] = {
      { sourceId = 20691, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Cozzle's Footlocker" },
    },
    [5860] = {
      { sourceId = 20725, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "The Legacy of the Aspects" },
    },
    [5861] = {
      { sourceId = 20726, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5876] = {
      { sourceId = 20920, sourceKind = "object", chance = 100.0000, sampleSize = 18, drops = 18, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5880] = {
      { sourceId = 21277, sourceKind = "object", chance = 100.0000, sampleSize = 3, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Crate with Holes" },
    },
    [5881] = {
      { sourceId = 4832, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5882] = {
      { sourceId = 20925, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Captain's Footlocker" },
    },
    [5884] = {
      { sourceId = 4378, sourceKind = "npc", chance = 100.0000, sampleSize = 11, drops = 11, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4376, sourceKind = "npc", chance = 90.0000, sampleSize = 10, drops = 9, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [5897] = {
      { sourceId = 21530, sourceKind = "object", chance = 100.0000, sampleSize = 3, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Snufflenose Owner's Manual" },
    },
    [5959] = {
      { sourceId = 4411, sourceKind = "npc", chance = 37.5000, sampleSize = 8, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4413, sourceKind = "npc", chance = 42.8571, sampleSize = 7, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6071] = {
      { sourceId = 22550, sourceKind = "unknown", chance = 100.0000, sampleSize = 12, drops = 12, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Draenethyst Crystals" },
    },
    [6149] = {
      { sourceId = 783, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Berserker Skullsplitter" },
      { sourceId = 781, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur de têtes Skullsplitter" },
    },
    [6166] = {
      { sourceId = 2729, sourceKind = "npc", chance = 100.0000, sampleSize = 30, drops = 30, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6169] = {
      { sourceId = 1082, sourceKind = "npc", chance = 40.0000, sampleSize = 20, drops = 8, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sawtooth Crocolisk" },
    },
    [6250] = {
      { sourceId = 4685, sourceKind = "npc", chance = 100.0000, sampleSize = 6, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ley Hunter" },
      { sourceId = 4681, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mage Hunter" },
    },
    [6251] = {
      { sourceId = 4684, sourceKind = "npc", chance = 60.0000, sampleSize = 5, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Nether Sorceress" },
      { sourceId = 4682, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Nether Sister" },
    },
    [6252] = {
      { sourceId = 4680, sourceKind = "npc", chance = 50.0000, sampleSize = 10, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Doomwarder Captain" },
    },
    [6283] = {
      { sourceId = 36738, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6289] = {
      { sourceId = 35591, sourceKind = "object", chance = 6.1889, sampleSize = 307, drops = 19, tier = "confirmed", settled = true, provenance = "forever_observed", source = "everloot" },
    },
    [6291] = {
      { sourceId = 35591, sourceKind = "object", chance = 4.8860, sampleSize = 307, drops = 15, tier = "confirmed", settled = true, provenance = "forever_observed", source = "everloot" },
    },
    [6297] = {
      { sourceId = 251676, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wind Hollow" },
    },
    [6303] = {
      { sourceId = 35591, sourceKind = "object", chance = 33.2248, sampleSize = 307, drops = 102, tier = "confirmed", settled = true, provenance = "forever_observed", source = "everloot" },
    },
    [6308] = {
      { sourceId = 35591, sourceKind = "object", chance = 6.1889, sampleSize = 307, drops = 19, tier = "confirmed", settled = true, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2408, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Snapjaw" },
    },
    [6323] = {
      { sourceId = 3887, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6351] = {
      { sourceId = 35591, sourceKind = "object", chance = 0.3257, sampleSize = 307, drops = 1, tier = "confirmed", settled = true, provenance = "forever_observed", source = "everloot" },
    },
    [6353] = {
      { sourceId = 35591, sourceKind = "object", chance = 0.3257, sampleSize = 307, drops = 1, tier = "confirmed", settled = true, provenance = "forever_observed", source = "everloot" },
    },
    [6356] = {
      { sourceId = 35591, sourceKind = "object", chance = 1.6287, sampleSize = 307, drops = 5, tier = "confirmed", settled = true, provenance = "forever_observed", source = "everloot" },
    },
    [6358] = {
      { sourceId = 35591, sourceKind = "object", chance = 7.4919, sampleSize = 307, drops = 23, tier = "confirmed", settled = true, provenance = "forever_observed", source = "everloot" },
    },
    [6359] = {
      { sourceId = 35591, sourceKind = "object", chance = 7.1661, sampleSize = 307, drops = 22, tier = "confirmed", settled = true, provenance = "forever_observed", source = "everloot" },
    },
    [6361] = {
      { sourceId = 35591, sourceKind = "object", chance = 14.6580, sampleSize = 307, drops = 45, tier = "confirmed", settled = true, provenance = "forever_observed", source = "everloot" },
    },
    [6362] = {
      { sourceId = 35591, sourceKind = "object", chance = 3.9088, sampleSize = 307, drops = 12, tier = "confirmed", settled = true, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4361, sourceKind = "npc", chance = 11.1111, sampleSize = 18, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4362, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4143, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sparkleshell Snapper" },
      { sourceId = 4360, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6375] = {
      { sourceId = 250618, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6387] = {
      { sourceId = 260803, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highland Spider" },
    },
    [6395] = {
      { sourceId = 2373, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6396] = {
      { sourceId = 255066, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6398] = {
      { sourceId = 4306, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6406] = {
      { sourceId = 740, sourceKind = "npc", chance = 7.1429, sampleSize = 14, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6410] = {
      { sourceId = 4291, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6413] = {
      { sourceId = 258799, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6420] = {
      { sourceId = 1082, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sawtooth Crocolisk" },
    },
    [6438] = {
      { sourceId = 246664, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 247001, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 246600, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 246990, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 247003, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6439] = {
      { sourceId = 246664, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 246600, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6458] = {
      { sourceId = 35591, sourceKind = "object", chance = 0.3257, sampleSize = 307, drops = 1, tier = "confirmed", settled = true, provenance = "forever_observed", source = "everloot" },
    },
    [6461] = {
      { sourceId = 3654, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6470] = {
      { sourceId = 3637, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6530] = {
      { sourceId = 6426, sourceKind = "npc", chance = 11.1111, sampleSize = 18, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6537] = {
      { sourceId = 589, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6540] = {
      { sourceId = 3853, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6547] = {
      { sourceId = 5829, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Snort the Heckler" },
    },
    [6548] = {
      { sourceId = 250622, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6550] = {
      { sourceId = 1693, sourceKind = "npc", chance = 5.2632, sampleSize = 19, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6556] = {
      { sourceId = 1693, sourceKind = "npc", chance = 5.2632, sampleSize = 19, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6562] = {
      { sourceId = 2360, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmhand" },
    },
    [6564] = {
      { sourceId = 1024, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bluegill Murloc" },
      { sourceId = 3654, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6566] = {
      { sourceId = 2427, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Jailor Eston" },
    },
    [6575] = {
      { sourceId = 3853, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6581] = {
      { sourceId = 3875, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6588] = {
      { sourceId = 2266, sourceKind = "npc", chance = 1.8868, sampleSize = 53, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmer" },
    },
    [6599] = {
      { sourceId = 4280, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6600] = {
      { sourceId = 260800, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6604] = {
      { sourceId = 246602, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6613] = {
      { sourceId = 260800, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6631] = {
      { sourceId = 5775, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6679] = {
      { sourceId = 4438, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6681] = {
      { sourceId = 4424, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6684] = {
      { sourceId = 68865, sourceKind = "object", chance = 100.0000, sampleSize = 3, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Snufflenose Command Sticks" },
    },
    [6685] = {
      { sourceId = 4428, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6687] = {
      { sourceId = 4420, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6689] = {
      { sourceId = 4842, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6690] = {
      { sourceId = 4422, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6691] = {
      { sourceId = 4422, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6693] = {
      { sourceId = 4421, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6694] = {
      { sourceId = 4421, sourceKind = "npc", chance = 60.0000, sampleSize = 5, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6697] = {
      { sourceId = 4425, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6826] = {
      { sourceId = 4032, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Young Chimaera" },
      { sourceId = 4119, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elder Cloud Serpent" },
    },
    [6889] = {
      { sourceId = 428, sourceKind = "npc", chance = 67.2727, sampleSize = 55, drops = 37, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dire Condor" },
      { sourceId = 251661, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galestrider" },
      { sourceId = 271712, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Cloudrunner" },
      { sourceId = 1109, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6911] = {
      { sourceId = 4829, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [6931] = {
      { sourceId = 92013, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Tome of the Cabal" },
    },
    [6986] = {
      { sourceId = 2246, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Assassin" },
      { sourceId = 4668, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Burning Blade Summoner" },
    },
    [6997] = {
      { sourceId = 92423, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Damaged Chest" },
    },
    [7067] = {
      { sourceId = 2735, sourceKind = "npc", chance = 20.0000, sampleSize = 25, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2359, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elemental Slave" },
      { sourceId = 92, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7068] = {
      { sourceId = 4036, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Rogue Flame Spirit" },
    },
    [7072] = {
      { sourceId = 2595, sourceKind = "npc", chance = 95.0000, sampleSize = 20, drops = 19, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7073] = {
      { sourceId = 250926, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scrawny Ursera" },
    },
    [7096] = {
      { sourceId = 199, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7097] = {
      { sourceId = 251661, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galestrider" },
      { sourceId = 251291, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hippogryph Youth" },
    },
    [7100] = {
      { sourceId = 1505, sourceKind = "npc", chance = 25.0000, sampleSize = 12, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7101] = {
      { sourceId = 1505, sourceKind = "npc", chance = 41.6667, sampleSize = 12, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1504, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7146] = {
      { sourceId = 103821, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7270] = {
      { sourceId = 4054, sourceKind = "npc", chance = 100.0000, sampleSize = 12, drops = 12, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Laughing Sister" },
    },
    [7272] = {
      { sourceId = 103662, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bolt Charged Bramble" },
    },
    [7273] = {
      { sourceId = 2555, sourceKind = "npc", chance = 40.0000, sampleSize = 10, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Witherbark Witch Doctor" },
      { sourceId = 2556, sourceKind = "npc", chance = 62.5000, sampleSize = 8, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Witherbark Headhunter" },
      { sourceId = 2554, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Witherbark Axe Thrower" },
    },
    [7274] = {
      { sourceId = 103664, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7354] = {
      { sourceId = 75299, sourceKind = "object", chance = 25.0000, sampleSize = 4, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7411] = {
      { sourceId = 246664, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 260801, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7412] = {
      { sourceId = 4304, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7413] = {
      { sourceId = 4306, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2359, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elemental Slave" },
    },
    [7424] = {
      { sourceId = 587, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodscalp Warrior" },
    },
    [7434] = {
      { sourceId = 75300, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7435] = {
      { sourceId = 4295, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7438] = {
      { sourceId = 4304, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7444] = {
      { sourceId = 258792, sourceKind = "npc", chance = 4.5455, sampleSize = 22, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7450] = {
      { sourceId = 4436, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7459] = {
      { sourceId = 258792, sourceKind = "npc", chance = 9.0909, sampleSize = 22, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7461] = {
      { sourceId = 877, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Saltscale Forager" },
    },
    [7463] = {
      { sourceId = 259981, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7608] = {
      { sourceId = 3864, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7682] = {
      { sourceId = 3983, sourceKind = "npc", chance = 25.0000, sampleSize = 8, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7683] = {
      { sourceId = 3983, sourceKind = "npc", chance = 37.5000, sampleSize = 8, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7684] = {
      { sourceId = 4543, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7685] = {
      { sourceId = 4543, sourceKind = "npc", chance = 75.0000, sampleSize = 4, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7688] = {
      { sourceId = 6489, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7717] = {
      { sourceId = 3975, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7731] = {
      { sourceId = 6490, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7846] = {
      { sourceId = 2729, sourceKind = "npc", chance = 26.6667, sampleSize = 30, drops = 8, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7847] = {
      { sourceId = 2831, sourceKind = "npc", chance = 41.6667, sampleSize = 12, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Giant Buzzard" },
    },
    [7848] = {
      { sourceId = 2735, sourceKind = "npc", chance = 20.0000, sampleSize = 25, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7909] = {
      { sourceId = 2040, sourceKind = "unknown", chance = 14.2857, sampleSize = 7, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7912] = {
      { sourceId = 2735, sourceKind = "npc", chance = 12.0000, sampleSize = 25, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2040, sourceKind = "unknown", chance = 42.8571, sampleSize = 7, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 92, sourceKind = "npc", chance = 75.0000, sampleSize = 4, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [7973] = {
      { sourceId = 257001, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Vieil Appât-Pourri" },
    },
    [7992] = {
      { sourceId = 270664, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Venomweb Spitter" },
    },
    [7997] = {
      { sourceId = 590, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [8029] = {
      { sourceId = 4352, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [8120] = {
      { sourceId = 263141, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scaldaron" },
    },
    [8146] = {
      { sourceId = 687, sourceKind = "npc", chance = 4.2553, sampleSize = 47, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Jungle Stalker" },
      { sourceId = 772, sourceKind = "npc", chance = 18.1818, sampleSize = 11, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 259054, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wildplains Patriarch" },
    },
    [8150] = {
      { sourceId = 2735, sourceKind = "npc", chance = 20.0000, sampleSize = 25, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2359, sourceKind = "npc", chance = 20.0000, sampleSize = 20, drops = 4, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elemental Slave" },
      { sourceId = 2592, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Rumbling Exile" },
    },
    [8151] = {
      { sourceId = 667, sourceKind = "npc", chance = 28.1250, sampleSize = 32, drops = 9, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Guerrier Skullsplitter" },
      { sourceId = 669, sourceKind = "npc", chance = 17.2414, sampleSize = 29, drops = 5, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur Skullsplitter" },
      { sourceId = 780, sourceKind = "npc", chance = 7.1429, sampleSize = 28, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mystique Skullsplitter" },
      { sourceId = 696, sourceKind = "npc", chance = 18.5185, sampleSize = 27, drops = 5, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Lanceur de haches Skullsplitter" },
      { sourceId = 782, sourceKind = "npc", chance = 18.7500, sampleSize = 16, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Eclaireur Skullsplitter" },
      { sourceId = 784, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Belluaire Skullsplitter" },
      { sourceId = 670, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sorcier-docteur Skullsplitter" },
    },
    [8153] = {
      { sourceId = 667, sourceKind = "npc", chance = 3.1250, sampleSize = 32, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Guerrier Skullsplitter" },
      { sourceId = 696, sourceKind = "npc", chance = 7.4074, sampleSize = 27, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Lanceur de haches Skullsplitter" },
      { sourceId = 782, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Eclaireur Skullsplitter" },
      { sourceId = 783, sourceKind = "npc", chance = 20.0000, sampleSize = 10, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Berserker Skullsplitter" },
      { sourceId = 672, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur d’esprit Skullsplitter" },
    },
    [8177] = {
      { sourceId = 251918, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highlands Bandit" },
    },
    [8180] = {
      { sourceId = 95, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [8186] = {
      { sourceId = 4096, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galak Windchaser" },
    },
    [8365] = {
      { sourceId = 35591, sourceKind = "object", chance = 6.8404, sampleSize = 307, drops = 21, tier = "confirmed", settled = true, provenance = "forever_observed", source = "everloot" },
      { sourceId = 260810, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [8746] = {
      { sourceId = 4540, sourceKind = "npc", chance = 4.7619, sampleSize = 21, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [8747] = {
      { sourceId = 2573, sourceKind = "npc", chance = 3.1250, sampleSize = 32, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Drywhisker Surveyor" },
    },
    [8748] = {
      { sourceId = 1142, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosh'Ogg Brute" },
    },
    [8831] = {
      { sourceId = 657396, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9244] = {
      { sourceId = 142181, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Stolen Cargo" },
    },
    [9298] = {
      { sourceId = 671, sourceKind = "npc", chance = 5.5556, sampleSize = 18, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9332] = {
      { sourceId = 128403, sourceKind = "unknown", chance = 16.6667, sampleSize = 12, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 128308, sourceKind = "unknown", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9333] = {
      { sourceId = 128403, sourceKind = "unknown", chance = 16.6667, sampleSize = 12, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9334] = {
      { sourceId = 128403, sourceKind = "unknown", chance = 16.6667, sampleSize = 12, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 128308, sourceKind = "unknown", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9335] = {
      { sourceId = 128403, sourceKind = "unknown", chance = 25.0000, sampleSize = 12, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 128308, sourceKind = "unknown", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9451] = {
      { sourceId = 10757, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Boiling Elemental" },
    },
    [9747] = {
      { sourceId = 589, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9758] = {
      { sourceId = 590, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9770] = {
      { sourceId = 3989, sourceKind = "npc", chance = 4.7619, sampleSize = 21, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Venture Co. Logger" },
    },
    [9772] = {
      { sourceId = 4437, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9789] = {
      { sourceId = 2103, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dragonmaw Scout" },
    },
    [9793] = {
      { sourceId = 2268, sourceKind = "npc", chance = 2.0000, sampleSize = 50, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Footman" },
    },
    [9805] = {
      { sourceId = 14279, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9806] = {
      { sourceId = 14278, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9815] = {
      { sourceId = 1043, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Lost Whelp" },
    },
    [9822] = {
      { sourceId = 255069, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9827] = {
      { sourceId = 4306, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9831] = {
      { sourceId = 2503, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Foreman" },
    },
    [9835] = {
      { sourceId = 4296, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9837] = {
      { sourceId = 2375, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Torn Fin Coastrunner" },
    },
    [9839] = {
      { sourceId = 260801, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9840] = {
      { sourceId = 4308, sourceKind = "npc", chance = 3.3333, sampleSize = 30, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9849] = {
      { sourceId = 258331, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9851] = {
      { sourceId = 258799, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9858] = {
      { sourceId = 268321, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9866] = {
      { sourceId = 258792, sourceKind = "npc", chance = 4.5455, sampleSize = 22, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9875] = {
      { sourceId = 879, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Saltscale Hunter" },
    },
    [9877] = {
      { sourceId = 268300, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9879] = {
      { sourceId = 258574, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mudfin Warrior" },
    },
    [9891] = {
      { sourceId = 263196, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9892] = {
      { sourceId = 258799, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9901] = {
      { sourceId = 75300, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [9930] = {
      { sourceId = 669, sourceKind = "npc", chance = 3.4483, sampleSize = 29, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur Skullsplitter" },
    },
    [9933] = {
      { sourceId = 672, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur d’esprit Skullsplitter" },
    },
    [10285] = {
      { sourceId = 4378, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4413, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [10287] = {
      { sourceId = 4511, sourceKind = "npc", chance = 5.5556, sampleSize = 18, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [10300] = {
      { sourceId = 11561, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Undead Ravager" },
    },
    [10301] = {
      { sourceId = 258799, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [10302] = {
      { sourceId = 258792, sourceKind = "npc", chance = 4.5455, sampleSize = 22, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [10410] = {
      { sourceId = 3669, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [10411] = {
      { sourceId = 3673, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [10441] = {
      { sourceId = 3654, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [10601] = {
      { sourceId = 3763, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Felmusk Shadowstalker" },
    },
    [11098] = {
      { sourceId = 2266, sourceKind = "npc", chance = 1.8868, sampleSize = 53, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmer" },
    },
    [11143] = {
      { sourceId = 161752, sourceKind = "unknown", chance = 100.0000, sampleSize = 7, drops = 7, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Tool Bucket" },
    },
    [11164] = {
      { sourceId = 3759, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Felmusk Rogue" },
      { sourceId = 2372, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mudsnout Gnoll" },
      { sourceId = 4530, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [11225] = {
      { sourceId = 257915, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [11384] = {
      { sourceId = 4044, sourceKind = "npc", chance = 75.0000, sampleSize = 4, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackened Basilisk" },
      { sourceId = 4147, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Saltstone Basilisk" },
      { sourceId = 4041, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scorched Basilisk" },
    },
    [11390] = {
      { sourceId = 3866, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [11391] = {
      { sourceId = 4538, sourceKind = "npc", chance = 10.0000, sampleSize = 20, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4539, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [11392] = {
      { sourceId = 4538, sourceKind = "npc", chance = 30.0000, sampleSize = 20, drops = 6, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3866, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [11393] = {
      { sourceId = 4538, sourceKind = "npc", chance = 25.0000, sampleSize = 20, drops = 5, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4539, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [11394] = {
      { sourceId = 4538, sourceKind = "npc", chance = 15.0000, sampleSize = 20, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4539, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [11406] = {
      { sourceId = 2354, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Vicious Gray Bear" },
      { sourceId = 2351, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Gray Bear" },
      { sourceId = 2356, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elder Gray Bear" },
      { sourceId = 3811, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Giant Ashenvale Bear" },
    },
    [11416] = {
      { sourceId = 2831, sourceKind = "npc", chance = 25.0000, sampleSize = 12, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Giant Buzzard" },
      { sourceId = 2580, sourceKind = "npc", chance = 75.0000, sampleSize = 4, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elder Mesa Buzzard" },
      { sourceId = 4695, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Carrion Horror" },
    },
    [11418] = {
      { sourceId = 2831, sourceKind = "npc", chance = 16.6667, sampleSize = 12, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Giant Buzzard" },
      { sourceId = 4693, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dread Flyer" },
    },
    [11965] = {
      { sourceId = 2261, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Watchman" },
    },
    [11970] = {
      { sourceId = 4304, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [11984] = {
      { sourceId = 260804, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [11994] = {
      { sourceId = 4511, sourceKind = "npc", chance = 5.5556, sampleSize = 18, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [12031] = {
      { sourceId = 257888, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [12037] = {
      { sourceId = 1082, sourceKind = "npc", chance = 30.0000, sampleSize = 20, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sawtooth Crocolisk" },
      { sourceId = 2831, sourceKind = "npc", chance = 25.0000, sampleSize = 12, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Giant Buzzard" },
      { sourceId = 1150, sourceKind = "npc", chance = 75.0000, sampleSize = 4, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "River Crocolisk" },
      { sourceId = 2580, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elder Mesa Buzzard" },
      { sourceId = 260796, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4692, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dread Swoop" },
    },
    [12040] = {
      { sourceId = 2735, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [12047] = {
      { sourceId = 4525, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [12184] = {
      { sourceId = 687, sourceKind = "npc", chance = 48.9362, sampleSize = 47, drops = 23, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Jungle Stalker" },
      { sourceId = 2561, sourceKind = "npc", chance = 34.4828, sampleSize = 29, drops = 10, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highland Fleshstalker" },
      { sourceId = 686, sourceKind = "npc", chance = 40.0000, sampleSize = 15, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4352, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [12202] = {
      { sourceId = 772, sourceKind = "npc", chance = 18.1818, sampleSize = 11, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1085, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Elder Stranglethorn Tiger" },
      { sourceId = 682, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Stranglethorn Tiger" },
    },
    [12203] = {
      { sourceId = 2729, sourceKind = "npc", chance = 40.0000, sampleSize = 30, drops = 12, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 259267, sourceKind = "npc", chance = 29.1667, sampleSize = 24, drops = 7, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Plains Coyote" },
      { sourceId = 4304, sourceKind = "npc", chance = 42.8571, sampleSize = 7, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2728, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [12205] = {
      { sourceId = 4378, sourceKind = "npc", chance = 18.1818, sampleSize = 11, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4376, sourceKind = "npc", chance = 30.0000, sampleSize = 10, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4411, sourceKind = "npc", chance = 37.5000, sampleSize = 8, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4413, sourceKind = "npc", chance = 42.8571, sampleSize = 7, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 858, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [12223] = {
      { sourceId = 3866, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [12708] = {
      { sourceId = 175708, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Crossroads' Supply Crates" },
    },
    [12732] = {
      { sourceId = 175928, sourceKind = "unknown", chance = 100.0000, sampleSize = 10, drops = 10, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Incendia Agave" },
    },
    [12737] = {
      { sourceId = 175566, sourceKind = "unknown", chance = 100.0000, sampleSize = 3, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [13012] = {
      { sourceId = 2374, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Torn Fin Muckdweller" },
    },
    [14133] = {
      { sourceId = 4798, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [14171] = {
      { sourceId = 2351, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Gray Bear" },
    },
    [14179] = {
      { sourceId = 4126, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Crag Stalker" },
    },
    [14181] = {
      { sourceId = 4516, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [14183] = {
      { sourceId = 4518, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [14195] = {
      { sourceId = 4623, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [14226] = {
      { sourceId = 4363, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [14370] = {
      { sourceId = 3814, sourceKind = "npc", chance = 3.7037, sampleSize = 27, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Spined Crawler" },
    },
    [14373] = {
      { sourceId = 4436, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [14377] = {
      { sourceId = 4523, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [14560] = {
      { sourceId = 3636, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [14562] = {
      { sourceId = 4003, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Windshear Geomancer" },
    },
    [14571] = {
      { sourceId = 4807, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [14580] = {
      { sourceId = 10882, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Arikara" },
    },
    [14607] = {
      { sourceId = 4684, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Nether Sorceress" },
    },
    [14743] = {
      { sourceId = 3238, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Stormhide" },
    },
    [14747] = {
      { sourceId = 4815, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [14754] = {
      { sourceId = 4538, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [14758] = {
      { sourceId = 3752, sourceKind = "npc", chance = 4.1667, sampleSize = 24, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Xavian Rogue" },
    },
    [15005] = {
      { sourceId = 252802, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hungry Bandit" },
    },
    [15009] = {
      { sourceId = 256092, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Shadowgale Shriekling" },
    },
    [15018] = {
      { sourceId = 5775, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15110] = {
      { sourceId = 5763, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15113] = {
      { sourceId = 4128, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15118] = {
      { sourceId = 4050, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Cenarion Caretaker" },
    },
    [15213] = {
      { sourceId = 4540, sourceKind = "npc", chance = 4.7619, sampleSize = 21, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15222] = {
      { sourceId = 3862, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15224] = {
      { sourceId = 2266, sourceKind = "npc", chance = 1.8868, sampleSize = 53, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmer" },
      { sourceId = 260799, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15226] = {
      { sourceId = 256798, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Twilight Neophyte" },
      { sourceId = 4131, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15230] = {
      { sourceId = 246888, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15231] = {
      { sourceId = 4293, sourceKind = "npc", chance = 25.0000, sampleSize = 8, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4440, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15232] = {
      { sourceId = 3983, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15233] = {
      { sourceId = 741, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15234] = {
      { sourceId = 263196, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4542, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15242] = {
      { sourceId = 3752, sourceKind = "npc", chance = 4.1667, sampleSize = 24, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Xavian Rogue" },
      { sourceId = 3759, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Felmusk Rogue" },
    },
    [15243] = {
      { sourceId = 258792, sourceKind = "npc", chance = 4.5455, sampleSize = 22, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4540, sourceKind = "npc", chance = 4.7619, sampleSize = 21, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15244] = {
      { sourceId = 2247, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Enforcer" },
    },
    [15249] = {
      { sourceId = 74448, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15261] = {
      { sourceId = 780, sourceKind = "npc", chance = 3.5714, sampleSize = 28, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mystique Skullsplitter" },
      { sourceId = 258042, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15331] = {
      { sourceId = 3814, sourceKind = "npc", chance = 3.7037, sampleSize = 27, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Spined Crawler" },
    },
    [15338] = {
      { sourceId = 4531, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15346] = {
      { sourceId = 4538, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15347] = {
      { sourceId = 4515, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15510] = {
      { sourceId = 3713, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wrathtail Wave Rider" },
    },
    [15515] = {
      { sourceId = 4437, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15519] = {
      { sourceId = 4805, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15522] = {
      { sourceId = 4538, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15532] = {
      { sourceId = 4037, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Burning Ravager" },
    },
    [15542] = {
      { sourceId = 4440, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15545] = {
      { sourceId = 3801, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15556] = {
      { sourceId = 4538, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15798] = {
      { sourceId = 258687, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15892] = {
      { sourceId = 4133, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [15971] = {
      { sourceId = 3637, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [16205] = {
      { sourceId = 177926, sourceKind = "unknown", chance = 100.0000, sampleSize = 3, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Gaea Seed" },
    },
    [16304] = {
      { sourceId = 12677, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Shadumbra" },
    },
    [16312] = {
      { sourceId = 4036, sourceKind = "npc", chance = 40.0000, sampleSize = 15, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Rogue Flame Spirit" },
      { sourceId = 4037, sourceKind = "npc", chance = 28.5714, sampleSize = 7, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Burning Ravager" },
      { sourceId = 4038, sourceKind = "npc", chance = 33.3333, sampleSize = 6, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Burning Destroyer" },
    },
    [16646] = {
      { sourceId = 3717, sourceKind = "npc", chance = 7.1429, sampleSize = 14, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wrathtail Sorceress" },
      { sourceId = 4054, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Laughing Sister" },
      { sourceId = 3713, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wrathtail Wave Rider" },
      { sourceId = 3715, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wrathtail Sea Witch" },
    },
    [16650] = {
      { sourceId = 4054, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Laughing Sister" },
    },
    [16651] = {
      { sourceId = 12856, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ashenvale Outrunner" },
    },
    [16653] = {
      { sourceId = 3712, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wrathtail Razortail" },
    },
    [16655] = {
      { sourceId = 3782, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Shadethicket Stone Mover" },
    },
    [16743] = {
      { sourceId = 3749, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Foulweald Ursa" },
    },
    [16745] = {
      { sourceId = 178204, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Warsong Axe Shipment" },
    },
    [16747] = {
      { sourceId = 19021, sourceKind = "unknown", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Rusty Chest" },
    },
    [16748] = {
      { sourceId = 19021, sourceKind = "unknown", chance = 66.6667, sampleSize = 3, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Rusty Chest" },
    },
    [16762] = {
      { sourceId = 177964, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [16782] = {
      { sourceId = 12876, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [16784] = {
      { sourceId = 178186, sourceKind = "unknown", chance = 100.0000, sampleSize = 7, drops = 7, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sapphire of Aku'Mai" },
      { sourceId = 178185, sourceKind = "unknown", chance = 100.0000, sampleSize = 4, drops = 4, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sapphire of Aku'Mai" },
      { sourceId = 178184, sourceKind = "unknown", chance = 100.0000, sampleSize = 3, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sapphire of Aku'Mai" },
    },
    [16790] = {
      { sourceId = 4802, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackfathom Tide Priestess" },
    },
    [17008] = {
      { sourceId = 4421, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [17056] = {
      { sourceId = 428, sourceKind = "npc", chance = 14.5455, sampleSize = 55, drops = 8, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dire Condor" },
      { sourceId = 4022, sourceKind = "npc", chance = 32.0000, sampleSize = 25, drops = 8, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Harpy" },
      { sourceId = 4026, sourceKind = "npc", chance = 23.5294, sampleSize = 17, drops = 4, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Windcaller" },
      { sourceId = 4025, sourceKind = "npc", chance = 33.3333, sampleSize = 15, drops = 5, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Ambusher" },
      { sourceId = 4024, sourceKind = "npc", chance = 20.0000, sampleSize = 10, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Slayer" },
      { sourceId = 4023, sourceKind = "npc", chance = 37.5000, sampleSize = 8, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Roguefeather" },
      { sourceId = 4100, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Screeching Harpy" },
      { sourceId = 4027, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Storm Witch" },
      { sourceId = 4101, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Screeching Roguefeather" },
      { sourceId = 4154, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Salt Flats Scavenger" },
      { sourceId = 199, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [17057] = {
      { sourceId = 3814, sourceKind = "npc", chance = 37.0370, sampleSize = 27, drops = 10, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Spined Crawler" },
      { sourceId = 2595, sourceKind = "npc", chance = 25.0000, sampleSize = 20, drops = 5, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4361, sourceKind = "npc", chance = 16.6667, sampleSize = 18, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4362, sourceKind = "npc", chance = 37.5000, sampleSize = 16, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1024, sourceKind = "npc", chance = 31.2500, sampleSize = 16, drops = 5, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bluegill Murloc" },
      { sourceId = 1418, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bluegill Raider" },
      { sourceId = 4363, sourceKind = "npc", chance = 33.3333, sampleSize = 9, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4802, sourceKind = "npc", chance = 57.1429, sampleSize = 7, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackfathom Tide Priestess" },
      { sourceId = 4805, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4360, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 877, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Saltscale Forager" },
      { sourceId = 2375, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Torn Fin Coastrunner" },
      { sourceId = 1025, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bluegill Puddlejumper" },
      { sourceId = 4358, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4807, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2596, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Daggerspine Sorceress" },
      { sourceId = 4803, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackfathom Oracle" },
      { sourceId = 4819, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3711, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wrathtail Myrmidon" },
      { sourceId = 4359, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [17058] = {
      { sourceId = 262397, sourceKind = "npc", chance = 21.7391, sampleSize = 23, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Brinescale Skirmisher" },
      { sourceId = 2595, sourceKind = "npc", chance = 15.0000, sampleSize = 20, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4361, sourceKind = "npc", chance = 38.8889, sampleSize = 18, drops = 7, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4362, sourceKind = "npc", chance = 37.5000, sampleSize = 16, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1418, sourceKind = "npc", chance = 46.1538, sampleSize = 13, drops = 6, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bluegill Raider" },
      { sourceId = 258574, sourceKind = "npc", chance = 20.0000, sampleSize = 10, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mudfin Warrior" },
      { sourceId = 4363, sourceKind = "npc", chance = 44.4444, sampleSize = 9, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2376, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Torn Fin Oracle" },
      { sourceId = 258573, sourceKind = "npc", chance = 25.0000, sampleSize = 8, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mudfin Oracle" },
      { sourceId = 4360, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2596, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Daggerspine Sorceress" },
      { sourceId = 4359, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [19937] = {
      { sourceId = 4140, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scorpid Reaver" },
    },
    [20708] = {
      { sourceId = 35591, sourceKind = "object", chance = 0.3257, sampleSize = 307, drops = 1, tier = "confirmed", settled = true, provenance = "forever_observed", source = "everloot" },
    },
    [20709] = {
      { sourceId = 35591, sourceKind = "object", chance = 0.3257, sampleSize = 307, drops = 1, tier = "confirmed", settled = true, provenance = "forever_observed", source = "everloot" },
    },
    [20763] = {
      { sourceId = 255770, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Redridge Mystic" },
      { sourceId = 255769, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Redridge Brute" },
    },
    [21071] = {
      { sourceId = 35591, sourceKind = "object", chance = 1.9544, sampleSize = 307, drops = 6, tier = "confirmed", settled = true, provenance = "forever_observed", source = "everloot" },
    },
    [21114] = {
      { sourceId = 35591, sourceKind = "object", chance = 0.6515, sampleSize = 307, drops = 2, tier = "confirmed", settled = true, provenance = "forever_observed", source = "everloot" },
    },
    [21150] = {
      { sourceId = 35591, sourceKind = "object", chance = 0.3257, sampleSize = 307, drops = 1, tier = "confirmed", settled = true, provenance = "forever_observed", source = "everloot" },
    },
    [208185] = {
      { sourceId = 405879, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [208800] = {
      { sourceId = 407566, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Goblin Tome" },
    },
    [209844] = {
      { sourceId = 409501, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dalaran Digest" },
    },
    [209846] = {
      { sourceId = 409692, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scrolls" },
    },
    [209847] = {
      { sourceId = 409700, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Manual" },
    },
    [209851] = {
      { sourceId = 409711, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scrolls" },
    },
    [210177] = {
      { sourceId = 410299, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [211269] = {
      { sourceId = 2893, sourceKind = "npc", chance = 4.7619, sampleSize = 21, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [211784] = {
      { sourceId = 2384, sourceKind = "npc", chance = 3.4483, sampleSize = 29, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Starving Mountain Lion" },
      { sourceId = 4442, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1007, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Gnoll" },
      { sourceId = 4026, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Windcaller" },
      { sourceId = 3991, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Venture Co. Deforester" },
      { sourceId = 2269, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Miner" },
      { sourceId = 4293, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4515, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 255066, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3820, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wildthorn Venomspitter" },
      { sourceId = 2403, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Farmer Getz" },
      { sourceId = 2450, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Miner Hackett" },
    },
    [211786] = {
      { sourceId = 106319, sourceKind = "unknown", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [211853] = {
      { sourceId = 4022, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Harpy" },
      { sourceId = 4538, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4511, sourceKind = "npc", chance = 5.5556, sampleSize = 18, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2344, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4026, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Windcaller" },
      { sourceId = 4025, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Ambusher" },
      { sourceId = 4036, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Rogue Flame Spirit" },
      { sourceId = 2103, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dragonmaw Scout" },
      { sourceId = 4024, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Slayer" },
      { sourceId = 3456, sourceKind = "npc", chance = 33.3333, sampleSize = 6, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Razormane Pathfinder" },
      { sourceId = 3436, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Kuz" },
    },
    [211854] = {
      { sourceId = 4022, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Harpy" },
      { sourceId = 4514, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3991, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Venture Co. Deforester" },
      { sourceId = 3713, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wrathtail Wave Rider" },
      { sourceId = 4037, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Burning Ravager" },
      { sourceId = 4100, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Screeching Harpy" },
      { sourceId = 4802, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackfathom Tide Priestess" },
    },
    [211855] = {
      { sourceId = 2266, sourceKind = "npc", chance = 3.7736, sampleSize = 53, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Farmer" },
      { sourceId = 3374, sourceKind = "npc", chance = 4.5455, sampleSize = 22, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bael'dun Excavator" },
      { sourceId = 4514, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3762, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Felmusk Felsworn" },
      { sourceId = 4093, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galak Wrangler" },
      { sourceId = 246664, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3853, sourceKind = "npc", chance = 22.2222, sampleSize = 9, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3759, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Felmusk Rogue" },
      { sourceId = 12856, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ashenvale Outrunner" },
      { sourceId = 4811, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 247003, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 260803, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highland Spider" },
      { sourceId = 3802, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [213127] = {
      { sourceId = 780, sourceKind = "npc", chance = 7.1429, sampleSize = 28, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mystique Skullsplitter" },
    },
    [213421] = {
      { sourceId = 2318, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Argus Shadow Mage" },
    },
    [213422] = {
      { sourceId = 2570, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Boulderfist Shaman" },
    },
    [213527] = {
      { sourceId = 422911, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sealed Barrel" },
    },
    [213543] = {
      { sourceId = 4540, sourceKind = "npc", chance = 4.7619, sampleSize = 21, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4287, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [213544] = {
      { sourceId = 669, sourceKind = "npc", chance = 3.4483, sampleSize = 29, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur Skullsplitter" },
      { sourceId = 4287, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4361, sourceKind = "npc", chance = 5.5556, sampleSize = 18, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4291, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 677, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [213545] = {
      { sourceId = 4540, sourceKind = "npc", chance = 4.7619, sampleSize = 21, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4623, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [213546] = {
      { sourceId = 2561, sourceKind = "npc", chance = 3.4483, sampleSize = 29, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highland Fleshstalker" },
      { sourceId = 2271, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dalaran Shield Guard" },
      { sourceId = 4287, sourceKind = "npc", chance = 10.0000, sampleSize = 20, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 784, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Belluaire Skullsplitter" },
      { sourceId = 877, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Saltscale Forager" },
      { sourceId = 258797, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [213547] = {
      { sourceId = 6426, sourceKind = "npc", chance = 5.5556, sampleSize = 18, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 6427, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2554, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Witherbark Axe Thrower" },
    },
    [215376] = {
      { sourceId = 4287, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [215425] = {
      { sourceId = 424265, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Grave" },
    },
    [215815] = {
      { sourceId = 423896, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Manual" },
    },
    [215816] = {
      { sourceId = 423897, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scrolls" },
    },
    [215822] = {
      { sourceId = 423900, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Waterlogged Book" },
    },
    [220346] = {
      { sourceId = 441248, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Book" },
    },
    [248682] = {
      { sourceId = 3853, sourceKind = "npc", chance = 11.1111, sampleSize = 9, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 5761, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [248683] = {
      { sourceId = 1007, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mosshide Gnoll" },
    },
    [248685] = {
      { sourceId = 3812, sourceKind = "npc", chance = 3.7037, sampleSize = 27, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Clattering Crawler" },
    },
    [248686] = {
      { sourceId = 4440, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4798, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [248687] = {
      { sourceId = 4511, sourceKind = "npc", chance = 5.5556, sampleSize = 18, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 6426, sourceKind = "npc", chance = 5.5556, sampleSize = 18, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2344, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4095, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Galak Mauler" },
    },
    [248688] = {
      { sourceId = 4306, sourceKind = "npc", chance = 4.0000, sampleSize = 25, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4538, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4304, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [248689] = {
      { sourceId = 2267, sourceKind = "npc", chance = 2.0000, sampleSize = 50, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Peasant" },
    },
    [248690] = {
      { sourceId = 2893, sourceKind = "npc", chance = 4.7619, sampleSize = 21, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4287, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [248691] = {
      { sourceId = 2573, sourceKind = "npc", chance = 3.1250, sampleSize = 32, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Drywhisker Surveyor" },
      { sourceId = 262397, sourceKind = "npc", chance = 4.3478, sampleSize = 23, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Brinescale Skirmisher" },
      { sourceId = 782, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Eclaireur Skullsplitter" },
      { sourceId = 256799, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [248692] = {
      { sourceId = 686, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 258799, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [248693] = {
      { sourceId = 687, sourceKind = "npc", chance = 2.1277, sampleSize = 47, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Jungle Stalker" },
    },
    [248694] = {
      { sourceId = 2729, sourceKind = "npc", chance = 3.3333, sampleSize = 30, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 669, sourceKind = "npc", chance = 3.4483, sampleSize = 29, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Chasseur Skullsplitter" },
      { sourceId = 2565, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Giant Plains Creeper" },
    },
    [248702] = {
      { sourceId = 3991, sourceKind = "npc", chance = 6.6667, sampleSize = 15, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Venture Co. Deforester" },
    },
    [248705] = {
      { sourceId = 6426, sourceKind = "npc", chance = 5.5556, sampleSize = 18, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4437, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [248706] = {
      { sourceId = 4538, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [248707] = {
      { sourceId = 4442, sourceKind = "npc", chance = 5.0000, sampleSize = 20, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1400, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wetlands Crocolisk" },
      { sourceId = 4814, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [248708] = {
      { sourceId = 2242, sourceKind = "npc", chance = 5.8824, sampleSize = 17, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Syndicate Spy" },
      { sourceId = 257888, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 2619, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hammerfall Grunt" },
    },
    [248709] = {
      { sourceId = 660, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [248710] = {
      { sourceId = 4133, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 258804, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [249391] = {
      { sourceId = 1735, sourceKind = "object", chance = 6.4516, sampleSize = 31, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 1732, sourceKind = "unknown", chance = 3.4483, sampleSize = 29, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Tin Vein" },
    },
    [249399] = {
      { sourceId = 3727, sourceKind = "unknown", chance = 7.6923, sampleSize = 13, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mageroyal" },
      { sourceId = 1619, sourceKind = "unknown", chance = 33.3333, sampleSize = 6, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3726, sourceKind = "unknown", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Earthroot" },
    },
    [250188] = {
      { sourceId = 428, sourceKind = "npc", chance = 3.6364, sampleSize = 55, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Dire Condor" },
    },
    [251388] = {
      { sourceId = 937, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Kurzen Jungle Fighter" },
    },
    [251461] = {
      { sourceId = 2893, sourceKind = "npc", chance = 4.7619, sampleSize = 21, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [251925] = {
      { sourceId = 250926, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scrawny Ursera" },
    },
    [251961] = {
      { sourceId = 246020, sourceKind = "npc", chance = 100.0000, sampleSize = 3, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [252022] = {
      { sourceId = 251918, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highlands Bandit" },
      { sourceId = 252820, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bandit Highwayman" },
    },
    [252030] = {
      { sourceId = 251918, sourceKind = "npc", chance = 27.2727, sampleSize = 11, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highlands Bandit" },
    },
    [252031] = {
      { sourceId = 252664, sourceKind = "npc", chance = 27.2727, sampleSize = 11, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Al'Aketh Stormchaser" },
    },
    [252032] = {
      { sourceId = 251918, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highlands Bandit" },
      { sourceId = 252664, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Al'Aketh Stormchaser" },
    },
    [252665] = {
      { sourceId = 251115, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Urs'anah" },
    },
    [252671] = {
      { sourceId = 256092, sourceKind = "npc", chance = 50.0000, sampleSize = 12, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Shadowgale Shriekling" },
      { sourceId = 251245, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Prideclaw" },
    },
    [252760] = {
      { sourceId = 252068, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Al'Aketh Stormcaller" },
    },
    [253596] = {
      { sourceId = 252820, sourceKind = "npc", chance = 33.3333, sampleSize = 6, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bandit Highwayman" },
    },
    [254378] = {
      { sourceId = 256092, sourceKind = "npc", chance = 8.3333, sampleSize = 12, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Shadowgale Shriekling" },
    },
    [254432] = {
      { sourceId = 4659, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [255658] = {
      { sourceId = 253511, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Al'Aketh Pillager" },
    },
    [255730] = {
      { sourceId = 6575, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [256036] = {
      { sourceId = 269175, sourceKind = "npc", chance = 33.3333, sampleSize = 6, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [256037] = {
      { sourceId = 269175, sourceKind = "npc", chance = 50.0000, sampleSize = 6, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [257224] = {
      { sourceId = 251676, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wind Hollow" },
    },
    [257945] = {
      { sourceId = 251918, sourceKind = "npc", chance = 18.1818, sampleSize = 11, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Highlands Bandit" },
    },
    [258530] = {
      { sourceId = 757, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [258771] = {
      { sourceId = 252664, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Al'Aketh Stormchaser" },
      { sourceId = 253511, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Al'Aketh Pillager" },
    },
    [258772] = {
      { sourceId = 613286, sourceKind = "unknown", chance = 100.0000, sampleSize = 6, drops = 6, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Raw Windstone" },
    },
    [260347] = {
      { sourceId = 11559, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Outcast Necromancer" },
    },
    [262888] = {
      { sourceId = 2268, sourceKind = "npc", chance = 2.0000, sampleSize = 50, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hillsbrad Footman" },
      { sourceId = 2354, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Vicious Gray Bear" },
      { sourceId = 2345, sourceKind = "npc", chance = 14.2857, sampleSize = 7, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 3854, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [262889] = {
      { sourceId = 687, sourceKind = "npc", chance = 2.1277, sampleSize = 47, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Jungle Stalker" },
      { sourceId = 259267, sourceKind = "npc", chance = 4.1667, sampleSize = 24, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Plains Coyote" },
      { sourceId = 782, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Eclaireur Skullsplitter" },
      { sourceId = 4362, sourceKind = "npc", chance = 6.2500, sampleSize = 16, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 259987, sourceKind = "npc", chance = 7.6923, sampleSize = 13, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 259981, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [263493] = {
      { sourceId = 617839, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Hippogryph Down" },
    },
    [265141] = {
      { sourceId = 252664, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Al'Aketh Stormchaser" },
    },
    [265475] = {
      { sourceId = 253622, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Commander Haalien" },
    },
    [265476] = {
      { sourceId = 253622, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Commander Haalien" },
    },
    [265806] = {
      { sourceId = 620422, sourceKind = "unknown", chance = 100.0000, sampleSize = 18, drops = 18, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [265808] = {
      { sourceId = 620424, sourceKind = "unknown", chance = 100.0000, sampleSize = 5, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Freshly Picked Berries" },
    },
    [266148] = {
      { sourceId = 256952, sourceKind = "npc", chance = 20.0000, sampleSize = 15, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Twilight Raider" },
    },
    [266157] = {
      { sourceId = 258588, sourceKind = "npc", chance = 33.3333, sampleSize = 6, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Jumbo Crawfish" },
    },
    [266252] = {
      { sourceId = 259258, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Converted Farmer" },
    },
    [266888] = {
      { sourceId = 259055, sourceKind = "npc", chance = 28.5714, sampleSize = 14, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 259054, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wildplains Patriarch" },
    },
    [266897] = {
      { sourceId = 624265, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Stolen Tools" },
    },
    [267266] = {
      { sourceId = 258574, sourceKind = "npc", chance = 30.0000, sampleSize = 10, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mudfin Warrior" },
      { sourceId = 258573, sourceKind = "npc", chance = 12.5000, sampleSize = 8, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Mudfin Oracle" },
    },
    [267474] = {
      { sourceId = 252664, sourceKind = "npc", chance = 9.0909, sampleSize = 11, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Al'Aketh Stormchaser" },
    },
    [268341] = {
      { sourceId = 257001, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Vieil Appât-Pourri" },
    },
    [268346] = {
      { sourceId = 629451, sourceKind = "unknown", chance = 100.0000, sampleSize = 5, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Powder Keg" },
    },
    [268506] = {
      { sourceId = 629472, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [268520] = {
      { sourceId = 257861, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Amiral Lamora" },
    },
    [268535] = {
      { sourceId = 250618, sourceKind = "npc", chance = 100.0000, sampleSize = 3, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 250622, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 250656, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 250626, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 255109, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 255964, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [268633] = {
      { sourceId = 260244, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Battrodon monstrueux" },
    },
    [268664] = {
      { sourceId = 630588, sourceKind = "unknown", chance = 100.0000, sampleSize = 8, drops = 8, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Rotflesh Mushroom" },
    },
    [269719] = {
      { sourceId = 640104, sourceKind = "unknown", chance = 80.0000, sampleSize = 10, drops = 8, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sprung Trap" },
    },
    [269739] = {
      { sourceId = 640104, sourceKind = "unknown", chance = 20.0000, sampleSize = 10, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Sprung Trap" },
    },
    [270305] = {
      { sourceId = 262397, sourceKind = "npc", chance = 39.1304, sampleSize = 23, drops = 9, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Brinescale Skirmisher" },
    },
    [270308] = {
      { sourceId = 642943, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [270309] = {
      { sourceId = 642944, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [270310] = {
      { sourceId = 642945, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [270311] = {
      { sourceId = 642946, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [270333] = {
      { sourceId = 259979, sourceKind = "npc", chance = 52.9412, sampleSize = 17, drops = 9, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 259987, sourceKind = "npc", chance = 30.7692, sampleSize = 13, drops = 4, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 259981, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [270343] = {
      { sourceId = 258792, sourceKind = "npc", chance = 18.1818, sampleSize = 22, drops = 4, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 263196, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [270866] = {
      { sourceId = 260326, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [271100] = {
      { sourceId = 260800, sourceKind = "npc", chance = 30.0000, sampleSize = 10, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 260801, sourceKind = "npc", chance = 50.0000, sampleSize = 6, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [271205] = {
      { sourceId = 250660, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [271210] = {
      { sourceId = 256097, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [271612] = {
      { sourceId = 263141, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Scaldaron" },
    },
    [271778] = {
      { sourceId = 263348, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [271872] = {
      { sourceId = 214519, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Incinerator Gar'im" },
    },
    [271893] = {
      { sourceId = 649094, sourceKind = "unknown", chance = 100.0000, sampleSize = 22, drops = 22, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Rock Pile" },
    },
    [273025] = {
      { sourceId = 260325, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [273029] = {
      { sourceId = 260326, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [273031] = {
      { sourceId = 245999, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [273032] = {
      { sourceId = 247126, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [273033] = {
      { sourceId = 247126, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [273035] = {
      { sourceId = 245999, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [273037] = {
      { sourceId = 246003, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [273038] = {
      { sourceId = 246003, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [273040] = {
      { sourceId = 246008, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [273041] = {
      { sourceId = 246008, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [273043] = {
      { sourceId = 246016, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [273044] = {
      { sourceId = 246016, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [273045] = {
      { sourceId = 246016, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [273047] = {
      { sourceId = 246017, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [273049] = {
      { sourceId = 246020, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [273052] = {
      { sourceId = 246020, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [273053] = {
      { sourceId = 247032, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [273054] = {
      { sourceId = 247032, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [273103] = {
      { sourceId = 246020, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [273169] = {
      { sourceId = 650929, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [273456] = {
      { sourceId = 3914, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [273839] = {
      { sourceId = 4887, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [274047] = {
      { sourceId = 4654, sourceKind = "npc", chance = 42.8571, sampleSize = 7, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4657, sourceKind = "npc", chance = 16.6667, sampleSize = 6, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 4659, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [274149] = {
      { sourceId = 6168, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [274152] = {
      { sourceId = 6168, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [274155] = {
      { sourceId = 6168, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [274159] = {
      { sourceId = 4424, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [274160] = {
      { sourceId = 4422, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [274290] = {
      { sourceId = 3983, sourceKind = "npc", chance = 37.5000, sampleSize = 8, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [274292] = {
      { sourceId = 3974, sourceKind = "npc", chance = 100.0000, sampleSize = 3, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [274294] = {
      { sourceId = 6487, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [274463] = {
      { sourceId = 4421, sourceKind = "npc", chance = 20.0000, sampleSize = 5, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [274599] = {
      { sourceId = 258905, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [274600] = {
      { sourceId = 258905, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [274601] = {
      { sourceId = 258924, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [274603] = {
      { sourceId = 260042, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [274605] = {
      { sourceId = 260042, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [274606] = {
      { sourceId = 260202, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [274608] = {
      { sourceId = 260243, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [274612] = {
      { sourceId = 263886, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [274613] = {
      { sourceId = 258924, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [274614] = {
      { sourceId = 260202, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [274995] = {
      { sourceId = 258966, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [275001] = {
      { sourceId = 259281, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [275008] = {
      { sourceId = 258968, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [275851] = {
      { sourceId = 656366, sourceKind = "unknown", chance = 100.0000, sampleSize = 3, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [275996] = {
      { sourceId = 656681, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [275997] = {
      { sourceId = 246664, sourceKind = "npc", chance = 30.0000, sampleSize = 10, drops = 3, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 708078, sourceKind = "unknown", chance = 100.0000, sampleSize = 8, drops = 8, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 246017, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [276158] = {
      { sourceId = 246664, sourceKind = "npc", chance = 10.0000, sampleSize = 10, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 246888, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [276160] = {
      { sourceId = 246664, sourceKind = "npc", chance = 50.0000, sampleSize = 10, drops = 5, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 247001, sourceKind = "npc", chance = 50.0000, sampleSize = 4, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 247003, sourceKind = "npc", chance = 100.0000, sampleSize = 3, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 246888, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 246600, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 246992, sourceKind = "npc", chance = 100.0000, sampleSize = 2, drops = 2, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [276561] = {
      { sourceId = 659376, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [276894] = {
      { sourceId = 260202, sourceKind = "npc", chance = 66.6667, sampleSize = 3, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [277331] = {
      { sourceId = 660930, sourceKind = "unknown", chance = 100.0000, sampleSize = 5, drops = 5, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Pile of Complicated Parts" },
    },
    [277936] = {
      { sourceId = 4022, sourceKind = "npc", chance = 12.0000, sampleSize = 25, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Harpy" },
      { sourceId = 4026, sourceKind = "npc", chance = 23.5294, sampleSize = 17, drops = 4, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Windcaller" },
      { sourceId = 4025, sourceKind = "npc", chance = 20.0000, sampleSize = 15, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Bloodfury Ambusher" },
    },
    [278191] = {
      { sourceId = 666694, sourceKind = "unknown", chance = 100.0000, sampleSize = 7, drops = 7, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Gnomish Garbage" },
    },
    [278868] = {
      { sourceId = 668295, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Tremayne Family Blacksmithing Techniques" },
    },
    [279385] = {
      { sourceId = 1043, sourceKind = "npc", chance = 26.6667, sampleSize = 15, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Lost Whelp" },
      { sourceId = 1069, sourceKind = "npc", chance = 60.0000, sampleSize = 5, drops = 3, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Crimson Whelp" },
      { sourceId = 1042, sourceKind = "npc", chance = 50.0000, sampleSize = 2, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Red Whelp" },
    },
    [279469] = {
      { sourceId = 670427, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [279821] = {
      { sourceId = 670773, sourceKind = "unknown", chance = 100.0000, sampleSize = 4, drops = 4, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Khaz Modan Timber" },
      { sourceId = 670771, sourceKind = "unknown", chance = 100.0000, sampleSize = 3, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Khaz Modan Timber" },
    },
    [279822] = {
      { sourceId = 670774, sourceKind = "unknown", chance = 100.0000, sampleSize = 7, drops = 7, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Khaz Modan Iron" },
    },
    [279915] = {
      { sourceId = 670962, sourceKind = "unknown", chance = 100.0000, sampleSize = 2, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Nord'el" },
    },
    [279991] = {
      { sourceId = 671154, sourceKind = "unknown", chance = 100.0000, sampleSize = 12, drops = 12, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [280092] = {
      { sourceId = 671644, sourceKind = "unknown", chance = 100.0000, sampleSize = 10, drops = 10, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Wyrmtail" },
    },
    [280319] = {
      { sourceId = 1111, sourceKind = "npc", chance = 40.0000, sampleSize = 5, drops = 2, tier = "verified", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Leech Stalker" },
    },
    [280413] = {
      { sourceId = 672508, sourceKind = "unknown", chance = 100.0000, sampleSize = 3, drops = 3, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Flintfire's Shipment" },
    },
    [280839] = {
      { sourceId = 673385, sourceKind = "unknown", chance = 100.0000, sampleSize = 10, drops = 10, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Blackrock Supplies" },
    },
    [280841] = {
      { sourceId = 673390, sourceKind = "unknown", chance = 100.0000, sampleSize = 7, drops = 7, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Weapon Rack" },
      { sourceId = 673399, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Stolen Weapon" },
    },
    [281014] = {
      { sourceId = 673431, sourceKind = "unknown", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Kurothel's Knapsack" },
    },
    [281052] = {
      { sourceId = 263315, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot", sourceName = "Ombassa" },
    },
    [284383] = {
      { sourceId = 4066, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [284844] = {
      { sourceId = 275046, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [286430] = {
      { sourceId = 264773, sourceKind = "npc", chance = 100.0000, sampleSize = 1, drops = 1, tier = "reported", settled = false, provenance = "forever_observed", source = "everloot" },
    },
    [286989] = {
      { sourceId = 255072, sourceKind = "npc", chance = 25.0000, sampleSize = 4, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
      { sourceId = 246990, sourceKind = "npc", chance = 33.3333, sampleSize = 3, drops = 1, tier = "confirmed", settled = false, provenance = "forever_observed", source = "everloot" },
    },
  },
}
