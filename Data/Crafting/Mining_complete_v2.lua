--[[
  TOXIQLOOT Bergbau – ItemClass-Klassifikation v2.
  tools/rebuild_professions_itemclass_v2_2026_11_22.py
  Quelle: ProfessionDB + Wago Item ClassID/SubclassID/InventoryType.
  Originale *_complete.lua unverändert; diese Datei ersetzt sie in der TOC.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "Mining",
  category = "crafting",
  name = "Bergbau",
  status = "confirmed",
  source = "ProfessionDB + Wago Item meta (itemclass v2)",
  groups = {
    {
      id = "schmelzen",
      name = "Schmelzen",
      status = "confirmed",
      items = {
        { spellId = 2657, status = "confirmed" },
        { spellId = 2658, status = "confirmed" },
        { spellId = 2659, status = "confirmed" },
        { spellId = 3304, status = "confirmed" },
        { spellId = 3307, status = "confirmed" },
        { spellId = 3308, status = "confirmed" },
        { spellId = 3569, status = "confirmed" },
        { spellId = 10097, status = "confirmed" },
        { spellId = 10098, status = "confirmed" },
        { spellId = 14891, status = "confirmed" },
        { spellId = 16153, status = "confirmed" },
        { spellId = 22967, status = "confirmed" },
        { spellId = 1213638, status = "confirmed" },
        { spellId = 1249637, status = "confirmed" },
        { spellId = 1306126, status = "confirmed" },
      },
    },
    {
      id = "sonstiges",
      name = "Sonstiges",
      status = "confirmed",
      items = {
        { spellId = 1230161, status = "confirmed" },
        { spellId = 1262975, status = "confirmed" },
        { spellId = 1263071, status = "confirmed" },
      },
    },
  },
})
