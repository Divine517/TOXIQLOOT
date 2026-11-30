--[[
  TOXIQLOOT – cleaned dungeon module.
  Derived from DireMaulWest.lua: removed global AtlasLoot KEYS group (schl_ssel).
  Instance-specific keys remain only if listed under a real boss/group.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "DireMaulWest",
  category = "dungeons",
  name = "Düsterbruch (West)",
  level = {58, 60},
  status = "confirmed",
  source = "AtlasLoot Classic Forever (GPLv2)",
  groups = {
    {
      id = "tendris_warpwood",
      name = "Tendris Warpwood",
      status = "confirmed",
      items = {
        { itemId = 18393, status = "confirmed" },
        { itemId = 18390, status = "confirmed" },
        { itemId = 18352, status = "confirmed" },
        { itemId = 18353, status = "confirmed" },
      },
    },
    {
      id = "illyanna_ravenoak",
      name = "Illyanna Ravenoak",
      status = "confirmed",
      items = {
        { itemId = 18383, status = "confirmed" },
        { itemId = 18386, status = "confirmed" },
        { itemId = 18349, status = "confirmed" },
        { itemId = 18347, status = "confirmed" },
      },
    },
    {
      id = "magister_kalendris",
      name = "Magister Kalendris",
      status = "confirmed",
      items = {
        { itemId = 18374, status = "confirmed" },
        { itemId = 18397, status = "confirmed" },
        { itemId = 18371, status = "confirmed" },
        { itemId = 18350, status = "confirmed" },
        { itemId = 18351, status = "confirmed" },
        { itemId = 22309, status = "confirmed" },
        { itemId = 22249, status = "confirmed" },
      },
    },
    {
      id = "tsu_zee",
      name = "Tsu'zee",
      status = "confirmed",
      items = {
        { itemId = 18387, status = "confirmed" },
        { itemId = 18346, status = "confirmed" },
        { itemId = 18345, status = "confirmed" },
      },
    },
    {
      id = "immol_thar",
      name = "Immol'thar",
      status = "confirmed",
      items = {
        { itemId = 18381, status = "confirmed" },
        { itemId = 18384, status = "confirmed" },
        { itemId = 18389, status = "confirmed" },
        { itemId = 18385, status = "confirmed" },
        { itemId = 18394, status = "confirmed" },
        { itemId = 18377, status = "confirmed" },
        { itemId = 18391, status = "confirmed" },
        { itemId = 18379, status = "confirmed" },
        { itemId = 18370, status = "confirmed" },
        { itemId = 18372, status = "confirmed" },
      },
    },
    {
      id = "prince_tortheldrin",
      name = "Prince Tortheldrin",
      status = "confirmed",
      items = {
        { itemId = 18382, status = "confirmed" },
        { itemId = 18373, status = "confirmed" },
        { itemId = 18375, status = "confirmed" },
        { itemId = 18378, status = "confirmed" },
        { itemId = 18380, status = "confirmed" },
        { itemId = 18395, status = "confirmed" },
        { itemId = 18388, status = "confirmed" },
        { itemId = 18396, status = "confirmed" },
        { itemId = 18376, status = "confirmed" },
        { itemId = 18392, status = "confirmed" },
      },
    },
    {
      id = "trash",
      name = "Trash",
      status = "confirmed",
      items = {
        { itemId = 18340, status = "confirmed" },
        { itemId = 18344, status = "confirmed" },
        { itemId = 18338, status = "confirmed" },
        { itemId = 18333, status = "confirmed" },
        { itemId = 18334, status = "confirmed" },
        { itemId = 18332, status = "confirmed" },
      },
    },
    {
      id = "revanchion",
      name = "Revanchion",
      status = "confirmed",
      items = {
        { itemId = 23127, status = "confirmed" },
        { itemId = 23129, status = "confirmed" },
        { itemId = 23128, status = "confirmed" },
      },
    },
    {
      id = "shen_dralar_provisioner",
      name = "Shen'dralar Provisioner",
      status = "confirmed",
      items = {
        { itemId = 18487, status = "confirmed" },
        { itemId = 18486, status = "confirmed" },
      },
    },
    {
      id = "lord_hel_nurath",
      name = "Lord Hel'nurath",
      status = "confirmed",
      items = {
        { itemId = 18757, status = "confirmed" },
        { itemId = 18754, status = "confirmed" },
        { itemId = 18755, status = "confirmed" },
        { itemId = 18756, status = "confirmed" },
      },
    },
    {
      id = "b_cher",
      name = "Bücher",
      status = "confirmed",
      items = {
        { itemId = 18401, status = "confirmed" },
        { itemId = 18362, status = "confirmed" },
        { itemId = 18358, status = "confirmed" },
        { itemId = 18360, status = "confirmed" },
        { itemId = 18356, status = "confirmed" },
        { itemId = 18364, status = "confirmed" },
        { itemId = 18361, status = "confirmed" },
        { itemId = 18363, status = "confirmed" },
        { itemId = 18359, status = "confirmed" },
        { itemId = 18357, status = "confirmed" },
        { itemId = 18348, status = "confirmed" },
        { itemId = 18333, status = "confirmed" },
        { itemId = 18334, status = "confirmed" },
        { itemId = 18332, status = "confirmed" },
        { itemId = 11733, status = "confirmed" },
        { itemId = 11736, status = "confirmed" },
        { itemId = 11732, status = "confirmed" },
        { itemId = 11734, status = "confirmed" },
        { itemId = 11737, status = "confirmed" },
      },
    },

  },
})
