--[[
  TOXIQLOOT Angeln – fachliche Gruppen + Forever-Rezepte.
  tools/rebuild_all_professions_complete.py · Wago 1.60.1.71037
  Anzeigenamen: SpellNames_deDE / Client. IDs unverändert.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "Fishing",
  category = "crafting",
  name = "Angeln",
  status = "confirmed",
  source = "AtlasLoot + Wago Forever DB2 1.60.1.71037",
  groups = {
    {
      id = "sonstiges",
      name = "Sonstiges",
      status = "confirmed",
      items = {
        { spellId = 1229745, status = "confirmed" },
        { spellId = 1262990, status = "confirmed" },
        { spellId = 1262998, status = "confirmed" },
      },
    },
    {
      id = "angeln",
      name = "Angeln",
      status = "confirmed",
      items = {
        { itemId = 6530, status = "confirmed" },
        { itemId = 6532, status = "confirmed" },
        { itemId = 6533, status = "confirmed" },
        { itemId = 6811, status = "confirmed" },
        { itemId = 7307, status = "confirmed" },
        { itemId = 16082, status = "confirmed" },
        { itemId = 16083, status = "confirmed" },
        { itemId = 19971, status = "confirmed" },
      },
    },
    {
      id = "fishing_pole",
      name = "Angelruten",
      status = "confirmed",
      items = {
        { itemId = 6256, status = "confirmed" },
        { itemId = 6365, status = "confirmed" },
        { itemId = 6366, status = "confirmed" },
        { itemId = 6367, status = "confirmed" },
        { itemId = 12225, status = "confirmed" },
        { itemId = 19022, status = "confirmed" },
        { itemId = 19970, status = "confirmed" },
      },
    },
    {
      id = "fishes",
      name = "Fische",
      status = "confirmed",
      items = {
        { itemId = 4603, status = "confirmed" },
        { itemId = 6289, status = "confirmed" },
        { itemId = 6291, status = "confirmed" },
        { itemId = 6303, status = "confirmed" },
        { itemId = 6308, status = "confirmed" },
        { itemId = 6317, status = "confirmed" },
        { itemId = 6361, status = "confirmed" },
        { itemId = 6362, status = "confirmed" },
        { itemId = 7974, status = "confirmed" },
        { itemId = 8365, status = "confirmed" },
        { itemId = 13754, status = "confirmed" },
        { itemId = 13756, status = "confirmed" },
        { itemId = 13758, status = "confirmed" },
        { itemId = 13759, status = "confirmed" },
        { itemId = 13760, status = "confirmed" },
        { itemId = 13888, status = "confirmed" },
        { itemId = 13889, status = "confirmed" },
        { itemId = 13890, status = "confirmed" },
        { itemId = 21071, status = "confirmed" },
        { itemId = 21153, status = "confirmed" },
      },
    },
  },
})
