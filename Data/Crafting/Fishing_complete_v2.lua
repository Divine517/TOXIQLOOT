--[[
  TOXIQLOOT Angeln – ItemClass-Klassifikation v2.
  tools/rebuild_professions_itemclass_v2_2026_11_22.py
  Quelle: ProfessionDB + Wago Item ClassID/SubclassID/InventoryType.
  Originale *_complete.lua unverändert; diese Datei ersetzt sie in der TOC.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "Fishing",
  category = "crafting",
  name = "Angeln",
  status = "confirmed",
  source = "ProfessionDB + Wago Item meta (itemclass v2)",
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
