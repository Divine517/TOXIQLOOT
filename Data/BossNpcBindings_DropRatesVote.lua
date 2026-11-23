--[[
  TOXIQLOOT – Boss NPC IDs inferred from classic DropRates majority vote.
  provenance = classic_reference (NOT forever_observed).
  Forever % only when Everloot has same npcId+itemId.
  importedAt: 2026-11-22T16:08:19Z
  bindings: 298 foreverScoped_ge5: 9
]]

local _, ns = ...
ns.BossNpcBindings = ns.BossNpcBindings or {}
ns.BossNpcBindings.dropratesVote = {
  importedAt = "2026-11-22T16:08:19Z",
  byGroup = {
    ["BlackfathomDeeps\0aku_mai"] = {
      entryId = "BlackfathomDeeps", groupId = "aku_mai",
      groupName = "Aku'mai", npcId = 4829,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 6911, chance = 100.0, sampleSize = 1, tier = "reported", provenance = "forever_observed" },
      },
    },
    ["BlackfathomDeeps\0baron_aquanis"] = {
      entryId = "BlackfathomDeeps", groupId = "baron_aquanis",
      groupName = "Baron Aquanis", npcId = 12876,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 16782, chance = 100.0, sampleSize = 1, tier = "reported", provenance = "forever_observed" },
      },
    },
    ["BlackfathomDeeps\0gelihast"] = {
      entryId = "BlackfathomDeeps", groupId = "gelihast",
      groupName = "Gelihast", npcId = 6243,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackfathomDeeps\0ghamoo_ra"] = {
      entryId = "BlackfathomDeeps", groupId = "ghamoo_ra",
      groupName = "Ghamoo-ra", npcId = 4887,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 273839, chance = 100.0, sampleSize = 1, tier = "reported", provenance = "forever_observed" },
      },
    },
    ["BlackfathomDeeps\0lady_sarevess"] = {
      entryId = "BlackfathomDeeps", groupId = "lady_sarevess",
      groupName = "Lady Sarevess", npcId = 4831,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackfathomDeeps\0old_serra_kis"] = {
      entryId = "BlackfathomDeeps", groupId = "old_serra_kis",
      groupName = "Old Serra'kis", npcId = 4830,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackfathomDeeps\0twilight_lord_kelris"] = {
      entryId = "BlackfathomDeeps", groupId = "twilight_lord_kelris",
      groupName = "Twilight Lord Kelris", npcId = 4832,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0ambassador_flamelash"] = {
      entryId = "BlackrockDepths", groupId = "ambassador_flamelash",
      groupName = "Ambassador Flamelash", npcId = 9156,
      voteCount = 5, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0anub_shiah"] = {
      entryId = "BlackrockDepths", groupId = "anub_shiah",
      groupName = "Anub'shiah", npcId = 9031,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0bael_gar"] = {
      entryId = "BlackrockDepths", groupId = "bael_gar",
      groupName = "Bael'Gar", npcId = 9016,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0chest_of_the_seven"] = {
      entryId = "BlackrockDepths", groupId = "chest_of_the_seven",
      groupName = "Chest of The Seven", npcId = 9034,
      voteCount = 8, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0dark_coffer"] = {
      entryId = "BlackrockDepths", groupId = "dark_coffer",
      groupName = "Dark Coffer", npcId = 9438,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0emperor_dagran_thaurissan"] = {
      entryId = "BlackrockDepths", groupId = "emperor_dagran_thaurissan",
      groupName = "Emperor Dagran Thaurissan", npcId = 9019,
      voteCount = 12, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0eviscerator"] = {
      entryId = "BlackrockDepths", groupId = "eviscerator",
      groupName = "Eviscerator", npcId = 9029,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0fineous_darkvire"] = {
      entryId = "BlackrockDepths", groupId = "fineous_darkvire",
      groupName = "Fineous Darkvire", npcId = 9056,
      voteCount = 5, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0general_angerforge"] = {
      entryId = "BlackrockDepths", groupId = "general_angerforge",
      groupName = "General Angerforge", npcId = 9033,
      voteCount = 5, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0golem_lord_argelmach"] = {
      entryId = "BlackrockDepths", groupId = "golem_lord_argelmach",
      groupName = "Golem Lord Argelmach", npcId = 8983,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0gorosh_the_dervish"] = {
      entryId = "BlackrockDepths", groupId = "gorosh_the_dervish",
      groupName = "Gorosh the Dervish", npcId = 9027,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0grizzle"] = {
      entryId = "BlackrockDepths", groupId = "grizzle",
      groupName = "Grizzle", npcId = 9028,
      voteCount = 5, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0guzzler"] = {
      entryId = "BlackrockDepths", groupId = "guzzler",
      groupName = "Guzzler", npcId = 9537,
      voteCount = 13, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0hedrum_the_creeper"] = {
      entryId = "BlackrockDepths", groupId = "hedrum_the_creeper",
      groupName = "Hedrum the Creeper", npcId = 9032,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0high_interrogator_gerstahn"] = {
      entryId = "BlackrockDepths", groupId = "high_interrogator_gerstahn",
      groupName = "High Interrogator Gerstahn ", npcId = 9018,
      voteCount = 5, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0houndmaster_grebmar"] = {
      entryId = "BlackrockDepths", groupId = "houndmaster_grebmar",
      groupName = "Houndmaster Grebmar", npcId = 9319,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0lord_incendius"] = {
      entryId = "BlackrockDepths", groupId = "lord_incendius",
      groupName = "Lord Incendius", npcId = 9017,
      voteCount = 6, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0lord_roccor"] = {
      entryId = "BlackrockDepths", groupId = "lord_roccor",
      groupName = "Lord Roccor", npcId = 9025,
      voteCount = 6, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0magmus"] = {
      entryId = "BlackrockDepths", groupId = "magmus",
      groupName = "Magmus", npcId = 9938,
      voteCount = 5, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0ok_thor_the_breaker"] = {
      entryId = "BlackrockDepths", groupId = "ok_thor_the_breaker",
      groupName = "Ok'thor the Breaker", npcId = 9030,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0panzor_the_invincible"] = {
      entryId = "BlackrockDepths", groupId = "panzor_the_invincible",
      groupName = "Panzor the Invincible", npcId = 8923,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0phalanx"] = {
      entryId = "BlackrockDepths", groupId = "phalanx",
      groupName = "Phalanx", npcId = 9502,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0princess_moira_bronzebeard"] = {
      entryId = "BlackrockDepths", groupId = "princess_moira_bronzebeard",
      groupName = "Princess Moira Bronzebeard ", npcId = 8929,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0pyromancer_loregrain"] = {
      entryId = "BlackrockDepths", groupId = "pyromancer_loregrain",
      groupName = "Pyromancer Loregrain", npcId = 9024,
      voteCount = 5, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0verek"] = {
      entryId = "BlackrockDepths", groupId = "verek",
      groupName = "Verek", npcId = 9042,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackrockDepths\0warder_stilgiss"] = {
      entryId = "BlackrockDepths", groupId = "warder_stilgiss",
      groupName = "Warder Stilgiss", npcId = 9041,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackwingLair\0broodlord_lashlayer"] = {
      entryId = "BlackwingLair", groupId = "broodlord_lashlayer",
      groupName = "Broodlord Lashlayer", npcId = 12017,
      voteCount = 16, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackwingLair\0chromaggus"] = {
      entryId = "BlackwingLair", groupId = "chromaggus",
      groupName = "Chromaggus", npcId = 14020,
      voteCount = 22, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackwingLair\0ebonroc"] = {
      entryId = "BlackwingLair", groupId = "ebonroc",
      groupName = "Ebonroc", npcId = 14601,
      voteCount = 20, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackwingLair\0firemaw"] = {
      entryId = "BlackwingLair", groupId = "firemaw",
      groupName = "Firemaw", npcId = 11983,
      voteCount = 23, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackwingLair\0flamegor"] = {
      entryId = "BlackwingLair", groupId = "flamegor",
      groupName = "Flamegor", npcId = 11981,
      voteCount = 21, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackwingLair\0nefarian"] = {
      entryId = "BlackwingLair", groupId = "nefarian",
      groupName = "Nefarian", npcId = 11583,
      voteCount = 26, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackwingLair\0tier_2_sets"] = {
      entryId = "BlackwingLair", groupId = "tier_2_sets",
      groupName = "Tier-2-Sets", npcId = 10184,
      voteCount = 9, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["BlackwingLair\0vaelastrasz_the_corrupt"] = {
      entryId = "BlackwingLair", groupId = "vaelastrasz_the_corrupt",
      groupName = "Vaelastrasz the Corrupt", npcId = 13020,
      voteCount = 15, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulEast\0alzzin_the_wildshaper"] = {
      entryId = "DireMaulEast", groupId = "alzzin_the_wildshaper",
      groupName = "Alzzin the Wildshaper", npcId = 11492,
      voteCount = 10, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulEast\0hydrospawn"] = {
      entryId = "DireMaulEast", groupId = "hydrospawn",
      groupName = "Hydrospawn", npcId = 13280,
      voteCount = 6, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulEast\0isalien_tier_s_sets"] = {
      entryId = "DireMaulEast", groupId = "isalien_tier_s_sets",
      groupName = "Isalien \u2013 Tier-%s-Sets", npcId = 16097,
      voteCount = 6, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulEast\0lethtendris"] = {
      entryId = "DireMaulEast", groupId = "lethtendris",
      groupName = "Lethtendris", npcId = 14327,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulEast\0pusillin"] = {
      entryId = "DireMaulEast", groupId = "pusillin",
      groupName = "Pusillin", npcId = 14354,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulEast\0zevrim_thornhoof"] = {
      entryId = "DireMaulEast", groupId = "zevrim_thornhoof",
      groupName = "Zevrim Thornhoof", npcId = 11490,
      voteCount = 5, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulNorth\0captain_kromcrush"] = {
      entryId = "DireMaulNorth", groupId = "captain_kromcrush",
      groupName = "Captain Kromcrush", npcId = 14325,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulNorth\0cho_rush_the_observer"] = {
      entryId = "DireMaulNorth", groupId = "cho_rush_the_observer",
      groupName = "Cho'Rush the Observer", npcId = 14324,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulNorth\0guard_fengus"] = {
      entryId = "DireMaulNorth", groupId = "guard_fengus",
      groupName = "Guard Fengus", npcId = 14321,
      voteCount = 10, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulNorth\0guard_mol_dar"] = {
      entryId = "DireMaulNorth", groupId = "guard_mol_dar",
      groupName = "Guard Mol'dar", npcId = 14326,
      voteCount = 15, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulNorth\0guard_slip_kik"] = {
      entryId = "DireMaulNorth", groupId = "guard_slip_kik",
      groupName = "Guard Slip'kik", npcId = 14323,
      voteCount = 14, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulNorth\0king_gordok"] = {
      entryId = "DireMaulNorth", groupId = "king_gordok",
      groupName = "King Gordok", npcId = 11501,
      voteCount = 10, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulNorth\0knot_thimblejack_s_cache"] = {
      entryId = "DireMaulNorth", groupId = "knot_thimblejack_s_cache",
      groupName = "Knot Thimblejack's Cache", npcId = 14338,
      voteCount = 12, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulNorth\0stomper_kreeg"] = {
      entryId = "DireMaulNorth", groupId = "stomper_kreeg",
      groupName = "Stomper Kreeg", npcId = 14322,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulNorth\0tribute"] = {
      entryId = "DireMaulNorth", groupId = "tribute",
      groupName = "Tribute", npcId = 14324,
      voteCount = 21, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulWest\0illyanna_ravenoak"] = {
      entryId = "DireMaulWest", groupId = "illyanna_ravenoak",
      groupName = "Illyanna Ravenoak", npcId = 11488,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulWest\0immol_thar"] = {
      entryId = "DireMaulWest", groupId = "immol_thar",
      groupName = "Immol'thar", npcId = 11496,
      voteCount = 10, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulWest\0lord_hel_nurath"] = {
      entryId = "DireMaulWest", groupId = "lord_hel_nurath",
      groupName = "Lord Hel'nurath", npcId = 14506,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulWest\0magister_kalendris"] = {
      entryId = "DireMaulWest", groupId = "magister_kalendris",
      groupName = "Magister Kalendris", npcId = 11487,
      voteCount = 6, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulWest\0prince_tortheldrin"] = {
      entryId = "DireMaulWest", groupId = "prince_tortheldrin",
      groupName = "Prince Tortheldrin", npcId = 11486,
      voteCount = 10, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulWest\0tendris_warpwood"] = {
      entryId = "DireMaulWest", groupId = "tendris_warpwood",
      groupName = "Tendris Warpwood", npcId = 11489,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["DireMaulWest\0tsu_zee"] = {
      entryId = "DireMaulWest", groupId = "tsu_zee",
      groupName = "Tsu'zee", npcId = 11467,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Gnomeregan\0crowd_pummeler_9_60"] = {
      entryId = "Gnomeregan", groupId = "crowd_pummeler_9_60",
      groupName = "Crowd Pummeler 9-60", npcId = 6229,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Gnomeregan\0dark_iron_ambassador"] = {
      entryId = "Gnomeregan", groupId = "dark_iron_ambassador",
      groupName = "Dark Iron Ambassador", npcId = 6228,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Gnomeregan\0electrocutioner_6000"] = {
      entryId = "Gnomeregan", groupId = "electrocutioner_6000",
      groupName = "Electrocutioner 6000", npcId = 6235,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Gnomeregan\0grubbis"] = {
      entryId = "Gnomeregan", groupId = "grubbis",
      groupName = "Grubbis", npcId = 7361,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Gnomeregan\0mekgineer_thermaplugg"] = {
      entryId = "Gnomeregan", groupId = "mekgineer_thermaplugg",
      groupName = "Mekgineer Thermaplugg", npcId = 7800,
      voteCount = 8, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Gnomeregan\0techbot"] = {
      entryId = "Gnomeregan", groupId = "techbot",
      groupName = "Techbot", npcId = 6231,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Gnomeregan\0viscous_fallout"] = {
      entryId = "Gnomeregan", groupId = "viscous_fallout",
      groupName = "Viscous Fallout", npcId = 7079,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["LowerBlackrockSpire\0bannok_grimaxe"] = {
      entryId = "LowerBlackrockSpire", groupId = "bannok_grimaxe",
      groupName = "Bannok Grimaxe", npcId = 9596,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["LowerBlackrockSpire\0burning_felguard"] = {
      entryId = "LowerBlackrockSpire", groupId = "burning_felguard",
      groupName = "Burning Felguard", npcId = 10263,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["LowerBlackrockSpire\0crystal_fang"] = {
      entryId = "LowerBlackrockSpire", groupId = "crystal_fang",
      groupName = "Crystal Fang", npcId = 10376,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["LowerBlackrockSpire\0ghok_bashguud"] = {
      entryId = "LowerBlackrockSpire", groupId = "ghok_bashguud",
      groupName = "Ghok Bashguud", npcId = 9718,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["LowerBlackrockSpire\0gizrul_the_slavener"] = {
      entryId = "LowerBlackrockSpire", groupId = "gizrul_the_slavener",
      groupName = "Gizrul the Slavener", npcId = 10268,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["LowerBlackrockSpire\0halycon"] = {
      entryId = "LowerBlackrockSpire", groupId = "halycon",
      groupName = "Halycon", npcId = 10220,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["LowerBlackrockSpire\0highlord_omokk"] = {
      entryId = "LowerBlackrockSpire", groupId = "highlord_omokk",
      groupName = "Highlord Omokk", npcId = 9196,
      voteCount = 8, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["LowerBlackrockSpire\0mor_grayhoof_tier_s_sets"] = {
      entryId = "LowerBlackrockSpire", groupId = "mor_grayhoof_tier_s_sets",
      groupName = "Mor Grayhoof \u2013 Tier-%s-Sets", npcId = 16080,
      voteCount = 5, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["LowerBlackrockSpire\0mother_smolderweb"] = {
      entryId = "LowerBlackrockSpire", groupId = "mother_smolderweb",
      groupName = "Mother Smolderweb", npcId = 10596,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["LowerBlackrockSpire\0overlord_wyrmthalak"] = {
      entryId = "LowerBlackrockSpire", groupId = "overlord_wyrmthalak",
      groupName = "Overlord Wyrmthalak", npcId = 9568,
      voteCount = 10, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["LowerBlackrockSpire\0quartermaster_zigris"] = {
      entryId = "LowerBlackrockSpire", groupId = "quartermaster_zigris",
      groupName = "Quartermaster Zigris", npcId = 9736,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["LowerBlackrockSpire\0shadow_hunter_vosh_gajin"] = {
      entryId = "LowerBlackrockSpire", groupId = "shadow_hunter_vosh_gajin",
      groupName = "Shadow Hunter Vosh'gajin", npcId = 9236,
      voteCount = 7, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["LowerBlackrockSpire\0spirestone_battle_lord"] = {
      entryId = "LowerBlackrockSpire", groupId = "spirestone_battle_lord",
      groupName = "Spirestone Battle Lord", npcId = 9218,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["LowerBlackrockSpire\0spirestone_butcher"] = {
      entryId = "LowerBlackrockSpire", groupId = "spirestone_butcher",
      groupName = "Spirestone Butcher", npcId = 9219,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["LowerBlackrockSpire\0spirestone_lord_magus"] = {
      entryId = "LowerBlackrockSpire", groupId = "spirestone_lord_magus",
      groupName = "Spirestone Lord Magus", npcId = 9217,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["LowerBlackrockSpire\0urok_doomhowl"] = {
      entryId = "LowerBlackrockSpire", groupId = "urok_doomhowl",
      groupName = "Urok Doomhowl", npcId = 10584,
      voteCount = 5, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["LowerBlackrockSpire\0war_master_voone"] = {
      entryId = "LowerBlackrockSpire", groupId = "war_master_voone",
      groupName = "War Master Voone", npcId = 9237,
      voteCount = 7, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Maraudon\0celebras_the_cursed"] = {
      entryId = "Maraudon", groupId = "celebras_the_cursed",
      groupName = "Celebras the Cursed", npcId = 12225,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Maraudon\0gelk"] = {
      entryId = "Maraudon", groupId = "gelk",
      groupName = "Gelk", npcId = 13741,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Maraudon\0kolk"] = {
      entryId = "Maraudon", groupId = "kolk",
      groupName = "Kolk", npcId = 13742,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Maraudon\0landslide"] = {
      entryId = "Maraudon", groupId = "landslide",
      groupName = "Landslide", npcId = 12203,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Maraudon\0lord_vyletongue"] = {
      entryId = "Maraudon", groupId = "lord_vyletongue",
      groupName = "Lord Vyletongue", npcId = 12236,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Maraudon\0magra"] = {
      entryId = "Maraudon", groupId = "magra",
      groupName = "Magra", npcId = 13740,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Maraudon\0maraudos"] = {
      entryId = "Maraudon", groupId = "maraudos",
      groupName = "Maraudos", npcId = 13739,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Maraudon\0meshlok_the_harvester"] = {
      entryId = "Maraudon", groupId = "meshlok_the_harvester",
      groupName = "Meshlok the Harvester", npcId = 12237,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Maraudon\0noxxion"] = {
      entryId = "Maraudon", groupId = "noxxion",
      groupName = "Noxxion", npcId = 13282,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Maraudon\0princess_theradras"] = {
      entryId = "Maraudon", groupId = "princess_theradras",
      groupName = "Princess Theradras", npcId = 12201,
      voteCount = 8, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Maraudon\0razorlash"] = {
      entryId = "Maraudon", groupId = "razorlash",
      groupName = "Razorlash", npcId = 12258,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Maraudon\0rotgrip"] = {
      entryId = "Maraudon", groupId = "rotgrip",
      groupName = "Rotgrip", npcId = 13596,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Maraudon\0the_nameless_prophet"] = {
      entryId = "Maraudon", groupId = "the_nameless_prophet",
      groupName = "The Nameless Prophet", npcId = 13718,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Maraudon\0tinkerer_gizlock"] = {
      entryId = "Maraudon", groupId = "tinkerer_gizlock",
      groupName = "Tinkerer Gizlock", npcId = 13601,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Maraudon\0veng"] = {
      entryId = "Maraudon", groupId = "veng",
      groupName = "Veng", npcId = 13738,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["MoltenCore\0baron_geddon"] = {
      entryId = "MoltenCore", groupId = "baron_geddon",
      groupName = "Baron Geddon", npcId = 12056,
      voteCount = 18, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["MoltenCore\0garr"] = {
      entryId = "MoltenCore", groupId = "garr",
      groupName = "Garr", npcId = 12057,
      voteCount = 25, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["MoltenCore\0gehennas"] = {
      entryId = "MoltenCore", groupId = "gehennas",
      groupName = "Gehennas", npcId = 12259,
      voteCount = 16, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["MoltenCore\0golemagg_the_incinerator"] = {
      entryId = "MoltenCore", groupId = "golemagg_the_incinerator",
      groupName = "Golemagg the Incinerator", npcId = 11988,
      voteCount = 24, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["MoltenCore\0lucifron"] = {
      entryId = "MoltenCore", groupId = "lucifron",
      groupName = "Lucifron", npcId = 12118,
      voteCount = 18, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["MoltenCore\0magmadar"] = {
      entryId = "MoltenCore", groupId = "magmadar",
      groupName = "Magmadar", npcId = 11982,
      voteCount = 24, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["MoltenCore\0majordomo_executus"] = {
      entryId = "MoltenCore", groupId = "majordomo_executus",
      groupName = "Majordomo Executus", npcId = 12018,
      voteCount = 12, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["MoltenCore\0ragnaros"] = {
      entryId = "MoltenCore", groupId = "ragnaros",
      groupName = "Ragnaros", npcId = 11502,
      voteCount = 24, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["MoltenCore\0shazzrah"] = {
      entryId = "MoltenCore", groupId = "shazzrah",
      groupName = "Shazzrah", npcId = 12264,
      voteCount = 16, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["MoltenCore\0sulfuron_harbinger"] = {
      entryId = "MoltenCore", groupId = "sulfuron_harbinger",
      groupName = "Sulfuron Harbinger", npcId = 12098,
      voteCount = 13, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["MoltenCore\0tier_1_sets"] = {
      entryId = "MoltenCore", groupId = "tier_1_sets",
      groupName = "Tier-1-Sets", npcId = 12057,
      voteCount = 9, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Naxxramas\0anub_rekhan"] = {
      entryId = "Naxxramas", groupId = "anub_rekhan",
      groupName = "Anub'Rekhan", npcId = 15956,
      voteCount = 9, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Naxxramas\0gluth"] = {
      entryId = "Naxxramas", groupId = "gluth",
      groupName = "Gluth", npcId = 15932,
      voteCount = 18, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Naxxramas\0gothik_the_harvester"] = {
      entryId = "Naxxramas", groupId = "gothik_the_harvester",
      groupName = "Gothik the Harvester", npcId = 16060,
      voteCount = 9, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Naxxramas\0grand_widow_faerlina"] = {
      entryId = "Naxxramas", groupId = "grand_widow_faerlina",
      groupName = "Grand Widow Faerlina", npcId = 15953,
      voteCount = 9, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Naxxramas\0grobbulus"] = {
      entryId = "Naxxramas", groupId = "grobbulus",
      groupName = "Grobbulus", npcId = 15931,
      voteCount = 9, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Naxxramas\0heigan_the_unclean"] = {
      entryId = "Naxxramas", groupId = "heigan_the_unclean",
      groupName = "Heigan the Unclean", npcId = 15936,
      voteCount = 9, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Naxxramas\0instructor_razuvious"] = {
      entryId = "Naxxramas", groupId = "instructor_razuvious",
      groupName = "Instructor Razuvious", npcId = 16061,
      voteCount = 10, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Naxxramas\0kel_thuzad"] = {
      entryId = "Naxxramas", groupId = "kel_thuzad",
      groupName = "Kel'Thuzad", npcId = 15990,
      voteCount = 19, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Naxxramas\0loatheb"] = {
      entryId = "Naxxramas", groupId = "loatheb",
      groupName = "Loatheb", npcId = 16011,
      voteCount = 9, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Naxxramas\0maexxna"] = {
      entryId = "Naxxramas", groupId = "maexxna",
      groupName = "Maexxna", npcId = 15952,
      voteCount = 9, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Naxxramas\0noth_the_plaguebringer"] = {
      entryId = "Naxxramas", groupId = "noth_the_plaguebringer",
      groupName = "Noth the Plaguebringer", npcId = 15954,
      voteCount = 11, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Naxxramas\0patchwerk"] = {
      entryId = "Naxxramas", groupId = "patchwerk",
      groupName = "Patchwerk", npcId = 16028,
      voteCount = 9, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Naxxramas\0sapphiron"] = {
      entryId = "Naxxramas", groupId = "sapphiron",
      groupName = "Sapphiron", npcId = 15989,
      voteCount = 12, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Naxxramas\0thaddius"] = {
      entryId = "Naxxramas", groupId = "thaddius",
      groupName = "Thaddius", npcId = 15928,
      voteCount = 9, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Naxxramas\0the_four_horsemen"] = {
      entryId = "Naxxramas", groupId = "the_four_horsemen",
      groupName = "The Four Horsemen", npcId = 15928,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Naxxramas\0tier_3_sets"] = {
      entryId = "Naxxramas", groupId = "tier_3_sets",
      groupName = "Tier-3-Sets", npcId = 15990,
      voteCount = 9, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Onyxia\0onyxia"] = {
      entryId = "Onyxia", groupId = "onyxia",
      groupName = "Onyxia", npcId = 10184,
      voteCount = 23, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Ragefire\0jergosh_the_invoker"] = {
      entryId = "Ragefire", groupId = "jergosh_the_invoker",
      groupName = "Jergosh the Invoker", npcId = 11518,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Ragefire\0taragaman_the_hungerer"] = {
      entryId = "Ragefire", groupId = "taragaman_the_hungerer",
      groupName = "Taragaman the Hungerer", npcId = 11520,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["RazorfenDowns\0amnennar_the_coldbringer"] = {
      entryId = "RazorfenDowns", groupId = "amnennar_the_coldbringer",
      groupName = "Amnennar the Coldbringer", npcId = 7358,
      voteCount = 5, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["RazorfenDowns\0glutton"] = {
      entryId = "RazorfenDowns", groupId = "glutton",
      groupName = "Glutton", npcId = 8567,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["RazorfenDowns\0lady_falther_ess"] = {
      entryId = "RazorfenDowns", groupId = "lady_falther_ess",
      groupName = "Lady Falther'ess", npcId = 14686,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["RazorfenDowns\0mordresh_fire_eye"] = {
      entryId = "RazorfenDowns", groupId = "mordresh_fire_eye",
      groupName = "Mordresh Fire Eye", npcId = 7357,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["RazorfenDowns\0plaguemaw_the_rotting"] = {
      entryId = "RazorfenDowns", groupId = "plaguemaw_the_rotting",
      groupName = "Plaguemaw the Rotting", npcId = 7356,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["RazorfenDowns\0ragglesnout"] = {
      entryId = "RazorfenDowns", groupId = "ragglesnout",
      groupName = "Ragglesnout", npcId = 7354,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["RazorfenDowns\0tuten_kash"] = {
      entryId = "RazorfenDowns", groupId = "tuten_kash",
      groupName = "Tuten'kash", npcId = 7355,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["RazorfenKraul\0agathelos_the_raging"] = {
      entryId = "RazorfenKraul", groupId = "agathelos_the_raging",
      groupName = "Agathelos the Raging", npcId = 4422,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 6691, chance = 40.0, sampleSize = 5, tier = "confirmed", provenance = "forever_observed" },
        { itemId = 6690, chance = 40.0, sampleSize = 5, tier = "confirmed", provenance = "forever_observed" },
        { itemId = 274160, chance = 20.0, sampleSize = 5, tier = "confirmed", provenance = "forever_observed" },
      },
    },
    ["RazorfenKraul\0aggem_thorncurse"] = {
      entryId = "RazorfenKraul", groupId = "aggem_thorncurse",
      groupName = "Aggem Thorncurse", npcId = 4424,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 6681, chance = 50.0, sampleSize = 2, tier = "verified", provenance = "forever_observed" },
        { itemId = 274159, chance = 50.0, sampleSize = 2, tier = "verified", provenance = "forever_observed" },
      },
    },
    ["RazorfenKraul\0blind_hunter"] = {
      entryId = "RazorfenKraul", groupId = "blind_hunter",
      groupName = "Blind Hunter", npcId = 4425,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 6697, chance = 100.0, sampleSize = 1, tier = "reported", provenance = "forever_observed" },
      },
    },
    ["RazorfenKraul\0charlga_razorflank"] = {
      entryId = "RazorfenKraul", groupId = "charlga_razorflank",
      groupName = "Charlga Razorflank", npcId = 4421,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 6693, chance = 20.0, sampleSize = 5, tier = "confirmed", provenance = "forever_observed" },
        { itemId = 6694, chance = 60.0, sampleSize = 5, tier = "confirmed", provenance = "forever_observed" },
        { itemId = 17008, chance = 40.0, sampleSize = 5, tier = "confirmed", provenance = "forever_observed" },
      },
    },
    ["RazorfenKraul\0death_speaker_jargba"] = {
      entryId = "RazorfenKraul", groupId = "death_speaker_jargba",
      groupName = "Death Speaker Jargba", npcId = 4428,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 2816, chance = 33.3333, sampleSize = 3, tier = "confirmed", provenance = "forever_observed" },
        { itemId = 6685, chance = 33.3333, sampleSize = 3, tier = "confirmed", provenance = "forever_observed" },
      },
    },
    ["RazorfenKraul\0earthcaller_halmgar"] = {
      entryId = "RazorfenKraul", groupId = "earthcaller_halmgar",
      groupName = "Earthcaller Halmgar", npcId = 4842,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 6689, chance = 100.0, sampleSize = 1, tier = "reported", provenance = "forever_observed" },
      },
    },
    ["RazorfenKraul\0overlord_ramtusk"] = {
      entryId = "RazorfenKraul", groupId = "overlord_ramtusk",
      groupName = "Overlord Ramtusk", npcId = 4420,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 6687, chance = 66.6667, sampleSize = 3, tier = "verified", provenance = "forever_observed" },
      },
    },
    ["RazorfenKraul\0razorfen_spearhide"] = {
      entryId = "RazorfenKraul", groupId = "razorfen_spearhide",
      groupName = "Razorfen Spearhide", npcId = 4438,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 6679, chance = 66.6667, sampleSize = 3, tier = "verified", provenance = "forever_observed" },
      },
    },
    ["ScarletMonasteryArmory\0herod"] = {
      entryId = "ScarletMonasteryArmory", groupId = "herod",
      groupName = "Herod", npcId = 3975,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 7717, chance = 100.0, sampleSize = 1, tier = "reported", provenance = "forever_observed" },
      },
    },
    ["ScarletMonasteryCathedral\0high_inquisitor_fairbanks"] = {
      entryId = "ScarletMonasteryCathedral", groupId = "high_inquisitor_fairbanks",
      groupName = "High Inquisitor Fairbanks", npcId = 4542,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["ScarletMonasteryCathedral\0high_inquisitor_whitemane"] = {
      entryId = "ScarletMonasteryCathedral", groupId = "high_inquisitor_whitemane",
      groupName = "High Inquisitor Whitemane", npcId = 3977,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["ScarletMonasteryCathedral\0scarlet_commander_mograine"] = {
      entryId = "ScarletMonasteryCathedral", groupId = "scarlet_commander_mograine",
      groupName = "Scarlet Commander Mograine", npcId = 3976,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["ScarletMonasteryGraveyard\0azshir_the_sleepless"] = {
      entryId = "ScarletMonasteryGraveyard", groupId = "azshir_the_sleepless",
      groupName = "Azshir the Sleepless", npcId = 6490,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 7731, chance = 100.0, sampleSize = 2, tier = "verified", provenance = "forever_observed" },
      },
    },
    ["ScarletMonasteryGraveyard\0bloodmage_thalnos"] = {
      entryId = "ScarletMonasteryGraveyard", groupId = "bloodmage_thalnos",
      groupName = "Bloodmage Thalnos", npcId = 4543,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 7685, chance = 75.0, sampleSize = 4, tier = "verified", provenance = "forever_observed" },
        { itemId = 7684, chance = 25.0, sampleSize = 4, tier = "verified", provenance = "forever_observed" },
      },
    },
    ["ScarletMonasteryGraveyard\0fallen_champion"] = {
      entryId = "ScarletMonasteryGraveyard", groupId = "fallen_champion",
      groupName = "Fallen Champion", npcId = 6488,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["ScarletMonasteryGraveyard\0interrogator_vishas"] = {
      entryId = "ScarletMonasteryGraveyard", groupId = "interrogator_vishas",
      groupName = "Interrogator Vishas", npcId = 3983,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 7682, chance = 25.0, sampleSize = 8, tier = "confirmed", provenance = "forever_observed" },
        { itemId = 7683, chance = 37.5, sampleSize = 8, tier = "confirmed", provenance = "forever_observed" },
        { itemId = 274290, chance = 37.5, sampleSize = 8, tier = "confirmed", provenance = "forever_observed" },
      },
    },
    ["ScarletMonasteryGraveyard\0ironspine"] = {
      entryId = "ScarletMonasteryGraveyard", groupId = "ironspine",
      groupName = "Ironspine", npcId = 6489,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 7688, chance = 100.0, sampleSize = 1, tier = "reported", provenance = "forever_observed" },
      },
    },
    ["ScarletMonasteryLibrary\0arcanist_doan"] = {
      entryId = "ScarletMonasteryLibrary", groupId = "arcanist_doan",
      groupName = "Arcanist Doan", npcId = 6487,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 274294, chance = 100.0, sampleSize = 2, tier = "reported", provenance = "forever_observed" },
      },
    },
    ["ScarletMonasteryLibrary\0houndmaster_loksey"] = {
      entryId = "ScarletMonasteryLibrary", groupId = "houndmaster_loksey",
      groupName = "Houndmaster Loksey", npcId = 3974,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Scholomance\0blood_steward_of_kirtonos"] = {
      entryId = "Scholomance", groupId = "blood_steward_of_kirtonos",
      groupName = "Blood Steward of Kirtonos", npcId = 10503,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Scholomance\0darkmaster_gandling"] = {
      entryId = "Scholomance", groupId = "darkmaster_gandling",
      groupName = "Darkmaster Gandling", npcId = 1853,
      voteCount = 21, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Scholomance\0death_knight_darkreaver"] = {
      entryId = "Scholomance", groupId = "death_knight_darkreaver",
      groupName = "Death Knight Darkreaver", npcId = 14516,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Scholomance\0doctor_theolen_krastinov"] = {
      entryId = "Scholomance", groupId = "doctor_theolen_krastinov",
      groupName = "Doctor Theolen Krastinov", npcId = 11261,
      voteCount = 29, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Scholomance\0instructor_malicia"] = {
      entryId = "Scholomance", groupId = "instructor_malicia",
      groupName = "Instructor Malicia", npcId = 10505,
      voteCount = 28, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Scholomance\0jandice_barov"] = {
      entryId = "Scholomance", groupId = "jandice_barov",
      groupName = "Jandice Barov", npcId = 10503,
      voteCount = 9, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Scholomance\0kirtonos_the_herald"] = {
      entryId = "Scholomance", groupId = "kirtonos_the_herald",
      groupName = "Kirtonos the Herald", npcId = 10506,
      voteCount = 9, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Scholomance\0kormok_tier_s_sets"] = {
      entryId = "Scholomance", groupId = "kormok_tier_s_sets",
      groupName = "Kormok \u2013 Tier-%s-Sets", npcId = 16118,
      voteCount = 5, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Scholomance\0lady_illucia_barov"] = {
      entryId = "Scholomance", groupId = "lady_illucia_barov",
      groupName = "Lady Illucia Barov", npcId = 10502,
      voteCount = 27, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Scholomance\0lord_alexei_barov"] = {
      entryId = "Scholomance", groupId = "lord_alexei_barov",
      groupName = "Lord Alexei Barov", npcId = 10504,
      voteCount = 28, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Scholomance\0lorekeeper_polkelt"] = {
      entryId = "Scholomance", groupId = "lorekeeper_polkelt",
      groupName = "Lorekeeper Polkelt", npcId = 10901,
      voteCount = 28, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Scholomance\0marduk_blackpool"] = {
      entryId = "Scholomance", groupId = "marduk_blackpool",
      groupName = "Marduk Blackpool", npcId = 10433,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Scholomance\0ras_frostwhisper"] = {
      entryId = "Scholomance", groupId = "ras_frostwhisper",
      groupName = "Ras Frostwhisper", npcId = 10508,
      voteCount = 14, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Scholomance\0rattlegore"] = {
      entryId = "Scholomance", groupId = "rattlegore",
      groupName = "Rattlegore", npcId = 11622,
      voteCount = 9, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Scholomance\0the_ravenian"] = {
      entryId = "Scholomance", groupId = "the_ravenian",
      groupName = "The Ravenian", npcId = 10507,
      voteCount = 28, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Scholomance\0vectus"] = {
      entryId = "Scholomance", groupId = "vectus",
      groupName = "Vectus", npcId = 10432,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["ShadowfangKeep\0archmage_arugal"] = {
      entryId = "ShadowfangKeep", groupId = "archmage_arugal",
      groupName = "Archmage Arugal", npcId = 4275,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["ShadowfangKeep\0arugal_s_voidwalker"] = {
      entryId = "ShadowfangKeep", groupId = "arugal_s_voidwalker",
      groupName = "Arugal's Voidwalker", npcId = 4627,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["ShadowfangKeep\0baron_silverlaine"] = {
      entryId = "ShadowfangKeep", groupId = "baron_silverlaine",
      groupName = "Baron Silverlaine", npcId = 3887,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 6323, chance = 100.0, sampleSize = 1, tier = "reported", provenance = "forever_observed" },
      },
    },
    ["ShadowfangKeep\0commander_springvale"] = {
      entryId = "ShadowfangKeep", groupId = "commander_springvale",
      groupName = "Commander Springvale", npcId = 4278,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 3191, chance = 100.0, sampleSize = 1, tier = "reported", provenance = "forever_observed" },
      },
    },
    ["ShadowfangKeep\0deathsworn_captain"] = {
      entryId = "ShadowfangKeep", groupId = "deathsworn_captain",
      groupName = "Deathsworn Captain", npcId = 3872,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["ShadowfangKeep\0fel_steed_shadow_charger"] = {
      entryId = "ShadowfangKeep", groupId = "fel_steed_shadow_charger",
      groupName = "Fel Steed / Shadow Charger", npcId = 3865,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["ShadowfangKeep\0fenrus_the_devourer"] = {
      entryId = "ShadowfangKeep", groupId = "fenrus_the_devourer",
      groupName = "Fenrus the Devourer", npcId = 4274,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["ShadowfangKeep\0odo_the_blindwatcher"] = {
      entryId = "ShadowfangKeep", groupId = "odo_the_blindwatcher",
      groupName = "Odo the Blindwatcher", npcId = 4279,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["ShadowfangKeep\0razorclaw_the_butcher"] = {
      entryId = "ShadowfangKeep", groupId = "razorclaw_the_butcher",
      groupName = "Razorclaw the Butcher", npcId = 3886,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 1292, chance = 100.0, sampleSize = 1, tier = "reported", provenance = "forever_observed" },
      },
    },
    ["ShadowfangKeep\0rethilgore"] = {
      entryId = "ShadowfangKeep", groupId = "rethilgore",
      groupName = "Rethilgore", npcId = 3914,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 273456, chance = 100.0, sampleSize = 1, tier = "reported", provenance = "forever_observed" },
      },
    },
    ["ShadowfangKeep\0sever"] = {
      entryId = "ShadowfangKeep", groupId = "sever",
      groupName = "Sever", npcId = 14682,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["ShadowfangKeep\0wolf_master_nandos"] = {
      entryId = "ShadowfangKeep", groupId = "wolf_master_nandos",
      groupName = "Wolf Master Nandos", npcId = 3927,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Stratholme\0archivist_galford"] = {
      entryId = "Stratholme", groupId = "archivist_galford",
      groupName = "Archivist Galford", npcId = 10811,
      voteCount = 7, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Stratholme\0balnazzar"] = {
      entryId = "Stratholme", groupId = "balnazzar",
      groupName = "Balnazzar", npcId = 10812,
      voteCount = 15, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Stratholme\0balzaphon"] = {
      entryId = "Stratholme", groupId = "balzaphon",
      groupName = "Balzaphon", npcId = 14684,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Stratholme\0baron_rivendare"] = {
      entryId = "Stratholme", groupId = "baron_rivendare",
      groupName = "Baron Rivendare", npcId = 10440,
      voteCount = 22, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Stratholme\0baroness_anastari"] = {
      entryId = "Stratholme", groupId = "baroness_anastari",
      groupName = "Baroness Anastari", npcId = 10436,
      voteCount = 10, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Stratholme\0black_guard_swordsmith"] = {
      entryId = "Stratholme", groupId = "black_guard_swordsmith",
      groupName = "Black Guard Swordsmith", npcId = 11121,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Stratholme\0cannon_master_willey"] = {
      entryId = "Stratholme", groupId = "cannon_master_willey",
      groupName = "Cannon Master Willey", npcId = 10997,
      voteCount = 12, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Stratholme\0crimson_hammersmith"] = {
      entryId = "Stratholme", groupId = "crimson_hammersmith",
      groupName = "Crimson Hammersmith", npcId = 11120,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Stratholme\0hearthsinger_forresten"] = {
      entryId = "Stratholme", groupId = "hearthsinger_forresten",
      groupName = "Hearthsinger Forresten", npcId = 10558,
      voteCount = 5, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Stratholme\0magistrate_barthilas"] = {
      entryId = "Stratholme", groupId = "magistrate_barthilas",
      groupName = "Magistrate Barthilas", npcId = 10435,
      voteCount = 7, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Stratholme\0maleki_the_pallid"] = {
      entryId = "Stratholme", groupId = "maleki_the_pallid",
      groupName = "Maleki the Pallid", npcId = 10438,
      voteCount = 11, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Stratholme\0malor_the_zealous"] = {
      entryId = "Stratholme", groupId = "malor_the_zealous",
      groupName = "Malor the Zealous", npcId = 11032,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Stratholme\0nerub_enkan"] = {
      entryId = "Stratholme", groupId = "nerub_enkan",
      groupName = "Nerub'enkan", npcId = 10437,
      voteCount = 10, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Stratholme\0postmaster_malown"] = {
      entryId = "Stratholme", groupId = "postmaster_malown",
      groupName = "Postmaster Malown", npcId = 11143,
      voteCount = 6, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Stratholme\0ramstein_the_gorger"] = {
      entryId = "Stratholme", groupId = "ramstein_the_gorger",
      groupName = "Ramstein the Gorger", npcId = 10439,
      voteCount = 7, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Stratholme\0skul"] = {
      entryId = "Stratholme", groupId = "skul",
      groupName = "Skul", npcId = 10393,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Stratholme\0sothos_and_jarien_s_heirlooms_tier_s_set"] = {
      entryId = "Stratholme", groupId = "sothos_and_jarien_s_heirlooms_tier_s_set",
      groupName = "Sothos and Jarien's Heirlooms \u2013 Tier-%s-Sets", npcId = 10812,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Stratholme\0stonespine"] = {
      entryId = "Stratholme", groupId = "stonespine",
      groupName = "Stonespine", npcId = 10809,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Stratholme\0stratholme_courier"] = {
      entryId = "Stratholme", groupId = "stratholme_courier",
      groupName = "Stratholme Courier", npcId = 11082,
      voteCount = 6, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Stratholme\0the_unforgiven"] = {
      entryId = "Stratholme", groupId = "the_unforgiven",
      groupName = "The Unforgiven", npcId = 10516,
      voteCount = 5, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Stratholme\0timmy_the_cruel"] = {
      entryId = "Stratholme", groupId = "timmy_the_cruel",
      groupName = "Timmy the Cruel", npcId = 10808,
      voteCount = 5, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheDeadmines\0captain_greenskin"] = {
      entryId = "TheDeadmines", groupId = "captain_greenskin",
      groupName = "Captain Greenskin", npcId = 647,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheDeadmines\0cookie"] = {
      entryId = "TheDeadmines", groupId = "cookie",
      groupName = "Cookie", npcId = 645,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheDeadmines\0edwin_vancleef"] = {
      entryId = "TheDeadmines", groupId = "edwin_vancleef",
      groupName = "Edwin VanCleef", npcId = 639,
      voteCount = 5, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheDeadmines\0gilnid"] = {
      entryId = "TheDeadmines", groupId = "gilnid",
      groupName = "Gilnid", npcId = 1763,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheDeadmines\0miner_johnson"] = {
      entryId = "TheDeadmines", groupId = "miner_johnson",
      groupName = "Miner Johnson", npcId = 3586,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheDeadmines\0mr_smite"] = {
      entryId = "TheDeadmines", groupId = "mr_smite",
      groupName = "Mr. Smite", npcId = 646,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheDeadmines\0rhahk_zor"] = {
      entryId = "TheDeadmines", groupId = "rhahk_zor",
      groupName = "Rhahk'Zor", npcId = 644,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheDeadmines\0sneed"] = {
      entryId = "TheDeadmines", groupId = "sneed",
      groupName = "Sneed", npcId = 643,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheDeadmines\0sneed_s_shredder"] = {
      entryId = "TheDeadmines", groupId = "sneed_s_shredder",
      groupName = "Sneed's Shredder", npcId = 642,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheRuinsOfLordaeron\0lordaeron_captain"] = {
      entryId = "TheRuinsOfLordaeron", groupId = "lordaeron_captain",
      groupName = "Lordaeron Captain", npcId = 3872,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheRuinsofAhnQiraj\0ayamiss_the_hunter"] = {
      entryId = "TheRuinsofAhnQiraj", groupId = "ayamiss_the_hunter",
      groupName = "Ayamiss the Hunter", npcId = 15369,
      voteCount = 14, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheRuinsofAhnQiraj\0buru_the_gorger"] = {
      entryId = "TheRuinsofAhnQiraj", groupId = "buru_the_gorger",
      groupName = "Buru the Gorger", npcId = 15370,
      voteCount = 11, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheRuinsofAhnQiraj\0general_rajaxx"] = {
      entryId = "TheRuinsofAhnQiraj", groupId = "general_rajaxx",
      groupName = "General Rajaxx", npcId = 15341,
      voteCount = 10, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheRuinsofAhnQiraj\0kurinnaxx"] = {
      entryId = "TheRuinsofAhnQiraj", groupId = "kurinnaxx",
      groupName = "Kurinnaxx", npcId = 15348,
      voteCount = 10, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheRuinsofAhnQiraj\0moam"] = {
      entryId = "TheRuinsofAhnQiraj", groupId = "moam",
      groupName = "Moam", npcId = 15340,
      voteCount = 18, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheRuinsofAhnQiraj\0ossirian_the_unscarred"] = {
      entryId = "TheRuinsofAhnQiraj", groupId = "ossirian_the_unscarred",
      groupName = "Ossirian the Unscarred", npcId = 15339,
      voteCount = 16, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheStockade\0bruegal_ironknuckle"] = {
      entryId = "TheStockade", groupId = "bruegal_ironknuckle",
      groupName = "Bruegal Ironknuckle", npcId = 1720,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheStockade\0kam_deepfury"] = {
      entryId = "TheStockade", groupId = "kam_deepfury",
      groupName = "Kam Deepfury", npcId = 1666,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheTempleOfAtal'Hakkar\0atal_alarion"] = {
      entryId = "TheTempleOfAtal'Hakkar", groupId = "atal_alarion",
      groupName = "Atal'alarion", npcId = 8580,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheTempleOfAtal'Hakkar\0avatar_of_hakkar"] = {
      entryId = "TheTempleOfAtal'Hakkar", groupId = "avatar_of_hakkar",
      groupName = "Avatar of Hakkar", npcId = 8443,
      voteCount = 6, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheTempleOfAtal'Hakkar\0balcony_minibosses"] = {
      entryId = "TheTempleOfAtal'Hakkar", groupId = "balcony_minibosses",
      groupName = "Balcony Minibosses", npcId = 5716,
      voteCount = 9, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheTempleOfAtal'Hakkar\0dreamscythe"] = {
      entryId = "TheTempleOfAtal'Hakkar", groupId = "dreamscythe",
      groupName = "Dreamscythe", npcId = 5719,
      voteCount = 8, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheTempleOfAtal'Hakkar\0hazzas"] = {
      entryId = "TheTempleOfAtal'Hakkar", groupId = "hazzas",
      groupName = "Hazzas", npcId = 5719,
      voteCount = 8, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheTempleOfAtal'Hakkar\0jammal_an_the_prophet"] = {
      entryId = "TheTempleOfAtal'Hakkar", groupId = "jammal_an_the_prophet",
      groupName = "Jammal'an the Prophet", npcId = 5710,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheTempleOfAtal'Hakkar\0morphaz"] = {
      entryId = "TheTempleOfAtal'Hakkar", groupId = "morphaz",
      groupName = "Morphaz", npcId = 5719,
      voteCount = 8, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheTempleOfAtal'Hakkar\0ogom_the_wretched"] = {
      entryId = "TheTempleOfAtal'Hakkar", groupId = "ogom_the_wretched",
      groupName = "Ogom the Wretched", npcId = 5711,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheTempleOfAtal'Hakkar\0shade_of_eranikus"] = {
      entryId = "TheTempleOfAtal'Hakkar", groupId = "shade_of_eranikus",
      groupName = "Shade of Eranikus", npcId = 5709,
      voteCount = 8, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheTempleOfAtal'Hakkar\0spawn_of_hakkar"] = {
      entryId = "TheTempleOfAtal'Hakkar", groupId = "spawn_of_hakkar",
      groupName = "Spawn of Hakkar", npcId = 5708,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheTempleOfAtal'Hakkar\0weaver"] = {
      entryId = "TheTempleOfAtal'Hakkar", groupId = "weaver",
      groupName = "Weaver", npcId = 5719,
      voteCount = 8, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheTempleofAhnQiraj\0battleguard_sartura"] = {
      entryId = "TheTempleofAhnQiraj", groupId = "battleguard_sartura",
      groupName = "Battleguard Sartura", npcId = 15516,
      voteCount = 15, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheTempleofAhnQiraj\0bug_trio"] = {
      entryId = "TheTempleofAhnQiraj", groupId = "bug_trio",
      groupName = "Bug Trio", npcId = 15543,
      voteCount = 21, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheTempleofAhnQiraj\0c_thun"] = {
      entryId = "TheTempleofAhnQiraj", groupId = "c_thun",
      groupName = "C'Thun", npcId = 15727,
      voteCount = 16, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheTempleofAhnQiraj\0fankriss_the_unyielding"] = {
      entryId = "TheTempleofAhnQiraj", groupId = "fankriss_the_unyielding",
      groupName = "Fankriss the Unyielding", npcId = 15510,
      voteCount = 15, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheTempleofAhnQiraj\0ouro"] = {
      entryId = "TheTempleofAhnQiraj", groupId = "ouro",
      groupName = "Ouro", npcId = 15517,
      voteCount = 10, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheTempleofAhnQiraj\0princess_huhuran"] = {
      entryId = "TheTempleofAhnQiraj", groupId = "princess_huhuran",
      groupName = "Princess Huhuran", npcId = 15509,
      voteCount = 10, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheTempleofAhnQiraj\0the_prophet_skeram"] = {
      entryId = "TheTempleofAhnQiraj", groupId = "the_prophet_skeram",
      groupName = "The Prophet Skeram", npcId = 15263,
      voteCount = 14, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheTempleofAhnQiraj\0twin_emperors"] = {
      entryId = "TheTempleofAhnQiraj", groupId = "twin_emperors",
      groupName = "Twin Emperors", npcId = 15275,
      voteCount = 17, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["TheTempleofAhnQiraj\0viscidus"] = {
      entryId = "TheTempleofAhnQiraj", groupId = "viscidus",
      groupName = "Viscidus", npcId = 15299,
      voteCount = 10, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Uldaman\0ancient_stone_keeper"] = {
      entryId = "Uldaman", groupId = "ancient_stone_keeper",
      groupName = "Ancient Stone Keeper", npcId = 7206,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Uldaman\0archaedas"] = {
      entryId = "Uldaman", groupId = "archaedas",
      groupName = "Archaedas", npcId = 2748,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Uldaman\0baelog"] = {
      entryId = "Uldaman", groupId = "baelog",
      groupName = "Baelog", npcId = 6906,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Uldaman\0galgann_firehammer"] = {
      entryId = "Uldaman", groupId = "galgann_firehammer",
      groupName = "Galgann Firehammer", npcId = 7291,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Uldaman\0grimlok"] = {
      entryId = "Uldaman", groupId = "grimlok",
      groupName = "Grimlok", npcId = 4854,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Uldaman\0ironaya"] = {
      entryId = "Uldaman", groupId = "ironaya",
      groupName = "Ironaya", npcId = 7228,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Uldaman\0olaf"] = {
      entryId = "Uldaman", groupId = "olaf",
      groupName = "Olaf", npcId = 6908,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Uldaman\0revelosh"] = {
      entryId = "Uldaman", groupId = "revelosh",
      groupName = "Revelosh", npcId = 6910,
      voteCount = 5, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Uldaman\0uld_eric"] = {
      entryId = "Uldaman", groupId = "uld_eric",
      groupName = "Uld Eric", npcId = 6907,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["UpperBlackrockSpire\0general_drakkisath"] = {
      entryId = "UpperBlackrockSpire", groupId = "general_drakkisath",
      groupName = "General Drakkisath", npcId = 10363,
      voteCount = 20, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["UpperBlackrockSpire\0goraluk_anvilcrack"] = {
      entryId = "UpperBlackrockSpire", groupId = "goraluk_anvilcrack",
      groupName = "Goraluk Anvilcrack ", npcId = 10899,
      voteCount = 7, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["UpperBlackrockSpire\0gyth"] = {
      entryId = "UpperBlackrockSpire", groupId = "gyth",
      groupName = "Gyth", npcId = 10339,
      voteCount = 7, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["UpperBlackrockSpire\0jed_runewatcher"] = {
      entryId = "UpperBlackrockSpire", groupId = "jed_runewatcher",
      groupName = "Jed Runewatcher", npcId = 10509,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["UpperBlackrockSpire\0lord_valthalak_tier_s_sets"] = {
      entryId = "UpperBlackrockSpire", groupId = "lord_valthalak_tier_s_sets",
      groupName = "Lord Valthalak \u2013 Tier-%s-Sets", npcId = 16042,
      voteCount = 8, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["UpperBlackrockSpire\0pyroguard_emberseer"] = {
      entryId = "UpperBlackrockSpire", groupId = "pyroguard_emberseer",
      groupName = "Pyroguard Emberseer", npcId = 9816,
      voteCount = 6, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["UpperBlackrockSpire\0solakar_flamewreath"] = {
      entryId = "UpperBlackrockSpire", groupId = "solakar_flamewreath",
      groupName = "Solakar Flamewreath", npcId = 10264,
      voteCount = 6, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["UpperBlackrockSpire\0the_beast"] = {
      entryId = "UpperBlackrockSpire", groupId = "the_beast",
      groupName = "The Beast", npcId = 10430,
      voteCount = 12, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["UpperBlackrockSpire\0warchief_rend_blackhand"] = {
      entryId = "UpperBlackrockSpire", groupId = "warchief_rend_blackhand",
      groupName = "Warchief Rend Blackhand", npcId = 10429,
      voteCount = 13, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["WailingCaverns\0deviate_faerie_dragon"] = {
      entryId = "WailingCaverns", groupId = "deviate_faerie_dragon",
      groupName = "Deviate Faerie Dragon", npcId = 5912,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["WailingCaverns\0kresh"] = {
      entryId = "WailingCaverns", groupId = "kresh",
      groupName = "Kresh", npcId = 3653,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["WailingCaverns\0lady_anacondra"] = {
      entryId = "WailingCaverns", groupId = "lady_anacondra",
      groupName = "Lady Anacondra", npcId = 3671,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["WailingCaverns\0lord_cobrahn"] = {
      entryId = "WailingCaverns", groupId = "lord_cobrahn",
      groupName = "Lord Cobrahn", npcId = 3669,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 10410, chance = 100.0, sampleSize = 1, tier = "reported", provenance = "forever_observed" },
      },
    },
    ["WailingCaverns\0lord_pythas"] = {
      entryId = "WailingCaverns", groupId = "lord_pythas",
      groupName = "Lord Pythas", npcId = 3670,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["WailingCaverns\0lord_serpentis"] = {
      entryId = "WailingCaverns", groupId = "lord_serpentis",
      groupName = "Lord Serpentis", npcId = 3673,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 10411, chance = 100.0, sampleSize = 1, tier = "reported", provenance = "forever_observed" },
      },
    },
    ["WailingCaverns\0mutanus_the_devourer"] = {
      entryId = "WailingCaverns", groupId = "mutanus_the_devourer",
      groupName = "Mutanus the Devourer", npcId = 3654,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 6461, chance = 100.0, sampleSize = 1, tier = "reported", provenance = "forever_observed" },
        { itemId = 10441, chance = 100.0, sampleSize = 1, tier = "reported", provenance = "forever_observed" },
      },
    },
    ["WailingCaverns\0skum"] = {
      entryId = "WailingCaverns", groupId = "skum",
      groupName = "Skum", npcId = 3674,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["WailingCaverns\0verdan_the_everliving"] = {
      entryId = "WailingCaverns", groupId = "verdan_the_everliving",
      groupName = "Verdan the Everliving", npcId = 5775,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
        { itemId = 6631, chance = 100.0, sampleSize = 1, tier = "reported", provenance = "forever_observed" },
      },
    },
    ["Zul'Farrak\0antu_sul"] = {
      entryId = "Zul'Farrak", groupId = "antu_sul",
      groupName = "Antu'sul", npcId = 8127,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Farrak\0chief_ukorz_sandscalp"] = {
      entryId = "Zul'Farrak", groupId = "chief_ukorz_sandscalp",
      groupName = "Chief Ukorz Sandscalp", npcId = 7267,
      voteCount = 5, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Farrak\0dustwraith"] = {
      entryId = "Zul'Farrak", groupId = "dustwraith",
      groupName = "Dustwraith", npcId = 10081,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Farrak\0gahz_rilla"] = {
      entryId = "Zul'Farrak", groupId = "gahz_rilla",
      groupName = "Gahz'rilla", npcId = 7273,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Farrak\0hydromancer_velratha"] = {
      entryId = "Zul'Farrak", groupId = "hydromancer_velratha",
      groupName = "Hydromancer Velratha", npcId = 7795,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Farrak\0nekrum_gutchewer"] = {
      entryId = "Zul'Farrak", groupId = "nekrum_gutchewer",
      groupName = "Nekrum Gutchewer", npcId = 7796,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Farrak\0sandarr_dunereaver"] = {
      entryId = "Zul'Farrak", groupId = "sandarr_dunereaver",
      groupName = "Sandarr Dunereaver", npcId = 10080,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Farrak\0sandfury_executioner"] = {
      entryId = "Zul'Farrak", groupId = "sandfury_executioner",
      groupName = "Sandfury Executioner", npcId = 7274,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Farrak\0sergeant_bly"] = {
      entryId = "Zul'Farrak", groupId = "sergeant_bly",
      groupName = "Sergeant Bly", npcId = 7604,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Farrak\0shadowpriest_sezz_ziz"] = {
      entryId = "Zul'Farrak", groupId = "shadowpriest_sezz_ziz",
      groupName = "Shadowpriest Sezz'ziz", npcId = 7275,
      voteCount = 4, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Farrak\0theka_the_martyr"] = {
      entryId = "Zul'Farrak", groupId = "theka_the_martyr",
      groupName = "Theka the Martyr", npcId = 7272,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Farrak\0witch_doctor_zum_rah"] = {
      entryId = "Zul'Farrak", groupId = "witch_doctor_zum_rah",
      groupName = "Witch Doctor Zum'rah", npcId = 7271,
      voteCount = 2, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Farrak\0zerillis"] = {
      entryId = "Zul'Farrak", groupId = "zerillis",
      groupName = "Zerillis", npcId = 10082,
      voteCount = 1, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Gurub\0bloodlord_mandokir"] = {
      entryId = "Zul'Gurub", groupId = "bloodlord_mandokir",
      groupName = "Bloodlord Mandokir", npcId = 11382,
      voteCount = 23, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Gurub\0gahz_ranka"] = {
      entryId = "Zul'Gurub", groupId = "gahz_ranka",
      groupName = "Gahz'ranka", npcId = 15114,
      voteCount = 5, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Gurub\0gri_lek"] = {
      entryId = "Zul'Gurub", groupId = "gri_lek",
      groupName = "Gri'lek", npcId = 15082,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Gurub\0hakkar"] = {
      entryId = "Zul'Gurub", groupId = "hakkar",
      groupName = "Hakkar", npcId = 14834,
      voteCount = 14, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Gurub\0hazza_rah"] = {
      entryId = "Zul'Gurub", groupId = "hazza_rah",
      groupName = "Hazza'rah", npcId = 15083,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Gurub\0high_priest_thekal"] = {
      entryId = "Zul'Gurub", groupId = "high_priest_thekal",
      groupName = "High Priest Thekal", npcId = 14509,
      voteCount = 17, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Gurub\0high_priest_venoxis"] = {
      entryId = "Zul'Gurub", groupId = "high_priest_venoxis",
      groupName = "High Priest Venoxis", npcId = 14507,
      voteCount = 15, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Gurub\0high_priestess_arlokk"] = {
      entryId = "Zul'Gurub", groupId = "high_priestess_arlokk",
      groupName = "High Priestess Arlokk", npcId = 14515,
      voteCount = 15, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Gurub\0high_priestess_jeklik"] = {
      entryId = "Zul'Gurub", groupId = "high_priestess_jeklik",
      groupName = "High Priestess Jeklik", npcId = 14517,
      voteCount = 16, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Gurub\0high_priestess_mar_li"] = {
      entryId = "Zul'Gurub", groupId = "high_priestess_mar_li",
      groupName = "High Priestess Mar'li", npcId = 14510,
      voteCount = 15, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Gurub\0jin_do_the_hexxer"] = {
      entryId = "Zul'Gurub", groupId = "jin_do_the_hexxer",
      groupName = "Jin'do the Hexxer", npcId = 11380,
      voteCount = 22, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Gurub\0renataki"] = {
      entryId = "Zul'Gurub", groupId = "renataki",
      groupName = "Renataki", npcId = 15084,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
    ["Zul'Gurub\0wushoolay"] = {
      entryId = "Zul'Gurub", groupId = "wushoolay",
      groupName = "Wushoolay", npcId = 15085,
      voteCount = 3, provenance = "classic_reference", source = "droprates_vote",
      evidence = "majority DropRates npc among group items",
      itemChances = {
      },
    },
  },
}
