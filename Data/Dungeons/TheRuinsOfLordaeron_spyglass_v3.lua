-- Remapped npcId from Spyglass contribute (v3). npcId=creature when known; spyglassBossId=internal. Still candidate.
--[[
  TOXIQLOOT dungeon/raid module – Spyglass MIT merge v2.
  tools/merge_spyglass_loot_v2_2026_11_22.py
  Base: TheRuinsOfLordaeron.lua; Spyglass: ruins_of_lordaeron.lua
  Spyglass: MIT License (Karl-HeinzSchneider/WoW-Spyglass).
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "TheRuinsOfLordaeron",
  category = "dungeons",
  name = "Ruinen von Lordaeron",
  level = {13, 18},
  status = "confirmed",
  source = "AtlasLoot Classic Forever (GPLv2) + Spyglass MIT",
  groups = {
    {
      id = "the_baron",
      name = "The Baron",
      status = "confirmed",
      npcId = 250660,
      spyglassBossId = 3355,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 271204, status = "confirmed" },
        { itemId = 271205, status = "confirmed" },
        { itemId = 271206, status = "confirmed" },
        { itemId = 280438, status = "confirmed", provenance = "spyglass" },
      },
    },
    {
      id = "witherfang",
      name = "Witherfang",
      status = "confirmed",
      npcId = 250483,
      spyglassBossId = 3353,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 271201, status = "confirmed" },
        { itemId = 271202, status = "confirmed" },
        { itemId = 271203, status = "confirmed" },
      },
    },
    {
      id = "the_abandoned",
      name = "The Abandoned",
      status = "confirmed",
      npcId = 250631,
      spyglassBossId = 3357,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 271207, status = "confirmed" },
        { itemId = 271208, status = "confirmed" },
        { itemId = 271216, status = "confirmed" },
      },
    },
    {
      id = "bjork",
      name = "Bjork",
      status = "confirmed",
      npcId = 256097,
      spyglassBossId = 3412,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 271209, status = "confirmed" },
        { itemId = 271210, status = "confirmed" },
        { itemId = 271217, status = "confirmed" },
      },
    },
    {
      id = "rath_mael",
      name = "Rath'mael",
      status = "confirmed",
      npcId = 250657,
      spyglassBossId = 3354,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 271213, status = "confirmed" },
        { itemId = 271214, status = "confirmed" },
        { itemId = 271215, status = "confirmed" },
        { itemId = 273085, status = "confirmed", provenance = "spyglass" },
      },
    },
    {
      id = "lordaeron_captain",
      name = "Lordaeron Captain",
      status = "confirmed",
      npcId = 255699,
      spyglassBossId = 3408,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 6642, status = "confirmed" },
        { itemId = 6641, status = "confirmed" },
      },
    },
    {
      id = "viktor_the_vile",
      name = "Viktor the Vile",
      status = "confirmed",
      npcId = 256035,
      spyglassBossId = 3411,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 271211, status = "confirmed" },
        { itemId = 271212, status = "confirmed" },
        { itemId = 271218, status = "confirmed" },
      },
    },
  },
})
