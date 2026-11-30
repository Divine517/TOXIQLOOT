--[[
  TOXIQLOOT Erste Hilfe – fachliche Gruppen + Forever-Rezepte.
  tools/rebuild_all_professions_complete.py · Wago 1.60.1.71037
  Anzeigenamen: SpellNames_deDE / Client. IDs unverändert.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "FirstAid",
  category = "crafting",
  name = "Erste Hilfe",
  status = "confirmed",
  source = "AtlasLoot + Wago Forever DB2 1.60.1.71037",
  groups = {
    {
      id = "verbaende_und_gifte",
      name = "Verbände und Gegengifte",
      status = "confirmed",
      items = {
        { spellId = 3275, status = "confirmed" },
        { spellId = 3276, status = "confirmed" },
        { spellId = 3277, status = "confirmed" },
        { spellId = 3278, status = "confirmed" },
        { spellId = 7928, status = "confirmed" },
        { spellId = 7929, status = "confirmed" },
        { spellId = 7934, status = "confirmed" },
        { spellId = 7935, status = "confirmed" },
        { spellId = 10840, status = "confirmed" },
        { spellId = 10841, status = "confirmed" },
        { spellId = 18629, status = "confirmed" },
        { spellId = 18630, status = "confirmed" },
        { spellId = 23787, status = "confirmed" },
        { spellId = 30021, status = "confirmed" },
        { spellId = 470349, status = "confirmed" },
        { spellId = 1230117, status = "confirmed" },
        { spellId = 1259341, status = "confirmed" },
      },
    },
    {
      id = "heiltraenke",
      name = "Heiltränke",
      status = "confirmed",
      items = {
        { spellId = 1244431, status = "confirmed" },
        { spellId = 1244432, status = "confirmed" },
        { spellId = 1244433, status = "confirmed" },
        { spellId = 1244434, status = "confirmed" },
        { spellId = 1244435, status = "confirmed" },
        { spellId = 1244436, status = "confirmed" },
      },
    },
    {
      id = "sonstiges",
      name = "Sonstiges",
      status = "confirmed",
      items = {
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
