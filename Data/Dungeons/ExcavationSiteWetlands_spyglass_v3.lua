-- Remapped npcId from Spyglass contribute (v3). npcId=creature when known; spyglassBossId=internal. Still candidate.
--[[
  TOXIQLOOT dungeon/raid module – Spyglass MIT merge v2.
  tools/merge_spyglass_loot_v2_2026_11_22.py
  Base: ExcavationSiteWetlands.lua; Spyglass: excavation_site_wetlands.lua
  Spyglass: MIT License (Karl-HeinzSchneider/WoW-Spyglass).
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "ExcavationSiteWetlands",
  category = "dungeons",
  name = "Excavation Site Wetlands",
  level = {24, 29},
  status = "confirmed",
  source = "AtlasLoot Classic Forever (GPLv2) + Spyglass MIT",
  groups = {
    {
      id = "saltspine",
      name = "Saltspine",
      status = "confirmed",
      npcId = 260322,
      spyglassBossId = 3480,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 273022, status = "confirmed" },
        { itemId = 273023, status = "confirmed" },
        { itemId = 273024, status = "confirmed" },
      },
    },
    {
      id = "shadetooth",
      name = "Shadetooth",
      status = "confirmed",
      npcId = 260325,
      spyglassBossId = 3481,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 273025, status = "confirmed" },
        { itemId = 273026, status = "confirmed" },
        { itemId = 273027, status = "confirmed" },
        { itemId = 273106, status = "confirmed" },
      },
    },
    {
      id = "relic_guardian",
      name = "Relic Guardian",
      status = "confirmed",
      npcId = 260326,
      spyglassBossId = 3482,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 273028, status = "confirmed" },
        { itemId = 273030, status = "confirmed" },
        { itemId = 273029, status = "confirmed" },
        { itemId = 273097, status = "confirmed" },
        { itemId = 270865, status = "confirmed" },
        { itemId = 270866, status = "confirmed", provenance = "spyglass" },
      },
    },
  },
})
