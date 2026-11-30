--[[
  TOXIQLOOT Kürschnerei – fachliche Gruppen + Forever-Rezepte.
  tools/rebuild_all_professions_complete.py · Wago 1.60.1.71037
  Anzeigenamen: SpellNames_deDE / Client. IDs unverändert.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "Skinning",
  category = "crafting",
  name = "Kürschnerei",
  status = "confirmed",
  source = "AtlasLoot + Wago Forever DB2 1.60.1.71037",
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
