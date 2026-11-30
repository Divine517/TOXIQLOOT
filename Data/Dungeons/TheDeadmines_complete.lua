--[[
  TOXIQLOOT – cleaned dungeon module.
  Derived from TheDeadmines.lua: removed global AtlasLoot KEYS group (schl_ssel).
  Instance-specific keys remain only if listed under a real boss/group.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "TheDeadmines",
  category = "dungeons",
  name = "Die Todesminen",
  level = {17, 26},
  status = "confirmed",
  source = "AtlasLoot Classic Forever (GPLv2)",
  groups = {
    {
      id = "rhahk_zor",
      name = "Rhahk'Zor",
      status = "confirmed",
      items = {
        { itemId = 872, status = "confirmed" },
        { itemId = 5187, status = "confirmed" },
        { itemId = 273289, status = "confirmed" },
        { itemId = 251362, status = "confirmed" },
        { itemId = 251364, status = "confirmed" },
        { itemId = 253906, status = "confirmed" },
      },
    },
    {
      id = "miner_johnson",
      name = "Miner Johnson",
      status = "confirmed",
      items = {
        { itemId = 5443, status = "confirmed" },
        { itemId = 5444, status = "confirmed" },
      },
    },
    {
      id = "sneed",
      name = "Sneed",
      status = "confirmed",
      items = {
        { itemId = 5194, status = "confirmed" },
        { itemId = 5195, status = "confirmed" },
        { itemId = 285292, status = "confirmed" },
        { itemId = 273293, status = "confirmed" },
        { itemId = 273092, status = "confirmed" },
        { itemId = 251360, status = "confirmed" },
        { itemId = 251364, status = "confirmed" },
        { itemId = 253902, status = "confirmed" },
      },
    },
    {
      id = "sneed_s_shredder",
      name = "Sneed's Shredder",
      status = "confirmed",
      items = {
        { itemId = 1937, status = "confirmed" },
        { itemId = 2169, status = "confirmed" },
        { itemId = 285292, status = "confirmed" },
      },
    },
    {
      id = "gilnid",
      name = "Gilnid",
      status = "confirmed",
      items = {
        { itemId = 1156, status = "confirmed" },
        { itemId = 5199, status = "confirmed" },
        { itemId = 273297, status = "confirmed" },
        { itemId = 252777, status = "confirmed" },
        { itemId = 252778, status = "confirmed" },
        { itemId = 252780, status = "confirmed" },
        { itemId = 252782, status = "confirmed" },
        { itemId = 253904, status = "confirmed" },
        { itemId = 253906, status = "confirmed" },
        { itemId = 273086, status = "confirmed" },
      },
    },
    {
      id = "mr_smite",
      name = "Mr. Smite",
      status = "confirmed",
      items = {
        { itemId = 7230, status = "confirmed" },
        { itemId = 5192, status = "confirmed" },
        { itemId = 5196, status = "confirmed" },
        { itemId = 284715, status = "confirmed" },
        { itemId = 251362, status = "confirmed" },
        { itemId = 252779, status = "confirmed" },
        { itemId = 252780, status = "confirmed" },
        { itemId = 252781, status = "confirmed" },
        { itemId = 252782, status = "confirmed" },
      },
    },
    {
      id = "captain_greenskin",
      name = "Captain Greenskin",
      status = "confirmed",
      items = {
        { itemId = 5201, status = "confirmed" },
        { itemId = 10403, status = "confirmed" },
        { itemId = 5200, status = "confirmed" },
      },
    },
    {
      id = "edwin_vancleef",
      name = "Edwin VanCleef",
      status = "confirmed",
      items = {
        { itemId = 5193, status = "confirmed" },
        { itemId = 5202, status = "confirmed" },
        { itemId = 10399, status = "confirmed" },
        { itemId = 5191, status = "confirmed" },
        { itemId = 2874, status = "confirmed" },
        { itemId = 252799, status = "confirmed" },
        { itemId = 252800, status = "confirmed" },
        { itemId = 252801, status = "confirmed" },
        { itemId = 252803, status = "confirmed" },
        { itemId = 253938, status = "confirmed" },
        { itemId = 253948, status = "confirmed" },
      },
    },
    {
      id = "cookie",
      name = "Cookie",
      status = "confirmed",
      items = {
        { itemId = 5198, status = "confirmed" },
        { itemId = 5197, status = "confirmed" },
        { itemId = 8490, status = "confirmed" },
        { itemId = 273298, status = "confirmed" },
        { itemId = 251360, status = "confirmed" },
        { itemId = 252778, status = "confirmed" },
        { itemId = 252779, status = "confirmed" },
        { itemId = 253910, status = "confirmed" },
        { itemId = 253912, status = "confirmed" },
        { itemId = 273102, status = "confirmed" },
      },
    },
    {
      id = "defias_gunpowder",
      name = "Defias Gunpowder",
      status = "confirmed",
      items = {
        { itemId = 5397, status = "confirmed" },
      },
    },
    {
      id = "trash",
      name = "Trash",
      status = "confirmed",
      items = {
        { itemId = 8492, status = "confirmed" },
        { itemId = 10402, status = "confirmed" },
        { itemId = 10401, status = "confirmed" },
        { itemId = 10400, status = "confirmed" },
        { itemId = 1951, status = "confirmed" },
        { itemId = 1929, status = "confirmed" },
        { itemId = 1934, status = "confirmed" },
        { itemId = 1936, status = "confirmed" },
      },
    },

  },
})
