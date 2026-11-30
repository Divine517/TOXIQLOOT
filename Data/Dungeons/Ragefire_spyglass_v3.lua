-- Remapped npcId from Spyglass contribute (v3). npcId=creature when known; spyglassBossId=internal. Still candidate.
--[[
  TOXIQLOOT dungeon/raid module – Spyglass MIT merge v2.
  tools/merge_spyglass_loot_v2_2026_11_22.py
  Base: Ragefire.lua; Spyglass: ragefire_chasm.lua
  Spyglass: MIT License (Karl-HeinzSchneider/WoW-Spyglass).
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "Ragefire",
  category = "dungeons",
  name = "Ragefireabgrund",
  level = {13, 18},
  status = "confirmed",
  source = "AtlasLoot Classic Forever (GPLv2) + Spyglass MIT",
  groups = {
    {
      id = "taragaman_the_hungerer",
      name = "Taragaman the Hungerer",
      status = "confirmed",
      npcId = 11520,
      spyglassBossId = 2733,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 14149, status = "confirmed" },
        { itemId = 14148, status = "confirmed" },
        { itemId = 14145, status = "confirmed" },
        { itemId = 251361, status = "confirmed" },
        { itemId = 251362, status = "confirmed" },
        { itemId = 251363, status = "confirmed" },
        { itemId = 252782, status = "confirmed" },
      },
    },
    {
      id = "jergosh_the_invoker",
      name = "Jergosh the Invoker",
      status = "confirmed",
      npcId = 11518,
      spyglassBossId = 2734,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 14150, status = "confirmed" },
        { itemId = 14147, status = "confirmed" },
        { itemId = 14151, status = "confirmed" },
        { itemId = 251360, status = "confirmed" },
        { itemId = 253906, status = "confirmed" },
      },
    },
    {
      id = "oggleflint",
      name = "Oggleflint",
      status = "confirmed",
      npcId = 11517,
      spyglassBossId = 2732,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 272996, status = "confirmed" },
        { itemId = 272998, status = "confirmed" },
        { itemId = 272999, status = "confirmed" },
        { itemId = 252781, status = "confirmed" },
        { itemId = 252782, status = "confirmed" },
      },
    },
    {
      id = "bazzalan",
      name = "Bazzalan",
      status = "confirmed",
      npcId = 11519,
      spyglassBossId = 2735,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 273003, status = "confirmed" },
        { itemId = 273005, status = "confirmed" },
        { itemId = 273007, status = "confirmed" },
        { itemId = 252780, status = "confirmed" },
        { itemId = 252782, status = "confirmed" },
        { itemId = 253908, status = "confirmed" },
        { itemId = 253910, status = "confirmed" },
      },
    },
  },
})
