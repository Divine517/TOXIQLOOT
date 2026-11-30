--[[
  TOXIQLOOT dungeon/raid module – Spyglass MIT merge v2.
  tools/merge_spyglass_loot_v2_2026_11_22.py
  Base: TheHallOfThanes.lua; Spyglass: the_hall_of_thanes.lua
  Spyglass: MIT License (Karl-HeinzSchneider/WoW-Spyglass).
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "TheHallOfThanes",
  category = "dungeons",
  name = "Die Halle der Thanen",
  level = {13, 18},
  status = "confirmed",
  source = "AtlasLoot Classic Forever (GPLv2) + Spyglass MIT",
  groups = {
    {
      id = "faldrim_anvilmar",
      name = "Faldrim Anvilmar",
      status = "confirmed",
      npcId = 3493,
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 270227, status = "confirmed" },
        { itemId = 271096, status = "confirmed" },
        { itemId = 271097, status = "confirmed" },
      },
    },
    {
      id = "magmatus",
      name = "Magmatus",
      status = "confirmed",
      npcId = 3495,
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 270230, status = "confirmed" },
        { itemId = 270231, status = "confirmed" },
        { itemId = 271095, status = "confirmed" },
      },
    },
    {
      id = "plunder",
      name = "Plunder",
      status = "confirmed",
      npcId = 3494,
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 270228, status = "confirmed" },
        { itemId = 270229, status = "confirmed" },
        { itemId = 271098, status = "confirmed" },
      },
    },
    {
      id = "durgen_dirgehammer",
      name = "Durgen Dirgehammer",
      status = "confirmed",
      npcId = 3496,
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 270256, status = "confirmed" },
        { itemId = 270260, status = "confirmed" },
        { itemId = 270261, status = "confirmed" },
        { itemId = 274286, status = "confirmed", provenance = "spyglass" },
      },
    },
  },
})
