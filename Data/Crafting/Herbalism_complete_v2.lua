--[[
  TOXIQLOOT Kräuterkunde – ItemClass-Klassifikation v2.
  tools/rebuild_professions_itemclass_v2_2026_11_22.py
  Quelle: ProfessionDB + Wago Item ClassID/SubclassID/InventoryType.
  Originale *_complete.lua unverändert; diese Datei ersetzt sie in der TOC.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "Herbalism",
  category = "crafting",
  name = "Kräuterkunde",
  status = "confirmed",
  source = "ProfessionDB + Wago Item meta (itemclass v2)",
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
