--[[
  TOXIQLOOT Kürschnerei – ItemClass-Klassifikation v2.
  tools/rebuild_professions_itemclass_v2_2026_11_22.py
  Quelle: ProfessionDB + Wago Item ClassID/SubclassID/InventoryType.
  Originale *_complete.lua unverändert; diese Datei ersetzt sie in der TOC.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "Skinning",
  category = "crafting",
  name = "Kürschnerei",
  status = "confirmed",
  source = "ProfessionDB + Wago Item meta (itemclass v2)",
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
