-- Remapped npcId from Spyglass contribute (v3). npcId=creature when known; spyglassBossId=internal. Still candidate.
--[[
  TOXIQLOOT dungeon/raid module – Spyglass MIT merge v2.
  tools/merge_spyglass_loot_v2_2026_11_22.py
  Base: TheKrolDokStronghold.lua; Spyglass: krol_dok_stronghold.lua
  Spyglass: MIT License (Karl-HeinzSchneider/WoW-Spyglass).
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "TheKrolDokStronghold",
  category = "dungeons",
  name = "The Krol'Dok Stronghold",
  level = {40, 45},
  status = "confirmed",
  source = "AtlasLoot Classic Forever (GPLv2) + Spyglass MIT",
  groups = {
    {
      id = "slavecrusher_grox",
      name = "Slavecrusher Grox",
      status = "confirmed",
      npcId = 258966,
      spyglassBossId = 3450,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 274995, status = "confirmed" },
        { itemId = 274996, status = "confirmed" },
        { itemId = 274997, status = "confirmed" },
        { itemId = 273101, status = "confirmed", provenance = "spyglass" },
      },
    },
    {
      id = "twilight_commander_zarmok",
      name = "Twilight Commander Zarmok",
      status = "confirmed",
      npcId = 258972,
      spyglassBossId = 3452,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 274998, status = "confirmed" },
        { itemId = 274999, status = "confirmed" },
        { itemId = 275000, status = "confirmed" },
      },
    },
    {
      id = "war_handler_ashka",
      name = "War Handler Ashka",
      status = "confirmed",
      npcId = 259281,
      spyglassBossId = 3453,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 275001, status = "confirmed" },
        { itemId = 275002, status = "confirmed" },
        { itemId = 275003, status = "confirmed" },
      },
    },
    {
      id = "bossman_toof",
      name = "Bossman Toof",
      status = "confirmed",
      items = {
        { itemId = 286428, status = "confirmed" },
        { itemId = 286429, status = "confirmed" },
        { itemId = 286430, status = "confirmed" },
      },
    },
    {
      id = "nar_gurk",
      name = "Nar'gurk",
      status = "confirmed",
      npcId = 258964,
      spyglassBossId = 3449,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 275004, status = "confirmed" },
        { itemId = 275005, status = "confirmed" },
        { itemId = 275006, status = "confirmed" },
      },
    },
    {
      id = "overlord_mugg",
      name = "Overlord Mugg",
      status = "confirmed",
      items = {
        { itemId = 275007, status = "confirmed" },
        { itemId = 275008, status = "confirmed" },
        { itemId = 275009, status = "confirmed" },
      },
    },
    {
      id = "quest_rewards_eye_of_mugg",
      name = "Quest Rewards (Eye of Mugg)",
      status = "confirmed",
      items = {
        { itemId = 279480, status = "confirmed" },
        { itemId = 279852, status = "confirmed" },
        { itemId = 279853, status = "confirmed" },
      },
    },
    {
      id = "alliance_only_quest_rewards",
      name = "Alliance Only Quest Rewards",
      status = "confirmed",
      items = {
        { itemId = 279850, status = "confirmed" },
        { itemId = 279859, status = "confirmed" },
        { itemId = 279860, status = "confirmed" },
      },
    },
    {
      id = "horde_only_quest_rewards",
      name = "Horde Only Quest Rewards",
      status = "confirmed",
      items = {
        { itemId = 279854, status = "confirmed" },
        { itemId = 279855, status = "confirmed" },
      },
    },
  },
})
