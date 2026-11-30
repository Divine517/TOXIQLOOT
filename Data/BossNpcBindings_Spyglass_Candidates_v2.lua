--[[
  Spyglass boss NPC bindings – DOWNGRADED from verified to candidate/conflicting/unknown.
  QA 2026-11-22: name match + positive npcId is NOT sufficient for verified Forever identity.
  tools/qa_audit_spyglass_bindings_items_2026_11_22.py
  Productive Forever % must NOT use these rows.
]]

local _, ns = ...
ns.BossNpcBindings = ns.BossNpcBindings or {}
ns.BossNpcBindings.candidates = ns.BossNpcBindings.candidates or {}
ns.BossNpcBindings.candidates.spyglass = ns.BossNpcBindings.candidates.spyglass or { byGroup = {} }
local C = ns.BossNpcBindings.candidates.spyglass.byGroup

-- Do NOT wipe verified.byGroup here — independent Forever verifications must remain.
-- Spyglass rows live only under candidates.spyglass; Safe layer ignores non-verified.

C["BlackfathomDeeps\0aku_mai"] = {
  npcId = 2910,
  status = "conflicting",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Aku'mai",
  reason = "diverges_from_classic_reference_npc_smell_test",
  verified = false,
}
C["BlackfathomDeeps\0ghamoo_ra"] = {
  npcId = 2916,
  status = "conflicting",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Ghamoo-ra",
  reason = "diverges_from_classic_reference_npc_smell_test",
  verified = false,
}
C["BlackfathomDeeps\0lady_sarevess"] = {
  npcId = 2915,
  status = "conflicting",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Lady Sarevess",
  reason = "diverges_from_classic_reference_npc_smell_test",
  verified = false,
}
C["BlackfathomDeeps\0lorgus_jett"] = {
  npcId = 2913,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Lorgus Jett",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["BlackfathomDeeps\0old_serra_kis"] = {
  npcId = 2912,
  status = "conflicting",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Old Serra'kis",
  reason = "diverges_from_classic_reference_npc_smell_test",
  verified = false,
}
C["BlackfathomDeeps\0twilight_lord_kelris"] = {
  npcId = 2911,
  status = "conflicting",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Twilight Lord Kelris",
  reason = "diverges_from_classic_reference_npc_smell_test",
  verified = false,
}
C["BlackrockDepths\0ambassador_flamelash"] = {
  npcId = 242,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Ambassador Flamelash",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["BlackrockDepths\0bael_gar"] = {
  npcId = 235,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Bael'Gar",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["BlackrockDepths\0chest_of_the_seven"] = {
  npcId = 243,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "soft",
  groupName = "Chest of The Seven",
  reason = "weak_match_soft",
  verified = false,
}
C["BlackrockDepths\0emperor_dagran_thaurissan"] = {
  npcId = 2790,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Emperor Dagran Thaurissan",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["BlackrockDepths\0fineous_darkvire"] = {
  npcId = 234,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Fineous Darkvire",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["BlackrockDepths\0general_angerforge"] = {
  npcId = 236,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "General Angerforge",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["BlackrockDepths\0golem_lord_argelmach"] = {
  npcId = 237,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Golem Lord Argelmach",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["BlackrockDepths\0high_interrogator_gerstahn"] = {
  npcId = 227,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "High Interrogator Gerstahn ",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["BlackrockDepths\0houndmaster_grebmar"] = {
  npcId = 229,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Houndmaster Grebmar",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["BlackrockDepths\0lord_incendius"] = {
  npcId = 232,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Lord Incendius",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["BlackrockDepths\0lord_roccor"] = {
  npcId = 228,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Lord Roccor",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["BlackrockDepths\0magmus"] = {
  npcId = 244,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Magmus",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["BlackrockDepths\0phalanx"] = {
  npcId = 239,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Phalanx",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["BlackrockDepths\0princess_moira_bronzebeard"] = {
  npcId = 2789,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Princess Moira Bronzebeard ",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["BlackrockDepths\0pyromancer_loregrain"] = {
  npcId = 231,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Pyromancer Loregrain",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["BlackrockDepths\0warder_stilgiss"] = {
  npcId = 233,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Warder Stilgiss",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["DireMaulEast\0alzzin_the_wildshaper"] = {
  npcId = 346,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Alzzin the Wildshaper",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["DireMaulEast\0hydrospawn"] = {
  npcId = 344,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Hydrospawn",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["DireMaulEast\0lethtendris"] = {
  npcId = 345,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Lethtendris",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["DireMaulEast\0pusillin"] = {
  npcId = 2792,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Pusillin",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["DireMaulEast\0zevrim_thornhoof"] = {
  npcId = 343,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Zevrim Thornhoof",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["DireMaulNorth\0captain_kromcrush"] = {
  npcId = 366,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Captain Kromcrush",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["DireMaulNorth\0cho_rush_the_observer"] = {
  npcId = 367,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Cho'Rush the Observer",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["DireMaulNorth\0guard_fengus"] = {
  npcId = 364,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Guard Fengus",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["DireMaulNorth\0guard_mol_dar"] = {
  npcId = 362,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Guard Mol'dar",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["DireMaulNorth\0guard_slip_kik"] = {
  npcId = 365,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Guard Slip'kik",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["DireMaulNorth\0king_gordok"] = {
  npcId = 368,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "King Gordok",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["DireMaulNorth\0stomper_kreeg"] = {
  npcId = 363,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Stomper Kreeg",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["DireMaulWest\0illyanna_ravenoak"] = {
  npcId = 347,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Illyanna Ravenoak",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["DireMaulWest\0immol_thar"] = {
  npcId = 349,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Immol'thar",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["DireMaulWest\0lord_hel_nurath"] = {
  npcId = 2793,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Lord Hel'nurath",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["DireMaulWest\0magister_kalendris"] = {
  npcId = 348,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Magister Kalendris",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["DireMaulWest\0prince_tortheldrin"] = {
  npcId = 361,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Prince Tortheldrin",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["DireMaulWest\0tendris_warpwood"] = {
  npcId = 350,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Tendris Warpwood",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["DireMaulWest\0tsu_zee"] = {
  npcId = 2794,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Tsu'zee",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ExcavationSiteWetlands\0relic_guardian"] = {
  npcId = 3482,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Relic Guardian",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ExcavationSiteWetlands\0saltspine"] = {
  npcId = 3480,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Saltspine",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ExcavationSiteWetlands\0shadetooth"] = {
  npcId = 3481,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Shadetooth",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Gnomeregan\0crowd_pummeler_9_60"] = {
  npcId = 2771,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Crowd Pummeler 9-60",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Gnomeregan\0electrocutioner_6000"] = {
  npcId = 2770,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Electrocutioner 6000",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Gnomeregan\0grubbis"] = {
  npcId = 2768,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Grubbis",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Gnomeregan\0mekgineer_thermaplugg"] = {
  npcId = 2772,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Mekgineer Thermaplugg",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Gnomeregan\0viscous_fallout"] = {
  npcId = 2769,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Viscous Fallout",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["LowerBlackrockSpire\0gizrul_the_slavener"] = {
  npcId = 273,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Gizrul the Slavener",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["LowerBlackrockSpire\0halycon"] = {
  npcId = 274,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Halycon",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["LowerBlackrockSpire\0highlord_omokk"] = {
  npcId = 267,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Highlord Omokk",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["LowerBlackrockSpire\0mother_smolderweb"] = {
  npcId = 270,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Mother Smolderweb",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["LowerBlackrockSpire\0overlord_wyrmthalak"] = {
  npcId = 275,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Overlord Wyrmthalak",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["LowerBlackrockSpire\0quartermaster_zigris"] = {
  npcId = 272,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Quartermaster Zigris",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["LowerBlackrockSpire\0shadow_hunter_vosh_gajin"] = {
  npcId = 268,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Shadow Hunter Vosh'gajin",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["LowerBlackrockSpire\0urok_doomhowl"] = {
  npcId = 271,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Urok Doomhowl",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["LowerBlackrockSpire\0war_master_voone"] = {
  npcId = 269,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "War Master Voone",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Maraudon\0celebras_the_cursed"] = {
  npcId = 425,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Celebras the Cursed",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Maraudon\0landslide"] = {
  npcId = 426,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Landslide",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Maraudon\0lord_vyletongue"] = {
  npcId = 424,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Lord Vyletongue",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Maraudon\0noxxion"] = {
  npcId = 422,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Noxxion",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Maraudon\0princess_theradras"] = {
  npcId = 429,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Princess Theradras",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Maraudon\0razorlash"] = {
  npcId = 423,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Razorlash",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Maraudon\0rotgrip"] = {
  npcId = 428,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Rotgrip",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Maraudon\0tinkerer_gizlock"] = {
  npcId = 427,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Tinkerer Gizlock",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Ragefire\0bazzalan"] = {
  npcId = 2735,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Bazzalan",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Ragefire\0jergosh_the_invoker"] = {
  npcId = 2734,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Jergosh the Invoker",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Ragefire\0oggleflint"] = {
  npcId = 2732,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Oggleflint",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Ragefire\0taragaman_the_hungerer"] = {
  npcId = 2733,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Taragaman the Hungerer",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["RazorfenDowns\0amnennar_the_coldbringer"] = {
  npcId = 2785,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Amnennar the Coldbringer",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["RazorfenDowns\0glutton"] = {
  npcId = 2784,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Glutton",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["RazorfenDowns\0mordresh_fire_eye"] = {
  npcId = 2782,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Mordresh Fire Eye",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["RazorfenDowns\0plaguemaw_the_rotting"] = {
  npcId = 2781,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Plaguemaw the Rotting",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["RazorfenDowns\0ragglesnout"] = {
  npcId = 2783,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Ragglesnout",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["RazorfenDowns\0tuten_kash"] = {
  npcId = 2780,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Tuten'kash",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["RazorfenKraul\0agathelos_the_raging"] = {
  npcId = 2777,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Agathelos the Raging",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["RazorfenKraul\0aggem_thorncurse"] = {
  npcId = 2774,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Aggem Thorncurse",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["RazorfenKraul\0charlga_razorflank"] = {
  npcId = 2778,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Charlga Razorflank",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["RazorfenKraul\0death_speaker_jargba"] = {
  npcId = 2775,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Death Speaker Jargba",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["RazorfenKraul\0overlord_ramtusk"] = {
  npcId = 2776,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Overlord Ramtusk",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["RazorfenKraul\0roogug"] = {
  npcId = 2773,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Roogug",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ScarletMonasteryArmory\0herod"] = {
  npcId = 448,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Herod",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ScarletMonasteryCathedral\0high_inquisitor_fairbanks"] = {
  npcId = 449,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "High Inquisitor Fairbanks",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ScarletMonasteryCathedral\0high_inquisitor_whitemane"] = {
  npcId = 450,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "High Inquisitor Whitemane",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ScarletMonasteryGraveyard\0bloodmage_thalnos"] = {
  npcId = 2779,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Bloodmage Thalnos",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ScarletMonasteryGraveyard\0interrogator_vishas"] = {
  npcId = 444,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Interrogator Vishas",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ScarletMonasteryLibrary\0arcanist_doan"] = {
  npcId = 447,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Arcanist Doan",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ScarletMonasteryLibrary\0houndmaster_loksey"] = {
  npcId = 446,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Houndmaster Loksey",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Scholomance\0blood_steward_of_kirtonos"] = {
  npcId = 2805,
  status = "conflicting",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "soft",
  groupName = "Blood Steward of Kirtonos",
  reason = "weak_match_soft;duplicate_npc_across_groups",
  verified = false,
}
C["Scholomance\0darkmaster_gandling"] = {
  npcId = 2801,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Darkmaster Gandling",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Scholomance\0doctor_theolen_krastinov"] = {
  npcId = 2802,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Doctor Theolen Krastinov",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Scholomance\0instructor_malicia"] = {
  npcId = 2803,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Instructor Malicia",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Scholomance\0jandice_barov"] = {
  npcId = 2804,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Jandice Barov",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Scholomance\0kirtonos_the_herald"] = {
  npcId = 2805,
  status = "conflicting",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "soft",
  groupName = "Kirtonos the Herald",
  reason = "weak_match_soft;duplicate_npc_across_groups",
  verified = false,
}
C["Scholomance\0kormok_tier_s_sets"] = {
  npcId = 3055,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "soft",
  groupName = "Kormok – Tier-%s-Sets",
  reason = "weak_match_soft",
  verified = false,
}
C["Scholomance\0lady_illucia_barov"] = {
  npcId = 2806,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Lady Illucia Barov",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Scholomance\0lord_alexei_barov"] = {
  npcId = 2807,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Lord Alexei Barov",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Scholomance\0lorekeeper_polkelt"] = {
  npcId = 2808,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Lorekeeper Polkelt",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Scholomance\0marduk_blackpool"] = {
  npcId = 2809,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Marduk Blackpool",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Scholomance\0ras_frostwhisper"] = {
  npcId = 2810,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "soft",
  groupName = "Ras Frostwhisper",
  reason = "weak_match_soft",
  verified = false,
}
C["Scholomance\0rattlegore"] = {
  npcId = 2811,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Rattlegore",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Scholomance\0the_ravenian"] = {
  npcId = 2812,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "The Ravenian",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Scholomance\0vectus"] = {
  npcId = 2813,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Vectus",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ShadowfangKeep\0archmage_arugal"] = {
  npcId = 2755,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Archmage Arugal",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ShadowfangKeep\0baron_silverlaine"] = {
  npcId = 2750,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Baron Silverlaine",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ShadowfangKeep\0commander_springvale"] = {
  npcId = 2751,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Commander Springvale",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ShadowfangKeep\0fenrus_the_devourer"] = {
  npcId = 2753,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Fenrus the Devourer",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ShadowfangKeep\0odo_the_blindwatcher"] = {
  npcId = 2752,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Odo the Blindwatcher",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ShadowfangKeep\0razorclaw_the_butcher"] = {
  npcId = 2749,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Razorclaw the Butcher",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ShadowfangKeep\0rethilgore"] = {
  npcId = 2748,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Rethilgore",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ShadowfangKeep\0wolf_master_nandos"] = {
  npcId = 2754,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Wolf Master Nandos",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ShapersTerrace\0bolt"] = {
  npcId = 3505,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Bolt",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ShapersTerrace\0cinder"] = {
  npcId = 3503,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Cinder",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ShapersTerrace\0direhorn_matriarch"] = {
  npcId = 3507,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Direhorn Matriarch",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ShapersTerrace\0nanaya"] = {
  npcId = 3502,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Nanaya",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ShapersTerrace\0snowtalon"] = {
  npcId = 3597,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Snowtalon",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ShapersTerrace\0thunderhoof"] = {
  npcId = 3500,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Thunderhoof",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ShapersTerrace\0titanosaur"] = {
  npcId = 3498,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Titanosaur",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ShapersTerrace\0venomridge"] = {
  npcId = 3501,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Venomridge",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["ShapersTerrace\0vitrix"] = {
  npcId = 3600,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Vitrix",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Stratholme\0archivist_galford"] = {
  npcId = 477,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Archivist Galford",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Stratholme\0balnazzar"] = {
  npcId = 478,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Balnazzar",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Stratholme\0baron_rivendare"] = {
  npcId = 484,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Baron Rivendare",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Stratholme\0baroness_anastari"] = {
  npcId = 479,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Baroness Anastari",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Stratholme\0cannon_master_willey"] = {
  npcId = 475,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Cannon Master Willey",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Stratholme\0hearthsinger_forresten"] = {
  npcId = 473,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Hearthsinger Forresten",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Stratholme\0magistrate_barthilas"] = {
  npcId = 482,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Magistrate Barthilas",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Stratholme\0maleki_the_pallid"] = {
  npcId = 481,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Maleki the Pallid",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Stratholme\0malor_the_zealous"] = {
  npcId = 476,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Malor the Zealous",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Stratholme\0nerub_enkan"] = {
  npcId = 480,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Nerub'enkan",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Stratholme\0postmaster_malown"] = {
  npcId = 2798,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Postmaster Malown",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Stratholme\0ramstein_the_gorger"] = {
  npcId = 483,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Ramstein the Gorger",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Stratholme\0skul"] = {
  npcId = 2799,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Skul",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Stratholme\0stonespine"] = {
  npcId = 2800,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Stonespine",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Stratholme\0the_unforgiven"] = {
  npcId = 472,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "The Unforgiven",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Stratholme\0timmy_the_cruel"] = {
  npcId = 474,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Timmy the Cruel",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheAlcazPrison\0katerina_the_cleaner"] = {
  npcId = 3418,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Katerina the Cleaner",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheAlcazPrison\0overseer_wrex"] = {
  npcId = 3403,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Overseer Wrex",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheAlcazPrison\0the_questioner"] = {
  npcId = 3415,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "The Questioner",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheAlcazPrison\0tidemistress_ca_zass"] = {
  npcId = 3410,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Tidemistress Ca'zass",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheBlackmawHold\0blackmaw_behemoth"] = {
  npcId = 3323,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Blackmaw Behemoth",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheBlackmawHold\0bonesnout_the_unbroken"] = {
  npcId = 3322,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Bonesnout the Unbroken",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheBlackmawHold\0elder_shaman_bloodmane"] = {
  npcId = 3327,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Elder Shaman Bloodmane",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheBlackmawHold\0impaan_the_imprisoner"] = {
  npcId = 3316,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Impaan the Imprisoner",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheBlackmawHold\0unbound_spirit"] = {
  npcId = 3336,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Unbound Spirit",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheBlackmawHold\0varrox_bleakhoof"] = {
  npcId = 3334,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Varrox Bleakhoof",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheBlackmawHold\0withermaw"] = {
  npcId = 3315,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Withermaw",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheCityOfDalaran\0arcane_anomaly"] = {
  npcId = 3298,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Arcane Anomaly",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheCityOfDalaran\0atrexis_the_grave_knight"] = {
  npcId = 3311,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Atrexis the Grave Knight",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheCityOfDalaran\0fel_ancient"] = {
  npcId = 3299,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Fel Ancient",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheCityOfDalaran\0lyn_the_ignored"] = {
  npcId = 3310,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Lyn the Ignored",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheCityOfDalaran\0mana_devourer"] = {
  npcId = 3300,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Mana Devourer",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheCityOfDalaran\0shade_of_the_archmage"] = {
  npcId = 3303,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Shade of the Archmage",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheCityOfDalaran\0unstable_sentinel"] = {
  npcId = 3302,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Unstable Sentinel",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheDeadmines\0captain_greenskin"] = {
  npcId = 2744,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Captain Greenskin",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheDeadmines\0cookie"] = {
  npcId = 2746,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Cookie",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheDeadmines\0edwin_vancleef"] = {
  npcId = 2747,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Edwin VanCleef",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheDeadmines\0gilnid"] = {
  npcId = 2743,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Gilnid",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheDeadmines\0miner_johnson"] = {
  npcId = 3676,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Miner Johnson",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheDeadmines\0mr_smite"] = {
  npcId = 2745,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Mr. Smite",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheDeadmines\0rhahk_zor"] = {
  npcId = 2741,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Rhahk'Zor",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheDeadmines\0sneed"] = {
  npcId = 2742,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Sneed",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheDrownedCity\0captain_dreadrise"] = {
  npcId = 3476,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Captain Dreadrise",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheDrownedCity\0min_loth_the_serpent"] = {
  npcId = 3479,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Min'loth the Serpent",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheDrownedCity\0primeval_elemental"] = {
  npcId = 3511,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Primeval Elemental",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheDrownedCity\0var_taka"] = {
  npcId = 3475,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Var'Taka",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheDrownedCity\0zul_alai"] = {
  npcId = 3474,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Zul'Alai",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheHallOfThanes\0durgen_dirgehammer"] = {
  npcId = 3496,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Durgen Dirgehammer",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheHallOfThanes\0faldrim_anvilmar"] = {
  npcId = 3493,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Faldrim Anvilmar",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheHallOfThanes\0magmatus"] = {
  npcId = 3495,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Magmatus",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheHallOfThanes\0plunder"] = {
  npcId = 3494,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Plunder",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheKrolDokStronghold\0nar_gurk"] = {
  npcId = 3449,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Nar'gurk",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheKrolDokStronghold\0slavecrusher_grox"] = {
  npcId = 3450,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Slavecrusher Grox",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheKrolDokStronghold\0twilight_commander_zarmok"] = {
  npcId = 3452,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Twilight Commander Zarmok",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheKrolDokStronghold\0war_handler_ashka"] = {
  npcId = 3453,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "soft",
  groupName = "War Handler Ashka",
  reason = "weak_match_soft",
  verified = false,
}
C["TheRuinsOfLordaeron\0bjork"] = {
  npcId = 3412,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Bjork",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheRuinsOfLordaeron\0lordaeron_captain"] = {
  npcId = 3408,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Lordaeron Captain",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheRuinsOfLordaeron\0rath_mael"] = {
  npcId = 3354,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Rath'mael",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheRuinsOfLordaeron\0the_abandoned"] = {
  npcId = 3357,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "The Abandoned",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheRuinsOfLordaeron\0the_baron"] = {
  npcId = 3355,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "The Baron",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheRuinsOfLordaeron\0viktor_the_vile"] = {
  npcId = 3411,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Viktor the Vile",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheRuinsOfLordaeron\0witherfang"] = {
  npcId = 3353,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Witherfang",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheStockade\0bazil_thredd"] = {
  npcId = 2760,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Bazil Thredd",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheStockade\0dextren_ward"] = {
  npcId = 2759,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Dextren Ward",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheStockade\0hamhock"] = {
  npcId = 2758,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Hamhock",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheStockade\0kam_deepfury"] = {
  npcId = 2757,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Kam Deepfury",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheStockade\0targorr_the_dread"] = {
  npcId = 2756,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Targorr the Dread",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheTempleOfAtal'Hakkar\0atal_alarion"] = {
  npcId = 3582,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Atal'alarion",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheTempleOfAtal'Hakkar\0avatar_of_hakkar"] = {
  npcId = 3583,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Avatar of Hakkar",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheTempleOfAtal'Hakkar\0dreamscythe"] = {
  npcId = 3588,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Dreamscythe",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheTempleOfAtal'Hakkar\0hazzas"] = {
  npcId = 3585,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Hazzas",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheTempleOfAtal'Hakkar\0jammal_an_the_prophet"] = {
  npcId = 3589,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Jammal'an the Prophet",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheTempleOfAtal'Hakkar\0morphaz"] = {
  npcId = 3586,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Morphaz",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheTempleOfAtal'Hakkar\0shade_of_eranikus"] = {
  npcId = 3584,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Shade of Eranikus",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["TheTempleOfAtal'Hakkar\0weaver"] = {
  npcId = 3587,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Weaver",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Uldaman\0ancient_stone_keeper"] = {
  npcId = 551,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Ancient Stone Keeper",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Uldaman\0archaedas"] = {
  npcId = 554,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Archaedas",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Uldaman\0galgann_firehammer"] = {
  npcId = 552,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Galgann Firehammer",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Uldaman\0grimlok"] = {
  npcId = 553,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Grimlok",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Uldaman\0ironaya"] = {
  npcId = 549,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Ironaya",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Uldaman\0obsidian_sentinel"] = {
  npcId = 1887,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Obsidian Sentinel",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Uldaman\0revelosh"] = {
  npcId = 547,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Revelosh",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["UpperBlackrockSpire\0general_drakkisath"] = {
  npcId = 3069,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "General Drakkisath",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["UpperBlackrockSpire\0lord_valthalak_tier_s_sets"] = {
  npcId = 3070,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "soft",
  groupName = "Lord Valthalak – Tier-%s-Sets",
  reason = "weak_match_soft",
  verified = false,
}
C["UpperBlackrockSpire\0pyroguard_emberseer"] = {
  npcId = 3062,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Pyroguard Emberseer",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["UpperBlackrockSpire\0the_beast"] = {
  npcId = 3068,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "The Beast",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["UpperBlackrockSpire\0warchief_rend_blackhand"] = {
  npcId = 3063,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Warchief Rend Blackhand",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["WailingCaverns\0kresh"] = {
  npcId = 587,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Kresh",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["WailingCaverns\0lady_anacondra"] = {
  npcId = 585,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Lady Anacondra",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["WailingCaverns\0lord_cobrahn"] = {
  npcId = 586,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Lord Cobrahn",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["WailingCaverns\0lord_pythas"] = {
  npcId = 588,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Lord Pythas",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["WailingCaverns\0lord_serpentis"] = {
  npcId = 590,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Lord Serpentis",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["WailingCaverns\0mutanus_the_devourer"] = {
  npcId = 592,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Mutanus the Devourer",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["WailingCaverns\0skum"] = {
  npcId = 589,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Skum",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["WailingCaverns\0verdan_the_everliving"] = {
  npcId = 591,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Verdan the Everliving",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Zul'Farrak\0antu_sul"] = {
  npcId = 595,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Antu'sul",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Zul'Farrak\0chief_ukorz_sandscalp"] = {
  npcId = 600,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Chief Ukorz Sandscalp",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Zul'Farrak\0gahz_rilla"] = {
  npcId = 594,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Gahz'rilla",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Zul'Farrak\0hydromancer_velratha"] = {
  npcId = 593,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Hydromancer Velratha",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Zul'Farrak\0nekrum_gutchewer"] = {
  npcId = 598,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Nekrum Gutchewer",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Zul'Farrak\0shadowpriest_sezz_ziz"] = {
  npcId = 599,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Shadowpriest Sezz'ziz",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Zul'Farrak\0theka_the_martyr"] = {
  npcId = 596,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Theka the Martyr",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
C["Zul'Farrak\0witch_doctor_zum_rah"] = {
  npcId = 597,
  status = "candidate",
  trust = "spyglass_name_match",
  source = "spyglass",
  matchQuality = "exact",
  groupName = "Witch Doctor Zum'rah",
  reason = "exact_name_match_spyglass_only_insufficient_for_verified",
  verified = false,
}
