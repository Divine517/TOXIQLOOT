--[[
  TOXIQLOOT Gifte – ItemClass-Klassifikation v2.
  tools/rebuild_professions_itemclass_v2_2026_11_22.py
  Quelle: ProfessionDB + Wago Item ClassID/SubclassID/InventoryType.
  Originale *_complete.lua unverändert; diese Datei ersetzt sie in der TOC.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "RoguePoisons",
  category = "crafting",
  name = "Gifte",
  status = "confirmed",
  source = "ProfessionDB + Wago Item meta (itemclass v2)",
  groups = {
    {
      id = "gifte",
      name = "Gifte",
      status = "confirmed",
      items = {
        { spellId = 2835, status = "confirmed" },
        { spellId = 2837, status = "confirmed" },
        { spellId = 3420, status = "confirmed" },
        { spellId = 5763, status = "confirmed" },
        { spellId = 6510, status = "confirmed" },
        { spellId = 8681, status = "confirmed" },
        { spellId = 8687, status = "confirmed" },
        { spellId = 8691, status = "confirmed" },
        { spellId = 8694, status = "confirmed" },
        { spellId = 11341, status = "confirmed" },
        { spellId = 11342, status = "confirmed" },
        { spellId = 11343, status = "confirmed" },
        { spellId = 11357, status = "confirmed" },
        { spellId = 11358, status = "confirmed" },
        { spellId = 11400, status = "confirmed" },
        { spellId = 13220, status = "confirmed" },
        { spellId = 13228, status = "confirmed" },
        { spellId = 13229, status = "confirmed" },
        { spellId = 13230, status = "confirmed" },
        { spellId = 25347, status = "confirmed" },
      },
    },
  },
})
