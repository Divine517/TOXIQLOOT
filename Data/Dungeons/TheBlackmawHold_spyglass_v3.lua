-- Remapped npcId from Spyglass contribute (v3). npcId=creature when known; spyglassBossId=internal. Still candidate.
--[[
  TOXIQLOOT dungeon/raid module – Spyglass MIT merge v2.
  tools/merge_spyglass_loot_v2_2026_11_22.py
  Base: TheBlackmawHold.lua; Spyglass: blackmaw_hold.lua
  Spyglass: MIT License (Karl-HeinzSchneider/WoW-Spyglass).
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "TheBlackmawHold",
  category = "dungeons",
  name = "The Blackmaw Hold",
  level = {55, 60},
  status = "confirmed",
  source = "AtlasLoot Classic Forever (GPLv2) + Spyglass MIT",
  groups = {
    {
      id = "withermaw",
      name = "Withermaw",
      status = "confirmed",
      npcId = 247195,
      spyglassBossId = 3315,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 280062, status = "confirmed" },
        { itemId = 280063, status = "confirmed" },
        { itemId = 280064, status = "confirmed" },
      },
    },
    {
      id = "bonesnout_the_unbroken",
      name = "Bonesnout the Unbroken",
      status = "confirmed",
      npcId = 247198,
      spyglassBossId = 3322,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 280059, status = "confirmed" },
        { itemId = 280060, status = "confirmed" },
        { itemId = 280061, status = "confirmed" },
      },
    },
    {
      id = "moontouched_wanderer",
      name = "Moontouched Wanderer",
      status = "confirmed",
      items = {
        { itemId = 280079, status = "confirmed" },
        { itemId = 280080, status = "confirmed" },
      },
    },
    {
      id = "impaan_the_imprisoner",
      name = "Impaan the Imprisoner",
      status = "confirmed",
      npcId = 247206,
      spyglassBossId = 3316,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 280056, status = "confirmed" },
        { itemId = 280057, status = "confirmed" },
        { itemId = 280058, status = "confirmed" },
      },
    },
    {
      id = "unbound_spirit",
      name = "Unbound Spirit",
      status = "confirmed",
      npcId = 247231,
      spyglassBossId = 3336,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 280071, status = "confirmed" },
        { itemId = 280072, status = "confirmed" },
        { itemId = 280073, status = "confirmed" },
      },
    },
    {
      id = "blackmaw_behemoth",
      name = "Blackmaw Behemoth",
      status = "confirmed",
      npcId = 247207,
      spyglassBossId = 3323,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 280065, status = "confirmed" },
        { itemId = 280066, status = "confirmed" },
        { itemId = 280067, status = "confirmed" },
      },
    },
    {
      id = "varrox_bleakhoof",
      name = "Varrox Bleakhoof",
      status = "confirmed",
      npcId = 247234,
      spyglassBossId = 3334,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 280074, status = "confirmed" },
        { itemId = 280075, status = "confirmed" },
        { itemId = 280076, status = "confirmed" },
      },
    },
    {
      id = "elder_shaman_bloodmane",
      name = "Elder Shaman Bloodmane",
      status = "confirmed",
      npcId = 247209,
      spyglassBossId = 3327,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 280068, status = "confirmed" },
        { itemId = 280070, status = "confirmed" },
        { itemId = 280069, status = "confirmed", provenance = "spyglass" },
      },
    },
    {
      id = "trash",
      name = "Trash",
      status = "confirmed",
      items = {
        { itemId = 287032, status = "confirmed" },
        { itemId = 251453, status = "confirmed" },
        { itemId = 287034, status = "confirmed" },
        { itemId = 287028, status = "confirmed" },
      },
    },
    {
      id = "gortek_the_apprentice",
      name = "Gortek the Apprentice",
      status = "confirmed",
      items = {
        { itemId = 280077, status = "confirmed" },
        { itemId = 280078, status = "confirmed" },
      },
    },
    {
      id = "tunnelweb_matriarch",
      name = "Tunnelweb Matriarch",
      status = "confirmed",
      items = {
        { itemId = 280085, status = "confirmed" },
        { itemId = 280086, status = "confirmed" },
      },
    },
  },
})
