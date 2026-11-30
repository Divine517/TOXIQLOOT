--[[
  TOXIQLOOT Kräuterkunde – ItemClass-Klassifikation v3.
  tools/rebuild_professions_itemclass_v3_2026_11_22.py
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "Herbalism",
  category = "crafting",
  name = "Kräuterkunde",
  status = "confirmed",
  source = "ProfessionDB + Wago Item meta (itemclass v3)",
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
  },
})
