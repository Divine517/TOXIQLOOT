-- Remapped npcId from Spyglass contribute (v3). npcId=creature when known; spyglassBossId=internal. Still candidate.
--[[
  TOXIQLOOT dungeon/raid module – Spyglass MIT merge v2.
  tools/merge_spyglass_loot_v2_2026_11_22.py
  Base: TheDrownedCity.lua; Spyglass: the_drowned_city.lua
  Spyglass: MIT License (Karl-HeinzSchneider/WoW-Spyglass).
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "TheDrownedCity",
  category = "dungeons",
  name = "The Drowned City",
  level = {35, 40},
  status = "confirmed",
  source = "AtlasLoot Classic Forever (GPLv2) + Spyglass MIT",
  groups = {
    {
      id = "zul_alai",
      name = "Zul'Alai",
      status = "confirmed",
      npcId = 258905,
      spyglassBossId = 3474,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 274598, status = "confirmed" },
        { itemId = 274599, status = "confirmed" },
        { itemId = 274600, status = "confirmed" },
        { itemId = 271718, status = "confirmed", provenance = "spyglass" },
      },
    },
    {
      id = "gill",
      name = "Gill",
      status = "confirmed",
      items = {
        { itemId = 286646, status = "confirmed" },
        { itemId = 286649, status = "confirmed" },
        { itemId = 271718, status = "confirmed", provenance = "spyglass" },
      },
    },
    {
      id = "captain_dreadrise",
      name = "Captain Dreadrise",
      status = "confirmed",
      npcId = 260042,
      spyglassBossId = 3476,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 274603, status = "confirmed" },
        { itemId = 274604, status = "confirmed" },
        { itemId = 274605, status = "confirmed" },
        { itemId = 271718, status = "confirmed", provenance = "spyglass" },
      },
    },
    {
      id = "primeval_elemental",
      name = "Primeval Elemental",
      status = "confirmed",
      npcId = 270887,
      spyglassBossId = 3511,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 274611, status = "confirmed" },
        { itemId = 274612, status = "confirmed" },
        { itemId = 274615, status = "confirmed" },
        { itemId = 271718, status = "confirmed", provenance = "spyglass" },
      },
    },
    {
      id = "var_taka",
      name = "Var'Taka",
      status = "confirmed",
      npcId = 258924,
      spyglassBossId = 3475,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 274601, status = "confirmed" },
        { itemId = 274602, status = "confirmed" },
        { itemId = 274613, status = "confirmed" },
        { itemId = 271718, status = "confirmed", provenance = "spyglass" },
      },
    },
    {
      id = "deathless_marrow",
      name = "Deathless Marrow",
      status = "confirmed",
      items = {
        { itemId = 274614, status = "confirmed" },
      },
    },
    {
      id = "min_loth_the_serpent",
      name = "Min'loth the Serpent",
      status = "confirmed",
      npcId = 260274,
      spyglassBossId = 3479,
      idKind = "npc_from_spyglass_contribute",
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 274608, status = "confirmed" },
        { itemId = 274609, status = "confirmed" },
        { itemId = 274610, status = "confirmed", provenance = "spyglass" },
        { itemId = 271718, status = "confirmed", provenance = "spyglass" },
      },
    },
  },
})
