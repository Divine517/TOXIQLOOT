--[[
  TOXIQLOOT – cleaned dungeon module.
  Derived from ScarletMonasteryArmory.lua: removed global AtlasLoot KEYS group (schl_ssel).
  Instance-specific keys remain only if listed under a real boss/group.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "ScarletMonasteryArmory",
  category = "dungeons",
  name = "Scharlachrotes Kloster - Waffenkammer",
  level = {32, 42},
  status = "confirmed",
  source = "AtlasLoot Classic Forever (GPLv2)",
  groups = {
    {
      id = "herod",
      name = "Herod",
      status = "confirmed",
      items = {
        { itemId = 7719, status = "confirmed" },
        { itemId = 7718, status = "confirmed" },
        { itemId = 10330, status = "confirmed" },
        { itemId = 7717, status = "confirmed" },
      },
    },
    {
      id = "trash",
      name = "Trash",
      status = "confirmed",
      items = {
        { itemId = 5819, status = "confirmed" },
        { itemId = 7755, status = "confirmed" },
        { itemId = 7727, status = "confirmed" },
        { itemId = 7728, status = "confirmed" },
        { itemId = 7759, status = "confirmed" },
        { itemId = 7754, status = "confirmed" },
        { itemId = 10332, status = "confirmed" },
        { itemId = 1992, status = "confirmed" },
        { itemId = 2262, status = "confirmed" },
        { itemId = 7787, status = "confirmed" },
        { itemId = 7729, status = "confirmed" },
        { itemId = 7761, status = "confirmed" },
        { itemId = 7752, status = "confirmed" },
        { itemId = 8226, status = "confirmed" },
        { itemId = 7786, status = "confirmed" },
        { itemId = 5756, status = "confirmed" },
        { itemId = 7736, status = "confirmed" },
        { itemId = 8225, status = "confirmed" },
        { itemId = 7753, status = "confirmed" },
        { itemId = 7730, status = "confirmed" },
        { itemId = 7757, status = "confirmed" },
        { itemId = 10333, status = "confirmed" },
        { itemId = 10329, status = "confirmed" },
        { itemId = 23192, status = "confirmed" },
      },
    },

  },
})
