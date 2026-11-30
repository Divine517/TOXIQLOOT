--[[
  TOXIQLOOT dungeon/raid module – Spyglass MIT merge v2.
  tools/merge_spyglass_loot_v2_2026_11_22.py
  Base: ShapersTerrace.lua; Spyglass: the_shaper_s_terrace.lua
  Spyglass: MIT License (Karl-HeinzSchneider/WoW-Spyglass).
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "ShapersTerrace",
  category = "dungeons",
  name = "Shaper's Terrace",
  level = {58, 60},
  status = "confirmed",
  source = "AtlasLoot Classic Forever (GPLv2) + Spyglass MIT",
  groups = {
    {
      id = "titanosaur",
      name = "Titanosaur",
      status = "confirmed",
      npcId = 3498,
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 280009, status = "confirmed" },
        { itemId = 280011, status = "confirmed" },
        { itemId = 280010, status = "confirmed" },
      },
    },
    {
      id = "venomridge",
      name = "Venomridge",
      status = "confirmed",
      npcId = 3501,
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 280015, status = "confirmed" },
        { itemId = 280017, status = "confirmed" },
        { itemId = 280016, status = "confirmed" },
      },
    },
    {
      id = "thunderhoof",
      name = "Thunderhoof",
      status = "confirmed",
      npcId = 3500,
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 280018, status = "confirmed" },
        { itemId = 280020, status = "confirmed" },
        { itemId = 280019, status = "confirmed" },
      },
    },
    {
      id = "direhorn_matriarch",
      name = "Direhorn Matriarch",
      status = "confirmed",
      npcId = 3507,
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 280045, status = "confirmed" },
        { itemId = 280022, status = "confirmed" },
        { itemId = 280021, status = "confirmed" },
      },
    },
    {
      id = "cinder",
      name = "Cinder",
      status = "confirmed",
      npcId = 3503,
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 280029, status = "confirmed" },
        { itemId = 280028, status = "confirmed", provenance = "spyglass" },
      },
    },
    {
      id = "bolt",
      name = "Bolt",
      status = "confirmed",
      npcId = 3505,
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 280031, status = "confirmed" },
        { itemId = 280032, status = "confirmed" },
      },
    },
    {
      id = "snowtalon",
      name = "Snowtalon",
      status = "confirmed",
      npcId = 3597,
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 280026, status = "confirmed" },
        { itemId = 280027, status = "confirmed", provenance = "spyglass" },
      },
    },
    {
      id = "vitrix",
      name = "Vitrix",
      status = "confirmed",
      npcId = 3600,
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 280031, status = "confirmed" },
        { itemId = 280027, status = "confirmed" },
        { itemId = 280028, status = "confirmed", provenance = "spyglass" },
        { itemId = 280032, status = "confirmed", provenance = "spyglass" },
        { itemId = 280026, status = "confirmed", provenance = "spyglass" },
        { itemId = 280029, status = "confirmed", provenance = "spyglass" },
      },
    },
    {
      id = "izha_rel_and_tor_rel",
      name = "Izha'Rel and Tor'Rel",
      status = "confirmed",
      items = {
        { itemId = 280014, status = "confirmed" },
        { itemId = 280013, status = "confirmed" },
        { itemId = 280012, status = "confirmed" },
      },
    },
    {
      id = "nanaya",
      name = "Nanaya",
      status = "confirmed",
      npcId = 3502,
      npcProvenance = "spyglass",
      npcNote = "name-match only; not independently verified",,
      npcTrust = "candidate",
      items = {
        { itemId = 280023, status = "confirmed" },
        { itemId = 280025, status = "confirmed" },
        { itemId = 273128, status = "confirmed" },
        { itemId = 280024, status = "confirmed" },
        { itemId = 273116, status = "confirmed", provenance = "spyglass" },
      },
    },
    {
      id = "trash",
      name = "Trash",
      status = "confirmed",
      items = {
        { itemId = 287037, status = "confirmed" },
      },
    },
  },
})
