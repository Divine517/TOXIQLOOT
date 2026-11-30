--[[
  TOXIQLOOT Gifte – fachliche Gruppen + Forever-Rezepte.
  tools/rebuild_all_professions_complete.py · Wago 1.60.1.71037
  Anzeigenamen: SpellNames_deDE / Client. IDs unverändert.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "RoguePoisons",
  category = "crafting",
  name = "Gifte",
  status = "confirmed",
  source = "AtlasLoot + Wago Forever DB2 1.60.1.71037",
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
