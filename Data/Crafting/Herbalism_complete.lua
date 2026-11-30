--[[
  TOXIQLOOT Kräuterkunde – fachliche Gruppen + Forever-Rezepte.
  tools/rebuild_all_professions_complete.py · Wago 1.60.1.71037
  Anzeigenamen: SpellNames_deDE / Client. IDs unverändert.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "Herbalism",
  category = "crafting",
  name = "Kräuterkunde",
  status = "confirmed",
  source = "AtlasLoot + Wago Forever DB2 1.60.1.71037",
  groups = {
    {
      id = "sonstiges",
      name = "Sonstiges",
      status = "confirmed",
      items = {
        { spellId = 1229705, status = "confirmed" },
        { spellId = 1262980, status = "confirmed" },
        { spellId = 1263070, status = "confirmed" },
      },
    },
    {
      id = "artisan",
      name = "Fachmann",
      status = "confirmed",
      items = {
        { itemId = 8838, status = "confirmed" },
        { itemId = 8839, status = "confirmed" },
        { itemId = 8845, status = "confirmed" },
        { itemId = 8846, status = "confirmed" },
        { itemId = 13463, status = "confirmed" },
        { itemId = 13464, status = "confirmed" },
        { itemId = 13465, status = "confirmed" },
        { itemId = 13466, status = "confirmed" },
        { itemId = 13467, status = "confirmed" },
        { itemId = 13468, status = "confirmed" },
        { itemId = 19726, status = "confirmed" },
        { itemId = 19727, status = "confirmed" },
      },
    },
    {
      id = "expert",
      name = "Experte",
      status = "confirmed",
      items = {
        { itemId = 3358, status = "confirmed" },
        { itemId = 3818, status = "confirmed" },
        { itemId = 3819, status = "confirmed" },
        { itemId = 3821, status = "confirmed" },
        { itemId = 4625, status = "confirmed" },
        { itemId = 8153, status = "confirmed" },
        { itemId = 8831, status = "confirmed" },
        { itemId = 8836, status = "confirmed" },
      },
    },
    {
      id = "journeyman",
      name = "Geselle",
      status = "confirmed",
      items = {
        { itemId = 2453, status = "confirmed" },
        { itemId = 3355, status = "confirmed" },
        { itemId = 3356, status = "confirmed" },
        { itemId = 3357, status = "confirmed" },
        { itemId = 3369, status = "confirmed" },
        { itemId = 3820, status = "confirmed" },
      },
    },
    {
      id = "apprentice",
      name = "Lehrling",
      status = "confirmed",
      items = {
        { itemId = 765, status = "confirmed" },
        { itemId = 785, status = "confirmed" },
        { itemId = 2447, status = "confirmed" },
        { itemId = 2449, status = "confirmed" },
        { itemId = 2450, status = "confirmed" },
        { itemId = 2452, status = "confirmed" },
      },
    },
  },
})
