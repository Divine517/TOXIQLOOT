--[[
  TOXIQLOOT – cleaned dungeon module.
  Derived from DireMaulEast.lua: removed global AtlasLoot KEYS group (schl_ssel).
  Instance-specific keys remain only if listed under a real boss/group.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "DireMaulEast",
  category = "dungeons",
  name = "Düsterbruch (Ost)",
  level = {55, 60},
  status = "confirmed",
  source = "AtlasLoot Classic Forever (GPLv2)",
  groups = {
    {
      id = "pusillin",
      name = "Pusillin",
      status = "confirmed",
      items = {
        { itemId = 18267, status = "confirmed" },
        { itemId = 18249, status = "confirmed" },
      },
    },
    {
      id = "zevrim_thornhoof",
      name = "Zevrim Thornhoof",
      status = "confirmed",
      items = {
        { itemId = 18319, status = "confirmed" },
        { itemId = 18313, status = "confirmed" },
        { itemId = 18323, status = "confirmed" },
        { itemId = 18308, status = "confirmed" },
        { itemId = 18306, status = "confirmed" },
      },
    },
    {
      id = "hydrospawn",
      name = "Hydrospawn",
      status = "confirmed",
      items = {
        { itemId = 18317, status = "confirmed" },
        { itemId = 18322, status = "confirmed" },
        { itemId = 18324, status = "confirmed" },
        { itemId = 19268, status = "confirmed" },
        { itemId = 18305, status = "confirmed" },
        { itemId = 18307, status = "confirmed" },
      },
    },
    {
      id = "lethtendris",
      name = "Lethtendris",
      status = "confirmed",
      items = {
        { itemId = 18325, status = "confirmed" },
        { itemId = 18311, status = "confirmed" },
        { itemId = 18301, status = "confirmed" },
        { itemId = 18302, status = "confirmed" },
      },
    },
    {
      id = "alzzin_the_wildshaper",
      name = "Alzzin the Wildshaper",
      status = "confirmed",
      items = {
        { itemId = 18328, status = "confirmed" },
        { itemId = 18312, status = "confirmed" },
        { itemId = 18309, status = "confirmed" },
        { itemId = 18326, status = "confirmed" },
        { itemId = 18327, status = "confirmed" },
        { itemId = 18318, status = "confirmed" },
        { itemId = 18321, status = "confirmed" },
        { itemId = 18310, status = "confirmed" },
        { itemId = 18314, status = "confirmed" },
        { itemId = 18315, status = "confirmed" },
      },
    },
    {
      id = "trash",
      name = "Trash",
      status = "confirmed",
      items = {
        { itemId = 18289, status = "confirmed" },
        { itemId = 18296, status = "confirmed" },
        { itemId = 18298, status = "confirmed" },
        { itemId = 18295, status = "confirmed" },
        { itemId = 18333, status = "confirmed" },
        { itemId = 18334, status = "confirmed" },
        { itemId = 18332, status = "confirmed" },
        { itemId = 18255, status = "confirmed" },
        { itemId = 18297, status = "confirmed" },
      },
    },
    {
      id = "isalien_tier_s_sets",
      name = "Isalien – Tier-%s-Sets",
      status = "confirmed",
      items = {
        { itemId = 22304, status = "confirmed" },
        { itemId = 22472, status = "confirmed" },
        { itemId = 22401, status = "confirmed" },
        { itemId = 22345, status = "confirmed" },
        { itemId = 22315, status = "confirmed" },
        { itemId = 22314, status = "confirmed" },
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
