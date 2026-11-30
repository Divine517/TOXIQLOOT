-- Remapped npcId from Spyglass contribute (v3). npcId=creature when known; spyglassBossId=internal. Still candidate.
--[[
  TOXIQLOOT dungeon/raid module – Spyglass MIT merge v2.
  tools/merge_spyglass_loot_v2_2026_11_22.py
  Base: TheCityOfDalaran.lua; Spyglass: city_of_dalaran.lua
  Spyglass: MIT License (Karl-HeinzSchneider/WoW-Spyglass).
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "TheCityOfDalaran",
  category = "dungeons",
  name = "The City of Dalaran",
  level = {28, 33},
  status = "confirmed",
  source = "AtlasLoot Classic Forever (GPLv2) + Spyglass MIT",
  groups = {
    {
      id = "atrexis_the_grave_knight",
      name = "Atrexis the Grave Knight",
      status = "confirmed",
      npcId = 247126,
      spyglassBossId = 3311,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 273032, status = "confirmed" },
        { itemId = 273033, status = "confirmed" },
        { itemId = 273036, status = "confirmed" },
      },
    },
    {
      id = "arcane_anomaly",
      name = "Arcane Anomaly",
      status = "confirmed",
      npcId = 245999,
      spyglassBossId = 3298,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 273031, status = "confirmed" },
        { itemId = 273034, status = "confirmed" },
        { itemId = 273035, status = "confirmed" },
      },
    },
    {
      id = "arcanic_enigma",
      name = "Arcanic Enigma",
      status = "confirmed",
      items = {
        { itemId = 273043, status = "confirmed" },
        { itemId = 273044, status = "confirmed" },
        { itemId = 273045, status = "confirmed" },
      },
    },
    {
      id = "unstable_sentinel",
      name = "Unstable Sentinel",
      status = "confirmed",
      npcId = 246017,
      spyglassBossId = 3302,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 273046, status = "confirmed" },
        { itemId = 273047, status = "confirmed" },
        { itemId = 273048, status = "confirmed" },
        { itemId = 273099, status = "confirmed", provenance = "spyglass" },
      },
    },
    {
      id = "mana_devourer",
      name = "Mana Devourer",
      status = "confirmed",
      npcId = 246008,
      spyglassBossId = 3300,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 273040, status = "confirmed" },
        { itemId = 273041, status = "confirmed" },
        { itemId = 273042, status = "confirmed" },
      },
    },
    {
      id = "fel_ancient",
      name = "Fel Ancient",
      status = "confirmed",
      npcId = 246003,
      spyglassBossId = 3299,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 273037, status = "confirmed" },
        { itemId = 273038, status = "confirmed" },
        { itemId = 273039, status = "confirmed" },
      },
    },
    {
      id = "lyn_the_ignored",
      name = "Lyn the Ignored",
      status = "confirmed",
      npcId = 247032,
      spyglassBossId = 3310,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 273053, status = "confirmed" },
        { itemId = 273054, status = "confirmed" },
        { itemId = 273055, status = "confirmed" },
      },
    },
    {
      id = "shade_of_the_archmage",
      name = "Shade of the Archmage",
      status = "confirmed",
      npcId = 246020,
      spyglassBossId = 3303,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 273049, status = "confirmed" },
        { itemId = 273051, status = "confirmed" },
        { itemId = 273052, status = "confirmed" },
        { itemId = 273103, status = "confirmed", provenance = "spyglass" },
      },
    },
    {
      id = "trash",
      name = "Trash",
      status = "confirmed",
      items = {
        { itemId = 286987, status = "confirmed" },
        { itemId = 286989, status = "confirmed" },
        { itemId = 286988, status = "confirmed" },
      },
    },
  },
})
