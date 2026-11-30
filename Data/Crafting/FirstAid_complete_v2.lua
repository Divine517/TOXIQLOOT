--[[
  TOXIQLOOT Erste Hilfe – ItemClass-Klassifikation v2.
  tools/rebuild_professions_itemclass_v2_2026_11_22.py
  Quelle: ProfessionDB + Wago Item ClassID/SubclassID/InventoryType.
  Originale *_complete.lua unverändert; diese Datei ersetzt sie in der TOC.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "FirstAid",
  category = "crafting",
  name = "Erste Hilfe",
  status = "confirmed",
  source = "ProfessionDB + Wago Item meta (itemclass v2)",
  groups = {
    {
      id = "verbaende",
      name = "Verbände",
      status = "confirmed",
      items = {
        { spellId = 3275, status = "confirmed" },
        { spellId = 3276, status = "confirmed" },
        { spellId = 3277, status = "confirmed" },
        { spellId = 3278, status = "confirmed" },
        { spellId = 7928, status = "confirmed" },
        { spellId = 7929, status = "confirmed" },
        { spellId = 10840, status = "confirmed" },
        { spellId = 10841, status = "confirmed" },
        { spellId = 18629, status = "confirmed" },
        { spellId = 18630, status = "confirmed" },
        { spellId = 30021, status = "confirmed" },
        { spellId = 470349, status = "confirmed" },
        { spellId = 1230117, status = "confirmed" },
      },
    },
    {
      id = "gegengifte",
      name = "Gegengifte",
      status = "confirmed",
      items = {
        { spellId = 7934, status = "confirmed" },
        { spellId = 7935, status = "confirmed" },
        { spellId = 23787, status = "confirmed" },
        { spellId = 1259341, status = "confirmed" },
      },
    },
    {
      id = "sonstiges",
      name = "Sonstiges",
      status = "confirmed",
      items = {
        { spellId = 1244431, status = "confirmed" },
        { spellId = 1244432, status = "confirmed" },
        { spellId = 1244433, status = "confirmed" },
        { spellId = 1244434, status = "confirmed" },
        { spellId = 1244435, status = "confirmed" },
        { spellId = 1244436, status = "confirmed" },
        { spellId = 1259342, status = "confirmed" },
        { spellId = 1259343, status = "confirmed" },
        { spellId = 1259344, status = "confirmed" },
        { spellId = 1259345, status = "confirmed" },
        { spellId = 1259347, status = "confirmed" },
        { spellId = 1259348, status = "confirmed" },
        { spellId = 1259349, status = "confirmed" },
        { spellId = 1262996, status = "confirmed" },
        { spellId = 1263001, status = "confirmed" },
      },
    },
  },
})
