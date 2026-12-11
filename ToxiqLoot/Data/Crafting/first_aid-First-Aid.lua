-- Spyglass MIT, Karl-HeinzSchneider, Commit ac2d0d8cea8d13452c0104b59cb2b03fc6b6be73.
-- Uebernommen aus Spyglass/db/generated/crafting/first_aid.lua. Namen, Quoten und Quellen stehen so in der Quelle.
-- Gegenstandsname und Icon im Spiel kommen vom Client, nicht aus dieser Datei.
local _, ns = ...
ns.Add({
  id = "first_aid",
  category = "crafting",
  name = "First Aid",
  nameDe = "Erste Hilfe",
  nameDeProof = "https://www.wowhead.com/forever/de/skill=129",
  icon = "Interface\\Icons\\Spell_Holy_SealOfSacrifice",
  proof = "spyglass:ac2d0d8cea8d",
  groups = {
    {
      id = "first_aid-cat-2535",
      name = "Camping",
      order = 1,
      kind = "list",
      items = {
        { itemId = 279968, sourceName = "First Aid Kit", source = "Trainer", spell = 1230117, skill = 20, minSkill = 1, yellow = 20, green = 20, grey = 20, reagents = { { itemId = 1251, count = 3 }, { itemId = 159, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 279940, sourceName = "Toxin Study", spell = 1262996, minSkill = 1, yellow = 140, green = 140, grey = 140, reagents = { { itemId = 6452, count = 1 }, { itemId = 8544, count = 2 }, { itemId = 4470, count = 2 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 279951, sourceName = "Plague Doctor's Laboratory", spell = 1263001, minSkill = 1, yellow = 300, green = 300, grey = 300, reagents = { { itemId = 4470, count = 2 }, { itemId = 6453, count = 2 }, { itemId = 14530, count = 5 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
      },
    },
    {
      id = "first_aid-cat-2530",
      name = "Bandages",
      order = 10,
      kind = "list",
      items = {
        { itemId = 1251, sourceName = "Linen Bandage", source = "Automatisch", spell = 3275, minSkill = 1, yellow = 30, green = 45, grey = 60, reagents = { { itemId = 2589, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 2581, sourceName = "Heavy Linen Bandage", source = "Trainer", spell = 3276, skill = 40, minSkill = 1, yellow = 50, green = 75, grey = 100, reagents = { { itemId = 2589, count = 2 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 3530, sourceName = "Wool Bandage", source = "Trainer", spell = 3277, skill = 80, minSkill = 1, yellow = 80, green = 115, grey = 150, reagents = { { itemId = 2592, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 3531, sourceName = "Heavy Wool Bandage", source = "Trainer", spell = 3278, skill = 115, minSkill = 1, yellow = 115, green = 150, grey = 185, reagents = { { itemId = 2592, count = 2 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 6450, sourceName = "Silk Bandage", source = "Trainer", spell = 7928, skill = 150, minSkill = 1, yellow = 150, green = 180, grey = 210, reagents = { { itemId = 4306, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 8545, sourceName = "Heavy Mageweave Bandage", spell = 10841, minSkill = 1, yellow = 240, green = 270, grey = 300, reagents = { { itemId = 4338, count = 2 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 14529, sourceName = "Runecloth Bandage", spell = 18629, minSkill = 1, yellow = 260, green = 290, grey = 320, reagents = { { itemId = 14047, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 14530, sourceName = "Heavy Runecloth Bandage", spell = 18630, minSkill = 1, yellow = 290, green = 320, grey = 350, reagents = { { itemId = 14047, count = 2 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 23684, sourceName = "Crystal Infused Bandage", spell = 30021, minSkill = 1, yellow = 300, green = 330, grey = 360, reagents = { { itemId = 23567, count = 1 }, { itemId = 14047, count = 10 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 6451, sourceName = "Heavy Silk Bandage", spell = 7929, minSkill = 180, yellow = 180, green = 210, grey = 240, taughtBy = 16112, taughtName = "Manual: Heavy Silk Bandage", reagents = { { itemId = 4306, count = 2 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 8544, sourceName = "Mageweave Bandage", spell = 10840, minSkill = 210, yellow = 210, green = 240, grey = 270, taughtBy = 16113, taughtName = "Manual: Mageweave Bandage", reagents = { { itemId = 4338, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 232433, sourceName = "Dense Runecloth Bandage", spell = 470349, minSkill = 300, yellow = 315, green = 327, grey = 340, taughtBy = 232434, taughtName = "Manual: Dense Runecloth Bandage", reagents = { { itemId = 14530, count = 2 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
      },
    },
    {
      id = "first_aid-cat-2531",
      name = "Healing Potions",
      order = 10,
      kind = "list",
      items = {
        { itemId = 118, sourceName = "Minor Healing Potion", source = "Trainer", spell = 1244431, skill = 1, minSkill = 1, yellow = 55, green = 75, grey = 95, reagents = { { itemId = 3371, count = 1 }, { itemId = 2678, count = 1 }, { itemId = 2447, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 858, sourceName = "Lesser Healing Potion", source = "Trainer", spell = 1244432, skill = 55, minSkill = 1, yellow = 85, green = 105, grey = 125, reagents = { { itemId = 3371, count = 1 }, { itemId = 2678, count = 2 }, { itemId = 2450, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 929, sourceName = "Healing Potion", source = "Trainer", spell = 1244433, skill = 110, minSkill = 1, yellow = 135, green = 155, grey = 175, reagents = { { itemId = 3372, count = 1 }, { itemId = 2692, count = 1 }, { itemId = 2453, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 1710, sourceName = "Greater Healing Potion", spell = 1244434, minSkill = 155, yellow = 175, green = 195, grey = 215, taughtBy = 255723, taughtName = "Manual: Greater Healing Potion", reagents = { { itemId = 3372, count = 1 }, { itemId = 2692, count = 3 }, { itemId = 3357, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 3928, sourceName = "Superior Healing Potion", spell = 1244435, minSkill = 215, yellow = 230, green = 250, grey = 270, taughtBy = 255725, taughtName = "Manual: Superior Healing Potion", reagents = { { itemId = 8925, count = 1 }, { itemId = 3713, count = 1 }, { itemId = 8838, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 13446, sourceName = "Major Healing Potion", spell = 1244436, minSkill = 275, yellow = 290, green = 310, grey = 330, taughtBy = 255729, taughtName = "Manual: Major Healing Potion", reagents = { { itemId = 8925, count = 1 }, { itemId = 3713, count = 3 }, { itemId = 13464, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
      },
    },
    {
      id = "first_aid-cat-2533",
      name = "Curatives",
      order = 10,
      kind = "list",
      items = {
        { itemId = 6452, sourceName = "Anti-Venom", source = "Trainer", spell = 7934, skill = 80, minSkill = 1, yellow = 80, green = 115, grey = 150, reagents = { { itemId = 1475, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 255716, sourceName = "Simple Poultice", source = "Trainer", spell = 1259342, skill = 90, minSkill = 1, yellow = 90, green = 125, grey = 160, reagents = { { itemId = 3174, count = 1 }, { itemId = 2678, count = 1 }, { itemId = 2723, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 255720, sourceName = "Woolen Tourniquet", source = "Trainer", spell = 1259347, skill = 120, minSkill = 1, yellow = 120, green = 155, grey = 190, reagents = { { itemId = 2592, count = 2 }, { itemId = 2321, count = 2 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 6453, sourceName = "Strong Anti-Venom", spell = 7935, minSkill = 130, yellow = 130, green = 165, grey = 200, taughtBy = 6454, taughtName = "Manual: Strong Anti-Venom", reagents = { { itemId = 1288, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 255717, sourceName = "Clever Poultice", spell = 1259343, minSkill = 140, yellow = 160, green = 190, grey = 220, taughtBy = 255724, taughtName = "Manual: Clever Poultice", reagents = { { itemId = 1468, count = 1 }, { itemId = 3713, count = 1 }, { itemId = 2686, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 255721, sourceName = "Leather Tourniquet", spell = 1259348, minSkill = 200, yellow = 220, green = 250, grey = 280, taughtBy = 255726, taughtName = "Manual: Leather Tourniquet", reagents = { { itemId = 4304, count = 2 }, { itemId = 4291, count = 2 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 255718, sourceName = "Superior Poultice", spell = 1259344, minSkill = 210, yellow = 225, green = 255, grey = 285, taughtBy = 255727, taughtName = "Manual: Superior Poultice", reagents = { { itemId = 7070, count = 1 }, { itemId = 2692, count = 1 }, { itemId = 2596, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 255715, sourceName = "Potent Anti-Venom", spell = 1259341, minSkill = 215, yellow = 230, green = 260, grey = 290, taughtBy = 255728, taughtName = "Manual: Potent Anti-Venom", reagents = { { itemId = 255645, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 255722, sourceName = "Surgical Tourniquet", spell = 1259349, minSkill = 265, yellow = 280, green = 310, grey = 340, taughtBy = 255730, taughtName = "Manual: Surgical Tourniquet", reagents = { { itemId = 8170, count = 2 }, { itemId = 14047, count = 2 }, { itemId = 8343, count = 2 } }, places = { "Trash, Scarlet Monastery: Armory" }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 255719, sourceName = "Powerful Poultice", spell = 1259345, minSkill = 280, yellow = 295, green = 325, grey = 355, taughtBy = 255731, taughtName = "Manual: Powerful Poultice", reagents = { { itemId = 7080, count = 1 }, { itemId = 2692, count = 1 }, { itemId = 2594, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 19440, sourceName = "Powerful Anti-Venom", spell = 23787, minSkill = 300, yellow = 300, green = 330, grey = 360, taughtBy = 19442, taughtName = "Formula: Powerful Anti-Venom", reagents = { { itemId = 19441, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
      },
    },
  },
})
