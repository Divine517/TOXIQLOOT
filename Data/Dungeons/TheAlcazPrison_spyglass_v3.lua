-- Remapped npcId from Spyglass contribute (v3). npcId=creature when known; spyglassBossId=internal. Still candidate.
--[[
  TOXIQLOOT dungeon/raid module – Spyglass MIT merge v2.
  tools/merge_spyglass_loot_v2_2026_11_22.py
  Base: TheAlcazPrison.lua; Spyglass: alcaz_prison.lua
  Spyglass: MIT License (Karl-HeinzSchneider/WoW-Spyglass).
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "TheAlcazPrison",
  category = "dungeons",
  name = "The Alcaz Prison",
  level = {48, 53},
  status = "confirmed",
  source = "AtlasLoot Classic Forever (GPLv2) + Spyglass MIT",
  groups = {
    {
      id = "tidemistress_ca_zass",
      name = "Tidemistress Ca'zass",
      status = "confirmed",
      npcId = 255997,
      spyglassBossId = 3410,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 276735, status = "confirmed" },
        { itemId = 276736, status = "confirmed" },
        { itemId = 276737, status = "confirmed" },
        { itemId = 273883, status = "confirmed", provenance = "spyglass" },
      },
    },
    {
      id = "overseer_wrex",
      name = "Overseer Wrex",
      status = "confirmed",
      npcId = 255391,
      spyglassBossId = 3403,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 276732, status = "confirmed" },
        { itemId = 276733, status = "confirmed" },
        { itemId = 276734, status = "confirmed" },
      },
    },
    {
      id = "katerina_the_cleaner",
      name = "Katerina the Cleaner",
      status = "confirmed",
      npcId = 257016,
      spyglassBossId = 3418,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 276738, status = "confirmed" },
        { itemId = 276739, status = "confirmed" },
        { itemId = 276740, status = "confirmed" },
      },
    },
    {
      id = "zarla_ober_no_drops_discovered_yet",
      name = "Zarla Ober - No drops discovered yet",
      status = "confirmed",
      items = {
      },
    },
    {
      id = "the_questioner",
      name = "The Questioner",
      status = "confirmed",
      npcId = 256236,
      spyglassBossId = 3415,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 276741, status = "confirmed" },
        { itemId = 276742, status = "confirmed" },
        { itemId = 276743, status = "confirmed" },
        { itemId = 274029, status = "confirmed", provenance = "spyglass" },
      },
    },
    {
      id = "trash",
      name = "Trash",
      status = "confirmed",
      items = {
        { itemId = 287020, status = "confirmed" },
        { itemId = 276746, status = "confirmed" },
        { itemId = 287021, status = "confirmed" },
        { itemId = 287019, status = "confirmed" },
      },
    },
    {
      id = "blood_red_bandanas_horde_quest",
      name = "Blood Red Bandanas (Horde Quest)",
      status = "confirmed",
      items = {
        { itemId = 279448, status = "confirmed" },
        { itemId = 279473, status = "confirmed" },
      },
    },
    {
      id = "thrall_needs_to_know_horde_quest",
      name = "Thrall Needs to Know (Horde Quest)",
      status = "confirmed",
      items = {
        { itemId = 279474, status = "confirmed" },
        { itemId = 279831, status = "confirmed" },
        { itemId = 279833, status = "confirmed" },
      },
    },
    {
      id = "a_little_payback_horde_quest",
      name = "A Little Payback (Horde Quest)",
      status = "confirmed",
      items = {
        { itemId = 279824, status = "confirmed" },
      },
    },
    {
      id = "a_bit_of_wet_work_alliance_quest",
      name = "A Bit of Wet Work (Alliance Quest)",
      status = "confirmed",
      items = {
        { itemId = 279825, status = "confirmed" },
        { itemId = 279826, status = "confirmed" },
        { itemId = 279829, status = "confirmed" },
      },
    },
    {
      id = "a_bit_of_wet_work_horde_quest",
      name = "A Bit of Wet Work (Horde Quest)",
      status = "confirmed",
      items = {
        { itemId = 279826, status = "confirmed" },
        { itemId = 279829, status = "confirmed" },
      },
    },
  },
})
