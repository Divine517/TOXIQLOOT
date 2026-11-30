--[[ TOXIQLOOT CraftableSets_v1 – herstellbare Sets (eine Datenbasis, zwei Nav-Einstiege).
  Classic: Item-IDs nur wenn Spell in ProfessionDB; Forever: Spell-IDs aus Craft-Lua + Forever-DB.
  Generiert: tools/_build_craftable_sets_v1.py – keine erfundenen Spell-/Item-IDs.
]]
local _, ns = ...
ns.CraftableSets = ns.CraftableSets or {}
ns.CraftableSets.version = 1
local S = {}
ns.CraftableSets.sets = S

-- Teufelssaurier (classic)
S[1] = {
  id = "devilsaur_p3",
  baseId = "devilsaur",
  name = "Teufelssaurier",
  armor = "leather",
  profId = 3,
  source = "classic",
  pieces = {
    { spellId = 19097, itemId = 15062, prof = 3 },
    { spellId = 19084, itemId = 15063, prof = 3 },
  },
}

-- Schwarze Drachenschuppe (classic)
S[2] = {
  id = "black_dragonscale_p3",
  baseId = "black_dragonscale",
  name = "Schwarze Drachenschuppe",
  armor = "mail",
  profId = 3,
  source = "classic",
  pieces = {
    { spellId = 19085, itemId = 15050, prof = 3 },
    { spellId = 19094, itemId = 15051, prof = 3 },
    { spellId = 19107, itemId = 15052, prof = 3 },
  },
}

-- Blaue Drachenschuppe (classic)
S[3] = {
  id = "blue_dragonscale_p3",
  baseId = "blue_dragonscale",
  name = "Blaue Drachenschuppe",
  armor = "mail",
  profId = 3,
  source = "classic",
  pieces = {
    { spellId = 19077, itemId = 15048, prof = 3 },
    { spellId = 19089, itemId = 15049, prof = 3 },
    { spellId = 24654, itemId = 20295, prof = 3 },
  },
}

-- Grüne Drachenschuppe (classic)
S[4] = {
  id = "green_dragonscale_p3",
  baseId = "green_dragonscale",
  name = "Grüne Drachenschuppe",
  armor = "mail",
  profId = 3,
  source = "classic",
  pieces = {
    { spellId = 19050, itemId = 15045, prof = 3 },
    { spellId = 19060, itemId = 15046, prof = 3 },
    { spellId = 24655, itemId = 20296, prof = 3 },
  },
}

-- Rote Drachenschuppe (classic)
S[5] = {
  id = "red_dragonscale_p3",
  baseId = "red_dragonscale",
  name = "Rote Drachenschuppe",
  armor = "mail",
  profId = 3,
  source = "classic",
  pieces = {
    { spellId = 19054, itemId = 15047, prof = 3 },
  },
}

-- Vulkanisch (classic)
S[6] = {
  id = "volcanic_p3",
  baseId = "volcanic",
  name = "Vulkanisch",
  armor = "leather",
  profId = 3,
  source = "classic",
  pieces = {
    { spellId = 19076, itemId = 15053, prof = 3 },
    { spellId = 19059, itemId = 15054, prof = 3 },
    { spellId = 19101, itemId = 15055, prof = 3 },
  },
}

-- Eisenfeder (classic)
S[7] = {
  id = "ironfeather_p3",
  baseId = "ironfeather",
  name = "Eisenfeder",
  armor = "leather",
  profId = 3,
  source = "classic",
  pieces = {
    { spellId = 19086, itemId = 15066, prof = 3 },
    { spellId = 19062, itemId = 15067, prof = 3 },
  },
}

-- Sturmschleier (classic)
S[8] = {
  id = "stormshroud_p3",
  baseId = "stormshroud",
  name = "Sturmschleier",
  armor = "leather",
  profId = 3,
  source = "classic",
  pieces = {
    { spellId = 19079, itemId = 15056, prof = 3 },
    { spellId = 19067, itemId = 15057, prof = 3 },
    { spellId = 19090, itemId = 15058, prof = 3 },
    { spellId = 26279, itemId = 21278, prof = 3 },
  },
}

-- Lebendig (classic)
S[9] = {
  id = "living_p3",
  baseId = "living",
  name = "Lebendig",
  armor = "leather",
  profId = 3,
  source = "classic",
  pieces = {
    { spellId = 19095, itemId = 15059, prof = 3 },
    { spellId = 19078, itemId = 15060, prof = 3 },
    { spellId = 19061, itemId = 15061, prof = 3 },
  },
}

-- Schimären (classic)
S[10] = {
  id = "chimeric_p3",
  baseId = "chimeric",
  name = "Schimären",
  armor = "leather",
  profId = 3,
  source = "classic",
  pieces = {
    { spellId = 19053, itemId = 15074, prof = 3 },
    { spellId = 19081, itemId = 15075, prof = 3 },
    { spellId = 19051, itemId = 15076, prof = 3 },
  },
}

-- Schildkrötenschuppe (classic)
S[11] = {
  id = "turtle_scale_p3",
  baseId = "turtle_scale",
  name = "Schildkrötenschuppe",
  armor = "mail",
  profId = 3,
  source = "classic",
  pieces = {
    { spellId = 10511, itemId = 8189, prof = 3 },
    { spellId = 10552, itemId = 8191, prof = 3 },
    { spellId = 10516, itemId = 8192, prof = 3 },
    { spellId = 10548, itemId = 8193, prof = 3 },
    { spellId = 10558, itemId = 8197, prof = 3 },
    { spellId = 10518, itemId = 8198, prof = 3 },
  },
}

-- Imperiale Platte (classic)
S[12] = {
  id = "imperial_plate_p2",
  baseId = "imperial_plate",
  name = "Imperiale Platte",
  armor = "plate",
  profId = 2,
  source = "classic",
  pieces = {
    { spellId = 16663, itemId = 12422, prof = 2 },
    { spellId = 16647, itemId = 12424, prof = 2 },
    { spellId = 16649, itemId = 12425, prof = 2 },
    { spellId = 16657, itemId = 12426, prof = 2 },
    { spellId = 16658, itemId = 12427, prof = 2 },
    { spellId = 16646, itemId = 12428, prof = 2 },
    { spellId = 16730, itemId = 12429, prof = 2 },
  },
}

-- Dunkeleisen-Rüstung (classic)
S[13] = {
  id = "dark_iron_armor_p2",
  baseId = "dark_iron_armor",
  name = "Dunkeleisen-Rüstung",
  armor = "plate",
  profId = 2,
  source = "classic",
  pieces = {
    { spellId = 23637, itemId = 19164, prof = 2 },
    { spellId = 23636, itemId = 19148, prof = 2 },
    { spellId = 23638, itemId = 19166, prof = 2 },
    { spellId = 23639, itemId = 19167, prof = 2 },
  },
}

-- Blutreben (classic)
S[14] = {
  id = "bloodvine_p8",
  baseId = "bloodvine",
  name = "Blutreben",
  armor = "cloth",
  profId = 8,
  source = "classic",
  pieces = {
    { spellId = 24091, itemId = 19682, prof = 8 },
    { spellId = 24092, itemId = 19683, prof = 8 },
    { spellId = 24093, itemId = 19684, prof = 8 },
  },
}

-- Teufelsstoff (classic)
S[15] = {
  id = "felcloth_p8",
  baseId = "felcloth",
  name = "Teufelsstoff",
  armor = "cloth",
  profId = 8,
  source = "classic",
  pieces = {
    { spellId = 18451, itemId = 14106, prof = 8 },
    { spellId = 18419, itemId = 14107, prof = 8 },
    { spellId = 18437, itemId = 14108, prof = 8 },
    { spellId = 18442, itemId = 14111, prof = 8 },
    { spellId = 18453, itemId = 14112, prof = 8 },
  },
}

-- Bluttiger (classic)
S[16] = {
  id = "blood_tiger_p3",
  baseId = "blood_tiger",
  name = "Bluttiger",
  armor = "leather",
  profId = 3,
  source = "classic",
  pieces = {
    { spellId = 24124, itemId = 19688, prof = 3 },
    { spellId = 24125, itemId = 19689, prof = 3 },
  },
}

-- Urzeitliche Fledermaushaut (classic)
S[17] = {
  id = "primal_batskin_p3",
  baseId = "primal_batskin",
  name = "Urzeitliche Fledermaushaut",
  armor = "leather",
  profId = 3,
  source = "classic",
  pieces = {
    { spellId = 24121, itemId = 19685, prof = 3 },
    { spellId = 24122, itemId = 19686, prof = 3 },
    { spellId = 24123, itemId = 19687, prof = 3 },
  },
}

-- Holzschlundfeste (classic)
S[18] = {
  id = "timbermaw_p3",
  baseId = "timbermaw",
  name = "Holzschlundfeste",
  armor = "misc",
  profId = 3,
  source = "classic",
  pieces = {
    { spellId = 23703, itemId = 19044, prof = 3 },
    { spellId = 23704, itemId = 19049, prof = 3 },
    { spellId = 23663, itemId = 19050, prof = 8 },
  },
}

-- Schwerer Skorpid (classic)
S[19] = {
  id = "heavy_scorpid_p3",
  baseId = "heavy_scorpid",
  name = "Schwerer Skorpid",
  armor = "mail",
  profId = 3,
  source = "classic",
  pieces = {
    { spellId = 19070, itemId = 15082, prof = 3 },
    { spellId = 19049, itemId = 15083, prof = 3 },
    { spellId = 19052, itemId = 15084, prof = 3 },
    { spellId = 19098, itemId = 15085, prof = 3 },
    { spellId = 19071, itemId = 15086, prof = 3 },
    { spellId = 19083, itemId = 15087, prof = 3 },
    { spellId = 19092, itemId = 15088, prof = 3 },
  },
}

-- Forever-Akolyten-Set (forever)
S[20] = {
  id = "forever_acolyte_s_set_p2",
  baseId = "forever_acolyte_s_set",
  name = "Forever-Akolyten-Set",
  armor = "plate",
  profId = 2,
  source = "forever",
  pieces = {
    { spellId = 1252265, itemId = 250516, prof = 2 },
    { spellId = 1252240, itemId = 250491, prof = 2 },
    { spellId = 1252260, itemId = 250511, prof = 2 },
    { spellId = 1252255, itemId = 250506, prof = 2 },
    { spellId = 1252245, itemId = 250496, prof = 2 },
    { spellId = 1252280, itemId = 250531, prof = 2 },
    { spellId = 1252270, itemId = 250521, prof = 2 },
    { spellId = 1252250, itemId = 250501, prof = 2 },
    { spellId = 1252275, itemId = 250526, prof = 2 },
  },
}

-- Forever-Kreuzfahrer-Set (forever)
S[21] = {
  id = "forever_crusader_s_set_p2",
  baseId = "forever_crusader_s_set",
  name = "Forever-Kreuzfahrer-Set",
  armor = "plate",
  profId = 2,
  source = "forever",
  pieces = {
    { spellId = 1252266, itemId = 250517, prof = 2 },
    { spellId = 1252241, itemId = 250492, prof = 2 },
    { spellId = 1252261, itemId = 250512, prof = 2 },
    { spellId = 1252256, itemId = 250507, prof = 2 },
    { spellId = 1252246, itemId = 250497, prof = 2 },
    { spellId = 1252281, itemId = 250532, prof = 2 },
    { spellId = 1252271, itemId = 250522, prof = 2 },
    { spellId = 1252251, itemId = 250502, prof = 2 },
    { spellId = 1252276, itemId = 250527, prof = 2 },
  },
}

-- Forever-Wächter-Set (forever)
S[22] = {
  id = "forever_guard_s_set_p2",
  baseId = "forever_guard_s_set",
  name = "Forever-Wächter-Set",
  armor = "plate",
  profId = 2,
  source = "forever",
  pieces = {
    { spellId = 1252263, itemId = 250514, prof = 2 },
    { spellId = 1252238, itemId = 250489, prof = 2 },
    { spellId = 1252258, itemId = 250509, prof = 2 },
    { spellId = 1252253, itemId = 250504, prof = 2 },
    { spellId = 1252243, itemId = 250494, prof = 2 },
    { spellId = 1252278, itemId = 250529, prof = 2 },
    { spellId = 1252268, itemId = 250519, prof = 2 },
    { spellId = 1252248, itemId = 250499, prof = 2 },
    { spellId = 1252273, itemId = 250524, prof = 2 },
  },
}

-- Forever-Beschützer-Set (forever)
S[23] = {
  id = "forever_protector_s_set_p2",
  baseId = "forever_protector_s_set",
  name = "Forever-Beschützer-Set",
  armor = "plate",
  profId = 2,
  source = "forever",
  pieces = {
    { spellId = 1252264, itemId = 250515, prof = 2 },
    { spellId = 1252239, itemId = 250490, prof = 2 },
    { spellId = 1252259, itemId = 250510, prof = 2 },
    { spellId = 1252254, itemId = 250505, prof = 2 },
    { spellId = 1252244, itemId = 250495, prof = 2 },
    { spellId = 1252279, itemId = 250530, prof = 2 },
    { spellId = 1252269, itemId = 250520, prof = 2 },
    { spellId = 1252249, itemId = 250500, prof = 2 },
    { spellId = 1252274, itemId = 250525, prof = 2 },
  },
}

-- Forever-Veteranen-Set (forever)
S[24] = {
  id = "forever_veteran_s_set_p2",
  baseId = "forever_veteran_s_set",
  name = "Forever-Veteranen-Set",
  armor = "plate",
  profId = 2,
  source = "forever",
  pieces = {
    { spellId = 1252262, itemId = 250513, prof = 2 },
    { spellId = 1252237, itemId = 250488, prof = 2 },
    { spellId = 1252257, itemId = 250508, prof = 2 },
    { spellId = 1252252, itemId = 250503, prof = 2 },
    { spellId = 1252242, itemId = 250493, prof = 2 },
    { spellId = 1252277, itemId = 250528, prof = 2 },
    { spellId = 1252267, itemId = 250518, prof = 2 },
    { spellId = 1252247, itemId = 250498, prof = 2 },
    { spellId = 1252272, itemId = 250523, prof = 2 },
  },
}

-- Forever-Azur-Set (forever)
S[25] = {
  id = "forever_azure_set_p2",
  baseId = "forever_azure_set",
  name = "Forever-Azur-Set",
  armor = "plate",
  profId = 2,
  source = "forever",
  pieces = {
    { spellId = 1301448, itemId = 277019, prof = 2 },
    { spellId = 1301446, itemId = 277017, prof = 2 },
    { spellId = 1301447, itemId = 277018, prof = 2 },
    { spellId = 1301450, itemId = 277021, prof = 2 },
    { spellId = 1301445, itemId = 277016, prof = 2 },
    { spellId = 1301449, itemId = 277020, prof = 2 },
    { spellId = 1301534, itemId = 277048, prof = 2 },
    { spellId = 1301535, itemId = 277049, prof = 2 },
  },
}

-- Forever-Wolken-Set (forever)
S[26] = {
  id = "forever_cloudy_set_p2",
  baseId = "forever_cloudy_set",
  name = "Forever-Wolken-Set",
  armor = "plate",
  profId = 2,
  source = "forever",
  pieces = {
    { spellId = 1301424, itemId = 276995, prof = 2 },
    { spellId = 1301422, itemId = 276993, prof = 2 },
    { spellId = 1301423, itemId = 276994, prof = 2 },
    { spellId = 1301426, itemId = 276997, prof = 2 },
    { spellId = 1301421, itemId = 276992, prof = 2 },
    { spellId = 1301425, itemId = 276996, prof = 2 },
    { spellId = 1301526, itemId = 277040, prof = 2 },
    { spellId = 1301527, itemId = 277041, prof = 2 },
  },
}

-- Forever-Sterling-Set (forever)
S[27] = {
  id = "forever_sterling_set_p2",
  baseId = "forever_sterling_set",
  name = "Forever-Sterling-Set",
  armor = "plate",
  profId = 2,
  source = "forever",
  pieces = {
    { spellId = 1252232, itemId = 250483, prof = 2 },
    { spellId = 1252234, itemId = 250485, prof = 2 },
    { spellId = 1252233, itemId = 250484, prof = 2 },
    { spellId = 1252235, itemId = 250486, prof = 2 },
    { spellId = 1252236, itemId = 250487, prof = 2 },
  },
}

-- Forever-Hart-Set (forever)
S[28] = {
  id = "forever_hard_set_p2",
  baseId = "forever_hard_set",
  name = "Forever-Hart-Set",
  armor = "plate",
  profId = 2,
  source = "forever",
  pieces = {
    { spellId = 1252282, itemId = 250533, prof = 2 },
    { spellId = 1252283, itemId = 250534, prof = 2 },
    { spellId = 1252284, itemId = 250535, prof = 2 },
    { spellId = 1252285, itemId = 250536, prof = 2 },
    { spellId = 1252286, itemId = 250537, prof = 2 },
    { spellId = 1252287, itemId = 250538, prof = 2 },
    { spellId = 1252288, itemId = 250539, prof = 2 },
  },
}

-- Forever-Justikar-Set (forever)
S[29] = {
  id = "forever_justicar_s_set_p2",
  baseId = "forever_justicar_s_set",
  name = "Forever-Justikar-Set",
  armor = "plate",
  profId = 2,
  source = "forever",
  pieces = {
    { spellId = 1252309, itemId = 250560, prof = 2 },
    { spellId = 1252319, itemId = 250570, prof = 2 },
    { spellId = 1252299, itemId = 250550, prof = 2 },
    { spellId = 1252329, itemId = 250580, prof = 2 },
    { spellId = 1252334, itemId = 250585, prof = 2 },
    { spellId = 1252314, itemId = 250565, prof = 2 },
    { spellId = 1252304, itemId = 250555, prof = 2 },
    { spellId = 1252324, itemId = 250575, prof = 2 },
  },
}

-- Forever-Offiziers-Set (forever)
S[30] = {
  id = "forever_officer_s_set_p2",
  baseId = "forever_officer_s_set",
  name = "Forever-Offiziers-Set",
  armor = "plate",
  profId = 2,
  source = "forever",
  pieces = {
    { spellId = 1252305, itemId = 250556, prof = 2 },
    { spellId = 1252315, itemId = 250566, prof = 2 },
    { spellId = 1252295, itemId = 250546, prof = 2 },
    { spellId = 1252325, itemId = 250576, prof = 2 },
    { spellId = 1252330, itemId = 250581, prof = 2 },
    { spellId = 1252310, itemId = 250561, prof = 2 },
    { spellId = 1252300, itemId = 250551, prof = 2 },
    { spellId = 1252320, itemId = 250571, prof = 2 },
  },
}

-- Forever-Präfekten-Set (forever)
S[31] = {
  id = "forever_prefect_s_set_p2",
  baseId = "forever_prefect_s_set",
  name = "Forever-Präfekten-Set",
  armor = "plate",
  profId = 2,
  source = "forever",
  pieces = {
    { spellId = 1252308, itemId = 250559, prof = 2 },
    { spellId = 1252318, itemId = 250569, prof = 2 },
    { spellId = 1252298, itemId = 250549, prof = 2 },
    { spellId = 1252328, itemId = 250579, prof = 2 },
    { spellId = 1252333, itemId = 250584, prof = 2 },
    { spellId = 1252313, itemId = 250564, prof = 2 },
    { spellId = 1252303, itemId = 250554, prof = 2 },
    { spellId = 1252323, itemId = 250574, prof = 2 },
  },
}

-- Forever-Schildwachen-Set (forever)
S[32] = {
  id = "forever_sentinel_s_set_p2",
  baseId = "forever_sentinel_s_set",
  name = "Forever-Schildwachen-Set",
  armor = "plate",
  profId = 2,
  source = "forever",
  pieces = {
    { spellId = 1252306, itemId = 250557, prof = 2 },
    { spellId = 1252316, itemId = 250567, prof = 2 },
    { spellId = 1252296, itemId = 250547, prof = 2 },
    { spellId = 1252326, itemId = 250577, prof = 2 },
    { spellId = 1252331, itemId = 250582, prof = 2 },
    { spellId = 1252311, itemId = 250562, prof = 2 },
    { spellId = 1252301, itemId = 250552, prof = 2 },
    { spellId = 1252321, itemId = 250572, prof = 2 },
  },
}

-- Forever-Hüter-Set (forever)
S[33] = {
  id = "forever_warder_s_set_p2",
  baseId = "forever_warder_s_set",
  name = "Forever-Hüter-Set",
  armor = "plate",
  profId = 2,
  source = "forever",
  pieces = {
    { spellId = 1252307, itemId = 250558, prof = 2 },
    { spellId = 1252317, itemId = 250568, prof = 2 },
    { spellId = 1252297, itemId = 250548, prof = 2 },
    { spellId = 1252327, itemId = 250578, prof = 2 },
    { spellId = 1252332, itemId = 250583, prof = 2 },
    { spellId = 1252312, itemId = 250563, prof = 2 },
    { spellId = 1252302, itemId = 250553, prof = 2 },
    { spellId = 1252322, itemId = 250573, prof = 2 },
  },
}

-- Forever-Mithril-Set (forever)
S[34] = {
  id = "forever_mithril_set_p2",
  baseId = "forever_mithril_set",
  name = "Forever-Mithril-Set",
  armor = "plate",
  profId = 2,
  source = "forever",
  pieces = {
    { spellId = 1252356, itemId = 250607, prof = 2 },
    { spellId = 1252357, itemId = 250608, prof = 2 },
    { spellId = 1317963, itemId = 285280, prof = 2 },
    { spellId = 1252358, itemId = 250609, prof = 2 },
    { spellId = 1252359, itemId = 250610, prof = 2 },
    { spellId = 1252360, itemId = 250611, prof = 2 },
  },
}

-- Forever-Glanz-Set (forever)
S[35] = {
  id = "forever_shining_set_p2",
  baseId = "forever_shining_set",
  name = "Forever-Glanz-Set",
  armor = "plate",
  profId = 2,
  source = "forever",
  pieces = {
    { spellId = 1252289, itemId = 250540, prof = 2 },
    { spellId = 1252290, itemId = 250541, prof = 2 },
    { spellId = 1252291, itemId = 250542, prof = 2 },
    { spellId = 1252292, itemId = 250543, prof = 2 },
    { spellId = 1252294, itemId = 250545, prof = 2 },
    { spellId = 1252293, itemId = 250544, prof = 2 },
  },
}

-- Forever-Gesegnetes-Set (forever)
S[36] = {
  id = "forever_blessed_set_p2",
  baseId = "forever_blessed_set",
  name = "Forever-Gesegnetes-Set",
  armor = "plate",
  profId = 2,
  source = "forever",
  pieces = {
    { spellId = 1252336, itemId = 250587, prof = 2 },
    { spellId = 1252335, itemId = 250586, prof = 2 },
    { spellId = 1252337, itemId = 250588, prof = 2 },
    { spellId = 1252339, itemId = 250590, prof = 2 },
    { spellId = 1252341, itemId = 250592, prof = 2 },
    { spellId = 1252340, itemId = 250591, prof = 2 },
    { spellId = 1252342, itemId = 250593, prof = 2 },
    { spellId = 1252343, itemId = 250594, prof = 2 },
  },
}

-- Forever-Gerechtigkeits-Set (forever)
S[37] = {
  id = "forever_justice_set_p2",
  baseId = "forever_justice_set",
  name = "Forever-Gerechtigkeits-Set",
  armor = "plate",
  profId = 2,
  source = "forever",
  pieces = {
    { spellId = 1292951, itemId = 273914, prof = 2 },
    { spellId = 1292946, itemId = 273909, prof = 2 },
    { spellId = 1292950, itemId = 273913, prof = 2 },
    { spellId = 1292948, itemId = 273911, prof = 2 },
    { spellId = 1292954, itemId = 273917, prof = 2 },
    { spellId = 1292945, itemId = 273908, prof = 2 },
    { spellId = 1292953, itemId = 273916, prof = 2 },
    { spellId = 1292949, itemId = 273912, prof = 2 },
    { spellId = 1292955, itemId = 273918, prof = 2 },
    { spellId = 1292956, itemId = 273919, prof = 2 },
    { spellId = 1292947, itemId = 273910, prof = 2 },
    { spellId = 1292952, itemId = 273915, prof = 2 },
  },
}

-- Forever-Azur-Set (forever)
S[38] = {
  id = "forever_azure_set_p3",
  baseId = "forever_azure_set",
  name = "Forever-Azur-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1301454, itemId = 277025, prof = 3 },
    { spellId = 1301452, itemId = 277023, prof = 3 },
    { spellId = 1301458, itemId = 277029, prof = 3 },
    { spellId = 1301460, itemId = 277031, prof = 3 },
    { spellId = 1301456, itemId = 277027, prof = 3 },
    { spellId = 1301453, itemId = 277024, prof = 3 },
    { spellId = 1301462, itemId = 277033, prof = 3 },
    { spellId = 1301459, itemId = 277030, prof = 3 },
    { spellId = 1301451, itemId = 277022, prof = 3 },
    { spellId = 1301455, itemId = 277026, prof = 3 },
    { spellId = 1301457, itemId = 277028, prof = 3 },
    { spellId = 1301461, itemId = 277032, prof = 3 },
    { spellId = 1301536, itemId = 277050, prof = 3 },
    { spellId = 1301537, itemId = 277051, prof = 3 },
    { spellId = 1301538, itemId = 277052, prof = 3 },
    { spellId = 1301539, itemId = 277053, prof = 3 },
  },
}

-- Forever-Wolken-Set (forever)
S[39] = {
  id = "forever_cloudy_set_p3",
  baseId = "forever_cloudy_set",
  name = "Forever-Wolken-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1301430, itemId = 277001, prof = 3 },
    { spellId = 1301428, itemId = 276999, prof = 3 },
    { spellId = 1301434, itemId = 277005, prof = 3 },
    { spellId = 1301436, itemId = 277007, prof = 3 },
    { spellId = 1301432, itemId = 277003, prof = 3 },
    { spellId = 1301429, itemId = 277000, prof = 3 },
    { spellId = 1301438, itemId = 277009, prof = 3 },
    { spellId = 1301435, itemId = 277006, prof = 3 },
    { spellId = 1301427, itemId = 276998, prof = 3 },
    { spellId = 1301431, itemId = 277002, prof = 3 },
    { spellId = 1301433, itemId = 277004, prof = 3 },
    { spellId = 1301437, itemId = 277008, prof = 3 },
    { spellId = 1301528, itemId = 277042, prof = 3 },
    { spellId = 1301529, itemId = 277043, prof = 3 },
    { spellId = 1301530, itemId = 277044, prof = 3 },
    { spellId = 1301531, itemId = 277045, prof = 3 },
  },
}

-- Forever-Brawler-Set (forever)
S[40] = {
  id = "forever_brawler_s_set_p3",
  baseId = "forever_brawler_s_set",
  name = "Forever-Brawler-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1255142, itemId = 252428, prof = 3 },
    { spellId = 1255136, itemId = 252490, prof = 3 },
    { spellId = 1255130, itemId = 252494, prof = 3 },
    { spellId = 1255121, itemId = 252439, prof = 3 },
    { spellId = 1255109, itemId = 252504, prof = 3 },
    { spellId = 1255115, itemId = 252500, prof = 3 },
    { spellId = 1255102, itemId = 252508, prof = 3 },
    { spellId = 1255093, itemId = 252512, prof = 3 },
    { spellId = 1255087, itemId = 252516, prof = 3 },
  },
}

-- Forever-Defender-Set (forever)
S[41] = {
  id = "forever_defender_s_set_p3",
  baseId = "forever_defender_s_set",
  name = "Forever-Defender-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1255140, itemId = 252430, prof = 3 },
    { spellId = 1255134, itemId = 252434, prof = 3 },
    { spellId = 1255128, itemId = 252496, prof = 3 },
    { spellId = 1255119, itemId = 252441, prof = 3 },
    { spellId = 1255107, itemId = 252447, prof = 3 },
    { spellId = 1255113, itemId = 252445, prof = 3 },
    { spellId = 1255100, itemId = 252450, prof = 3 },
    { spellId = 1255091, itemId = 252455, prof = 3 },
    { spellId = 1255085, itemId = 252457, prof = 3 },
  },
}

-- Forever-Stormrider-Set (forever)
S[42] = {
  id = "forever_stormrider_s_set_p3",
  baseId = "forever_stormrider_s_set",
  name = "Forever-Stormrider-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1255138, itemId = 252432, prof = 3 },
    { spellId = 1255132, itemId = 252492, prof = 3 },
    { spellId = 1255126, itemId = 252498, prof = 3 },
    { spellId = 1255117, itemId = 252443, prof = 3 },
    { spellId = 1255105, itemId = 252506, prof = 3 },
    { spellId = 1255111, itemId = 252502, prof = 3 },
    { spellId = 1255098, itemId = 252510, prof = 3 },
    { spellId = 1255089, itemId = 252514, prof = 3 },
    { spellId = 1255083, itemId = 252518, prof = 3 },
  },
}

-- Forever-Totemic-Set (forever)
S[43] = {
  id = "forever_totemic_set_p3",
  baseId = "forever_totemic_set",
  name = "Forever-Totemic-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1255139, itemId = 252431, prof = 3 },
    { spellId = 1255133, itemId = 252435, prof = 3 },
    { spellId = 1255127, itemId = 252497, prof = 3 },
    { spellId = 1255118, itemId = 252442, prof = 3 },
    { spellId = 1255106, itemId = 252448, prof = 3 },
    { spellId = 1255112, itemId = 252446, prof = 3 },
    { spellId = 1255099, itemId = 252451, prof = 3 },
    { spellId = 1255090, itemId = 252456, prof = 3 },
    { spellId = 1255084, itemId = 252458, prof = 3 },
  },
}

-- Forever-Trapper-Set (forever)
S[44] = {
  id = "forever_trapper_s_set_p3",
  baseId = "forever_trapper_s_set",
  name = "Forever-Trapper-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1255141, itemId = 252429, prof = 3 },
    { spellId = 1255135, itemId = 252491, prof = 3 },
    { spellId = 1255129, itemId = 252495, prof = 3 },
    { spellId = 1255120, itemId = 252440, prof = 3 },
    { spellId = 1255108, itemId = 252505, prof = 3 },
    { spellId = 1255114, itemId = 252501, prof = 3 },
    { spellId = 1255101, itemId = 252509, prof = 3 },
    { spellId = 1255092, itemId = 252513, prof = 3 },
    { spellId = 1255086, itemId = 252517, prof = 3 },
  },
}

-- Forever-Wisdom-Set (forever)
S[45] = {
  id = "forever_wisdom_s_set_p3",
  baseId = "forever_wisdom_s_set",
  name = "Forever-Wisdom-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1255137, itemId = 252433, prof = 3 },
    { spellId = 1255131, itemId = 252493, prof = 3 },
    { spellId = 1255125, itemId = 252499, prof = 3 },
    { spellId = 1255116, itemId = 252444, prof = 3 },
    { spellId = 1255104, itemId = 252507, prof = 3 },
    { spellId = 1255110, itemId = 252503, prof = 3 },
    { spellId = 1255097, itemId = 252511, prof = 3 },
    { spellId = 1255088, itemId = 252515, prof = 3 },
    { spellId = 1255082, itemId = 252519, prof = 3 },
  },
}

-- Forever-Forceful-Set (forever)
S[46] = {
  id = "forever_forceful_set_p3",
  baseId = "forever_forceful_set",
  name = "Forever-Forceful-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1255123, itemId = 252437, prof = 3 },
    { spellId = 1255095, itemId = 252453, prof = 3 },
    { spellId = 1255073, itemId = 252463, prof = 3 },
    { spellId = 1254965, itemId = 252488, prof = 3 },
  },
}

-- Forever-Mystic-Set (forever)
S[47] = {
  id = "forever_mystic_set_p3",
  baseId = "forever_mystic_set",
  name = "Forever-Mystic-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1255124, itemId = 252436, prof = 3 },
    { spellId = 1255096, itemId = 252452, prof = 3 },
    { spellId = 1255074, itemId = 252462, prof = 3 },
    { spellId = 1254966, itemId = 252487, prof = 3 },
  },
}

-- Forever-Mender-Set (forever)
S[48] = {
  id = "forever_mender_s_set_p3",
  baseId = "forever_mender_s_set",
  name = "Forever-Mender-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1255075, itemId = 252523, prof = 3 },
    { spellId = 1255065, itemId = 252530, prof = 3 },
    { spellId = 1255060, itemId = 252533, prof = 3 },
    { spellId = 1255008, itemId = 252565, prof = 3 },
    { spellId = 1255055, itemId = 252538, prof = 3 },
    { spellId = 1255004, itemId = 252569, prof = 3 },
    { spellId = 1255050, itemId = 252543, prof = 3 },
    { spellId = 1255000, itemId = 252573, prof = 3 },
    { spellId = 1255043, itemId = 252472, prof = 3 },
    { spellId = 1254994, itemId = 252579, prof = 3 },
    { spellId = 1255036, itemId = 252551, prof = 3 },
    { spellId = 1255031, itemId = 252477, prof = 3 },
    { spellId = 1254982, itemId = 252591, prof = 3 },
    { spellId = 1254986, itemId = 252587, prof = 3 },
  },
}

-- Forever-Prowler-Set (forever)
S[49] = {
  id = "forever_prowler_s_set_p3",
  baseId = "forever_prowler_s_set",
  name = "Forever-Prowler-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1255081, itemId = 252459, prof = 3 },
    { spellId = 1255071, itemId = 252524, prof = 3 },
    { spellId = 1255064, itemId = 252465, prof = 3 },
    { spellId = 1255059, itemId = 252534, prof = 3 },
    { spellId = 1255054, itemId = 252539, prof = 3 },
    { spellId = 1255047, itemId = 252468, prof = 3 },
    { spellId = 1255040, itemId = 252547, prof = 3 },
    { spellId = 1255035, itemId = 252473, prof = 3 },
  },
}

-- Forever-Skirmisher-Set (forever)
S[50] = {
  id = "forever_skirmisher_s_set_p3",
  baseId = "forever_skirmisher_s_set",
  name = "Forever-Skirmisher-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1255077, itemId = 252461, prof = 3 },
    { spellId = 1255067, itemId = 252528, prof = 3 },
    { spellId = 1255009, itemId = 252564, prof = 3 },
    { spellId = 1255005, itemId = 252568, prof = 3 },
    { spellId = 1255001, itemId = 252572, prof = 3 },
    { spellId = 1254995, itemId = 252578, prof = 3 },
    { spellId = 1254983, itemId = 252590, prof = 3 },
    { spellId = 1254987, itemId = 252586, prof = 3 },
  },
}

-- Forever-Skulker-Set (forever)
S[51] = {
  id = "forever_skulker_s_set_p3",
  baseId = "forever_skulker_s_set",
  name = "Forever-Skulker-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1255080, itemId = 252520, prof = 3 },
    { spellId = 1255070, itemId = 252525, prof = 3 },
    { spellId = 1255063, itemId = 252531, prof = 3 },
    { spellId = 1255058, itemId = 252535, prof = 3 },
    { spellId = 1255053, itemId = 252540, prof = 3 },
    { spellId = 1255046, itemId = 252469, prof = 3 },
    { spellId = 1255039, itemId = 252548, prof = 3 },
    { spellId = 1255034, itemId = 252474, prof = 3 },
  },
}

-- Forever-Skycaller-Set (forever)
S[52] = {
  id = "forever_skycaller_s_set_p3",
  baseId = "forever_skycaller_s_set",
  name = "Forever-Skycaller-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1255076, itemId = 252522, prof = 3 },
    { spellId = 1255066, itemId = 252529, prof = 3 },
    { spellId = 1255061, itemId = 252532, prof = 3 },
    { spellId = 1255010, itemId = 252563, prof = 3 },
    { spellId = 1255056, itemId = 252537, prof = 3 },
    { spellId = 1255006, itemId = 252567, prof = 3 },
    { spellId = 1255051, itemId = 252542, prof = 3 },
    { spellId = 1255002, itemId = 252571, prof = 3 },
    { spellId = 1255044, itemId = 252471, prof = 3 },
    { spellId = 1254996, itemId = 252577, prof = 3 },
    { spellId = 1255037, itemId = 252550, prof = 3 },
    { spellId = 1255032, itemId = 252476, prof = 3 },
    { spellId = 1254984, itemId = 252589, prof = 3 },
    { spellId = 1254988, itemId = 252585, prof = 3 },
  },
}

-- Forever-Stalker-Set (forever)
S[53] = {
  id = "forever_stalker_s_set_p3",
  baseId = "forever_stalker_s_set",
  name = "Forever-Stalker-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1255079, itemId = 252521, prof = 3 },
    { spellId = 1255069, itemId = 252526, prof = 3 },
    { spellId = 1255011, itemId = 252562, prof = 3 },
    { spellId = 1255007, itemId = 252566, prof = 3 },
    { spellId = 1255003, itemId = 252570, prof = 3 },
    { spellId = 1254997, itemId = 252576, prof = 3 },
    { spellId = 1254985, itemId = 252588, prof = 3 },
    { spellId = 1254989, itemId = 252584, prof = 3 },
  },
}

-- Forever-Warden-Set (forever)
S[54] = {
  id = "forever_warden_s_set_p3",
  baseId = "forever_warden_s_set",
  name = "Forever-Warden-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1255078, itemId = 252460, prof = 3 },
    { spellId = 1255068, itemId = 252527, prof = 3 },
    { spellId = 1255062, itemId = 252466, prof = 3 },
    { spellId = 1255057, itemId = 252536, prof = 3 },
    { spellId = 1255052, itemId = 252541, prof = 3 },
    { spellId = 1255045, itemId = 252470, prof = 3 },
    { spellId = 1255038, itemId = 252549, prof = 3 },
    { spellId = 1255033, itemId = 252475, prof = 3 },
  },
}

-- Forever-Charged-Set (forever)
S[55] = {
  id = "forever_charged_set_p3",
  baseId = "forever_charged_set",
  name = "Forever-Charged-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1254998, itemId = 252575, prof = 3 },
    { spellId = 1254992, itemId = 252581, prof = 3 },
    { spellId = 1254990, itemId = 252583, prof = 3 },
    { spellId = 1254980, itemId = 252593, prof = 3 },
    { spellId = 1254977, itemId = 252596, prof = 3 },
    { spellId = 1254975, itemId = 252598, prof = 3 },
    { spellId = 1254973, itemId = 252600, prof = 3 },
    { spellId = 1254971, itemId = 252602, prof = 3 },
  },
}

-- Forever-Supple-Set (forever)
S[56] = {
  id = "forever_supple_set_p3",
  baseId = "forever_supple_set",
  name = "Forever-Supple-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1254999, itemId = 252574, prof = 3 },
    { spellId = 1254993, itemId = 252580, prof = 3 },
    { spellId = 1254991, itemId = 252582, prof = 3 },
    { spellId = 1254978, itemId = 252595, prof = 3 },
    { spellId = 1254981, itemId = 252592, prof = 3 },
    { spellId = 1254976, itemId = 252597, prof = 3 },
    { spellId = 1254974, itemId = 252599, prof = 3 },
    { spellId = 1254972, itemId = 252601, prof = 3 },
  },
}

-- Forever-Blue-Set (forever)
S[57] = {
  id = "forever_blue_set_p3",
  baseId = "forever_blue_set",
  name = "Forever-Blue-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1255048, itemId = 252467, prof = 3 },
    { spellId = 1255041, itemId = 252546, prof = 3 },
    { spellId = 1255029, itemId = 252478, prof = 3 },
    { spellId = 1255026, itemId = 252554, prof = 3 },
    { spellId = 1255024, itemId = 252480, prof = 3 },
    { spellId = 1255021, itemId = 252481, prof = 3 },
    { spellId = 1255019, itemId = 252559, prof = 3 },
    { spellId = 1255017, itemId = 252482, prof = 3 },
    { spellId = 1254969, itemId = 252604, prof = 3 },
  },
}

-- Forever-Tooled-Set (forever)
S[58] = {
  id = "forever_tooled_set_p3",
  baseId = "forever_tooled_set",
  name = "Forever-Tooled-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1255049, itemId = 252544, prof = 3 },
    { spellId = 1255042, itemId = 252545, prof = 3 },
    { spellId = 1255030, itemId = 252552, prof = 3 },
    { spellId = 1255027, itemId = 252553, prof = 3 },
    { spellId = 1255025, itemId = 252555, prof = 3 },
    { spellId = 1255022, itemId = 252557, prof = 3 },
    { spellId = 1255020, itemId = 252558, prof = 3 },
    { spellId = 1255018, itemId = 252560, prof = 3 },
  },
}

-- Forever-Grimstitch-Set (forever)
S[59] = {
  id = "forever_grimstitch_set_p3",
  baseId = "forever_grimstitch_set",
  name = "Forever-Grimstitch-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1292968, itemId = 273931, prof = 3 },
    { spellId = 1292966, itemId = 273929, prof = 3 },
    { spellId = 1292965, itemId = 273928, prof = 3 },
    { spellId = 1292967, itemId = 273930, prof = 3 },
  },
}

-- Forever-Grovekeeper-Set (forever)
S[60] = {
  id = "forever_grovekeeper_set_p3",
  baseId = "forever_grovekeeper_set",
  name = "Forever-Grovekeeper-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1292932, itemId = 273895, prof = 3 },
    { spellId = 1292934, itemId = 273897, prof = 3 },
    { spellId = 1292921, itemId = 273885, prof = 3 },
    { spellId = 1292930, itemId = 273893, prof = 3 },
    { spellId = 1292925, itemId = 273888, prof = 3 },
    { spellId = 1292933, itemId = 273896, prof = 3 },
    { spellId = 1292929, itemId = 273892, prof = 3 },
    { spellId = 1292927, itemId = 273890, prof = 3 },
    { spellId = 1292926, itemId = 273889, prof = 3 },
    { spellId = 1292931, itemId = 273894, prof = 3 },
    { spellId = 1292928, itemId = 273891, prof = 3 },
    { spellId = 1292923, itemId = 273886, prof = 3 },
    { spellId = 1292935, itemId = 273898, prof = 3 },
    { spellId = 1292924, itemId = 273887, prof = 3 },
    { spellId = 1292936, itemId = 273899, prof = 3 },
    { spellId = 1292920, itemId = 273884, prof = 3 },
  },
}

-- Forever-Spiritcaller-Set (forever)
S[61] = {
  id = "forever_spiritcaller_set_p3",
  baseId = "forever_spiritcaller_set",
  name = "Forever-Spiritcaller-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1299917, itemId = 276541, prof = 3 },
    { spellId = 1292975, itemId = 273938, prof = 3 },
    { spellId = 1292974, itemId = 273937, prof = 3 },
    { spellId = 1299915, itemId = 276539, prof = 3 },
    { spellId = 1292976, itemId = 273939, prof = 3 },
    { spellId = 1292970, itemId = 273933, prof = 3 },
    { spellId = 1299914, itemId = 276538, prof = 3 },
    { spellId = 1292969, itemId = 273932, prof = 3 },
    { spellId = 1299916, itemId = 276540, prof = 3 },
    { spellId = 1292973, itemId = 273936, prof = 3 },
    { spellId = 1292971, itemId = 273934, prof = 3 },
    { spellId = 1292972, itemId = 273935, prof = 3 },
  },
}

-- Forever-Wildstalker-Set (forever)
S[62] = {
  id = "forever_wildstalker_s_set_p3",
  baseId = "forever_wildstalker_s_set",
  name = "Forever-Wildstalker-Set",
  armor = "leather",
  profId = 3,
  source = "forever",
  pieces = {
    { spellId = 1292938, itemId = 273901, prof = 3 },
    { spellId = 1292940, itemId = 273903, prof = 3 },
    { spellId = 1292937, itemId = 273900, prof = 3 },
    { spellId = 1292939, itemId = 273902, prof = 3 },
  },
}

-- Forever-Azur-Set (forever)
S[63] = {
  id = "forever_azure_set_p8",
  baseId = "forever_azure_set",
  name = "Forever-Azur-Set",
  armor = "cloth",
  profId = 8,
  source = "forever",
  pieces = {
    { spellId = 1301466, itemId = 277037, prof = 8 },
    { spellId = 1301464, itemId = 277035, prof = 8 },
    { spellId = 1301465, itemId = 277036, prof = 8 },
    { spellId = 1301469, itemId = 277039, prof = 8 },
    { spellId = 1301468, itemId = 277038, prof = 8 },
    { spellId = 1301463, itemId = 277034, prof = 8 },
    { spellId = 1301540, itemId = 277054, prof = 8 },
    { spellId = 1301541, itemId = 277055, prof = 8 },
  },
}

-- Forever-Wolken-Set (forever)
S[64] = {
  id = "forever_cloudy_set_p8",
  baseId = "forever_cloudy_set",
  name = "Forever-Wolken-Set",
  armor = "cloth",
  profId = 8,
  source = "forever",
  pieces = {
    { spellId = 1301442, itemId = 277013, prof = 8 },
    { spellId = 1301440, itemId = 277011, prof = 8 },
    { spellId = 1301441, itemId = 277012, prof = 8 },
    { spellId = 1301444, itemId = 277015, prof = 8 },
    { spellId = 1301443, itemId = 277014, prof = 8 },
    { spellId = 1301439, itemId = 277010, prof = 8 },
    { spellId = 1301532, itemId = 277046, prof = 8 },
    { spellId = 1301533, itemId = 277047, prof = 8 },
  },
}

-- Forever-Flame-Set (forever)
S[65] = {
  id = "forever_flame_set_p8",
  baseId = "forever_flame_set",
  name = "Forever-Flame-Set",
  armor = "cloth",
  profId = 8,
  source = "forever",
  pieces = {
    { spellId = 1257372, itemId = 253893, prof = 8 },
    { spellId = 1257384, itemId = 253917, prof = 8 },
    { spellId = 1257390, itemId = 253929, prof = 8 },
    { spellId = 1257402, itemId = 253953, prof = 8 },
    { spellId = 1257408, itemId = 253965, prof = 8 },
    { spellId = 1257421, itemId = 253991, prof = 8 },
  },
}

-- Forever-Pearly-Set (forever)
S[66] = {
  id = "forever_pearly_set_p8",
  baseId = "forever_pearly_set",
  name = "Forever-Pearly-Set",
  armor = "cloth",
  profId = 8,
  source = "forever",
  pieces = {
    { spellId = 1257374, itemId = 253897, prof = 8 },
    { spellId = 1257386, itemId = 253921, prof = 8 },
    { spellId = 1257392, itemId = 253933, prof = 8 },
    { spellId = 1257404, itemId = 253957, prof = 8 },
    { spellId = 1257410, itemId = 253969, prof = 8 },
    { spellId = 1257423, itemId = 253995, prof = 8 },
  },
}

-- Forever-Pristine-Set (forever)
S[67] = {
  id = "forever_pristine_set_p8",
  baseId = "forever_pristine_set",
  name = "Forever-Pristine-Set",
  armor = "cloth",
  profId = 8,
  source = "forever",
  pieces = {
    { spellId = 1257370, itemId = 253889, prof = 8 },
    { spellId = 1257382, itemId = 253913, prof = 8 },
    { spellId = 1257388, itemId = 253925, prof = 8 },
    { spellId = 1257400, itemId = 253949, prof = 8 },
    { spellId = 1257406, itemId = 253961, prof = 8 },
    { spellId = 1257419, itemId = 253987, prof = 8 },
  },
}

-- Forever-Shadow-Set (forever)
S[68] = {
  id = "forever_shadow_set_p8",
  baseId = "forever_shadow_set",
  name = "Forever-Shadow-Set",
  armor = "cloth",
  profId = 8,
  source = "forever",
  pieces = {
    { spellId = 1257373, itemId = 253895, prof = 8 },
    { spellId = 1257385, itemId = 253919, prof = 8 },
    { spellId = 1257391, itemId = 253931, prof = 8 },
    { spellId = 1257403, itemId = 253955, prof = 8 },
    { spellId = 1257409, itemId = 253967, prof = 8 },
    { spellId = 1257422, itemId = 253993, prof = 8 },
  },
}

-- Forever-Glanz-Set (forever)
S[69] = {
  id = "forever_shining_set_p8",
  baseId = "forever_shining_set",
  name = "Forever-Glanz-Set",
  armor = "cloth",
  profId = 8,
  source = "forever",
  pieces = {
    { spellId = 1257375, itemId = 253899, prof = 8 },
    { spellId = 1257387, itemId = 253923, prof = 8 },
    { spellId = 1257393, itemId = 253935, prof = 8 },
    { spellId = 1257405, itemId = 253959, prof = 8 },
    { spellId = 1257411, itemId = 253971, prof = 8 },
    { spellId = 1257424, itemId = 253997, prof = 8 },
  },
}

-- Forever-Silky-Set (forever)
S[70] = {
  id = "forever_silky_set_p8",
  baseId = "forever_silky_set",
  name = "Forever-Silky-Set",
  armor = "cloth",
  profId = 8,
  source = "forever",
  pieces = {
    { spellId = 1257371, itemId = 253891, prof = 8 },
    { spellId = 1257383, itemId = 253915, prof = 8 },
    { spellId = 1257389, itemId = 253927, prof = 8 },
    { spellId = 1257401, itemId = 253951, prof = 8 },
    { spellId = 1257407, itemId = 253963, prof = 8 },
    { spellId = 1257420, itemId = 253989, prof = 8 },
  },
}

-- Forever-Filigreed-Set (forever)
S[71] = {
  id = "forever_filigreed_set_p8",
  baseId = "forever_filigreed_set",
  name = "Forever-Filigreed-Set",
  armor = "cloth",
  profId = 8,
  source = "forever",
  pieces = {
    { spellId = 1257378, itemId = 253905, prof = 8 },
    { spellId = 1257380, itemId = 253909, prof = 8 },
    { spellId = 1257376, itemId = 253901, prof = 8 },
    { spellId = 1257379, itemId = 253907, prof = 8 },
    { spellId = 1257381, itemId = 253911, prof = 8 },
    { spellId = 1257377, itemId = 253903, prof = 8 },
    { spellId = 1257396, itemId = 253941, prof = 8 },
    { spellId = 1257398, itemId = 253945, prof = 8 },
    { spellId = 1257394, itemId = 253937, prof = 8 },
    { spellId = 1257397, itemId = 253943, prof = 8 },
    { spellId = 1257399, itemId = 253947, prof = 8 },
    { spellId = 1257395, itemId = 253939, prof = 8 },
    { spellId = 1257415, itemId = 253979, prof = 8 },
    { spellId = 1257417, itemId = 253983, prof = 8 },
    { spellId = 1257413, itemId = 253975, prof = 8 },
    { spellId = 1257416, itemId = 253981, prof = 8 },
    { spellId = 1257418, itemId = 253985, prof = 8 },
    { spellId = 1257414, itemId = 253977, prof = 8 },
  },
}

-- Forever-Black-Set (forever)
S[72] = {
  id = "forever_black_set_p8",
  baseId = "forever_black_set",
  name = "Forever-Black-Set",
  armor = "cloth",
  profId = 8,
  source = "forever",
  pieces = {
    { spellId = 1257429, itemId = 254007, prof = 8 },
    { spellId = 1257439, itemId = 254027, prof = 8 },
    { spellId = 1257447, itemId = 254043, prof = 8 },
    { spellId = 1257469, itemId = 254087, prof = 8 },
    { spellId = 1257476, itemId = 254101, prof = 8 },
    { spellId = 1257482, itemId = 254113, prof = 8 },
  },
}

-- Forever-Earthen-Set (forever)
S[73] = {
  id = "forever_earthen_set_p8",
  baseId = "forever_earthen_set",
  name = "Forever-Earthen-Set",
  armor = "cloth",
  profId = 8,
  source = "forever",
  pieces = {
    { spellId = 1257425, itemId = 253999, prof = 8 },
    { spellId = 1257432, itemId = 254013, prof = 8 },
    { spellId = 1257433, itemId = 254015, prof = 8 },
    { spellId = 1257434, itemId = 254017, prof = 8 },
    { spellId = 1257435, itemId = 254019, prof = 8 },
    { spellId = 1257442, itemId = 254033, prof = 8 },
  },
}

-- Forever-Fiery-Set (forever)
S[74] = {
  id = "forever_fiery_set_p8",
  baseId = "forever_fiery_set",
  name = "Forever-Fiery-Set",
  armor = "cloth",
  profId = 8,
  source = "forever",
  pieces = {
    { spellId = 1257428, itemId = 254005, prof = 8 },
    { spellId = 1257438, itemId = 254025, prof = 8 },
    { spellId = 1257446, itemId = 254041, prof = 8 },
    { spellId = 1257468, itemId = 254085, prof = 8 },
    { spellId = 1257475, itemId = 254099, prof = 8 },
    { spellId = 1257481, itemId = 254111, prof = 8 },
  },
}

-- Forever-Frothing-Set (forever)
S[75] = {
  id = "forever_frothing_set_p8",
  baseId = "forever_frothing_set",
  name = "Forever-Frothing-Set",
  armor = "cloth",
  profId = 8,
  source = "forever",
  pieces = {
    { spellId = 1257427, itemId = 254003, prof = 8 },
    { spellId = 1257437, itemId = 254023, prof = 8 },
    { spellId = 1257445, itemId = 254039, prof = 8 },
    { spellId = 1257467, itemId = 254083, prof = 8 },
    { spellId = 1257474, itemId = 254097, prof = 8 },
    { spellId = 1257480, itemId = 254109, prof = 8 },
  },
}

-- Forever-Gilded-Set (forever)
S[76] = {
  id = "forever_gilded_set_p8",
  baseId = "forever_gilded_set",
  name = "Forever-Gilded-Set",
  armor = "cloth",
  profId = 8,
  source = "forever",
  pieces = {
    { spellId = 1257426, itemId = 254001, prof = 8 },
    { spellId = 1257436, itemId = 254021, prof = 8 },
    { spellId = 1257444, itemId = 254037, prof = 8 },
    { spellId = 1257466, itemId = 254081, prof = 8 },
    { spellId = 1257473, itemId = 254095, prof = 8 },
    { spellId = 1257479, itemId = 254107, prof = 8 },
  },
}

-- Forever-Golden-Set (forever)
S[77] = {
  id = "forever_golden_set_p8",
  baseId = "forever_golden_set",
  name = "Forever-Golden-Set",
  armor = "cloth",
  profId = 8,
  source = "forever",
  pieces = {
    { spellId = 1257430, itemId = 254009, prof = 8 },
    { spellId = 1257440, itemId = 254029, prof = 8 },
    { spellId = 1257448, itemId = 254045, prof = 8 },
    { spellId = 1257470, itemId = 254089, prof = 8 },
    { spellId = 1257477, itemId = 254103, prof = 8 },
    { spellId = 1257483, itemId = 254115, prof = 8 },
  },
}

-- Forever-Radiant-Set (forever)
S[78] = {
  id = "forever_radiant_set_p8",
  baseId = "forever_radiant_set",
  name = "Forever-Radiant-Set",
  armor = "cloth",
  profId = 8,
  source = "forever",
  pieces = {
    { spellId = 1257431, itemId = 254011, prof = 8 },
    { spellId = 1257441, itemId = 254031, prof = 8 },
    { spellId = 1257449, itemId = 254047, prof = 8 },
    { spellId = 1257471, itemId = 254091, prof = 8 },
    { spellId = 1257478, itemId = 254105, prof = 8 },
    { spellId = 1257484, itemId = 254117, prof = 8 },
  },
}

-- Forever-Earthenweave-Set (forever)
S[79] = {
  id = "forever_earthenweave_set_p8",
  baseId = "forever_earthenweave_set",
  name = "Forever-Earthenweave-Set",
  armor = "cloth",
  profId = 8,
  source = "forever",
  pieces = {
    { spellId = 1257464, itemId = 254077, prof = 8 },
    { spellId = 1257463, itemId = 254075, prof = 8 },
    { spellId = 1257472, itemId = 254093, prof = 8 },
    { spellId = 1257485, itemId = 254119, prof = 8 },
    { spellId = 1257488, itemId = 254125, prof = 8 },
    { spellId = 1257486, itemId = 254121, prof = 8 },
    { spellId = 1257491, itemId = 254131, prof = 8 },
    { spellId = 1257494, itemId = 254137, prof = 8 },
  },
}

-- Forever-Ghostweave-Set (forever)
S[80] = {
  id = "forever_ghostweave_set_p8",
  baseId = "forever_ghostweave_set",
  name = "Forever-Ghostweave-Set",
  armor = "cloth",
  profId = 8,
  source = "forever",
  pieces = {
    { spellId = 1257462, itemId = 254073, prof = 8 },
    { spellId = 1257489, itemId = 254127, prof = 8 },
    { spellId = 1257490, itemId = 254129, prof = 8 },
    { spellId = 1257493, itemId = 254135, prof = 8 },
  },
}

-- Forever-Demonheart-Set (forever)
S[81] = {
  id = "forever_demonheart_set_p8",
  baseId = "forever_demonheart_set",
  name = "Forever-Demonheart-Set",
  armor = "cloth",
  profId = 8,
  source = "forever",
  pieces = {
    { spellId = 1292980, itemId = 273943, prof = 8 },
    { spellId = 1292978, itemId = 273941, prof = 8 },
    { spellId = 1292977, itemId = 273940, prof = 8 },
    { spellId = 1292979, itemId = 273942, prof = 8 },
  },
}

-- Forever-Manaflare-Set (forever)
S[82] = {
  id = "forever_manaflare_set_p8",
  baseId = "forever_manaflare_set",
  name = "Forever-Manaflare-Set",
  armor = "cloth",
  profId = 8,
  source = "forever",
  pieces = {
    { spellId = 1292944, itemId = 273907, prof = 8 },
    { spellId = 1292942, itemId = 273905, prof = 8 },
    { spellId = 1292943, itemId = 273906, prof = 8 },
    { spellId = 1292941, itemId = 273904, prof = 8 },
  },
}

ns.CraftableSets.count = 82

