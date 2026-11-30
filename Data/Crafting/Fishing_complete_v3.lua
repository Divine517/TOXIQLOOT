--[[
  TOXIQLOOT Angeln – ItemClass-Klassifikation v3.
  tools/rebuild_professions_itemclass_v3_2026_11_22.py
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "Fishing",
  category = "crafting",
  name = "Angeln",
  status = "confirmed",
  source = "ProfessionDB + Wago Item meta (itemclass v3)",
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
  },
})
