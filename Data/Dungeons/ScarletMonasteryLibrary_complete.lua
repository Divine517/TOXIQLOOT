--[[
  TOXIQLOOT – cleaned dungeon module.
  Derived from ScarletMonasteryLibrary.lua: removed global AtlasLoot KEYS group (schl_ssel).
  Instance-specific keys remain only if listed under a real boss/group.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "ScarletMonasteryLibrary",
  category = "dungeons",
  name = "Scharlachrotes Kloster - Bibliothek",
  level = {29, 39},
  status = "confirmed",
  source = "AtlasLoot Classic Forever (GPLv2)",
  groups = {
    {
      id = "houndmaster_loksey",
      name = "Houndmaster Loksey",
      status = "confirmed",
      items = {
        { itemId = 7710, status = "confirmed" },
        { itemId = 7756, status = "confirmed" },
        { itemId = 3456, status = "confirmed" },
      },
    },
    {
      id = "arcanist_doan",
      name = "Arcanist Doan",
      status = "confirmed",
      items = {
        { itemId = 7714, status = "confirmed" },
        { itemId = 7713, status = "confirmed" },
        { itemId = 7712, status = "confirmed" },
        { itemId = 7711, status = "confirmed" },
        { itemId = 274294, status = "confirmed" },
        { itemId = 274293, status = "confirmed" },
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
      },
    },
    {
      id = "doan_s_strongbox",
      name = "Doan's Strongbox",
      status = "confirmed",
      items = {
        { itemId = 7146, status = "confirmed" },
      },
    },

  },
})
