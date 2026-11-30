--[[
  TOXIQLOOT Kürschnerei – ItemClass-Klassifikation v3.
  tools/rebuild_professions_itemclass_v3_2026_11_22.py
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "Skinning",
  category = "crafting",
  name = "Kürschnerei",
  status = "confirmed",
  source = "ProfessionDB + Wago Item meta (itemclass v3)",
  groups = {
    {
      id = "sonstiges",
      name = "Sonstiges",
      status = "confirmed",
      items = {
        { spellId = 1229517, status = "confirmed" },
        { spellId = 1262982, status = "confirmed" },
        { spellId = 1262985, status = "confirmed" },
      },
    },
  },
})
