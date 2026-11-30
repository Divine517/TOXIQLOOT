--[[
  TOXIQLOOT – cleaned dungeon module.
  Derived from ScarletMonasteryCathedral.lua: removed global AtlasLoot KEYS group (schl_ssel).
  Instance-specific keys remain only if listed under a real boss/group.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "ScarletMonasteryCathedral",
  category = "dungeons",
  name = "Scharlachrotes Kloster - Kathedrale",
  level = {35, 45},
  status = "confirmed",
  source = "AtlasLoot Classic Forever (GPLv2)",
  groups = {
    {
      id = "high_inquisitor_fairbanks",
      name = "High Inquisitor Fairbanks",
      status = "confirmed",
      items = {
        { itemId = 19507, status = "confirmed" },
        { itemId = 19508, status = "confirmed" },
        { itemId = 19509, status = "confirmed" },
      },
    },
    {
      id = "scarlet_commander_mograine",
      name = "Scarlet Commander Mograine",
      status = "confirmed",
      items = {
        { itemId = 7724, status = "confirmed" },
        { itemId = 10330, status = "confirmed" },
        { itemId = 7726, status = "confirmed" },
        { itemId = 7723, status = "confirmed" },
      },
    },
    {
      id = "high_inquisitor_whitemane",
      name = "High Inquisitor Whitemane",
      status = "confirmed",
      items = {
        { itemId = 7720, status = "confirmed" },
        { itemId = 7722, status = "confirmed" },
        { itemId = 7721, status = "confirmed" },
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
        { itemId = 7760, status = "confirmed" },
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
        { itemId = 7758, status = "confirmed" },
        { itemId = 7757, status = "confirmed" },
        { itemId = 10328, status = "confirmed" },
        { itemId = 10331, status = "confirmed" },
        { itemId = 10329, status = "confirmed" },
      },
    },

  },
})
