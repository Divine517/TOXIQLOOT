-- Spyglass MIT, Karl-HeinzSchneider, Commit ac2d0d8cea8d13452c0104b59cb2b03fc6b6be73.
-- Uebernommen aus Spyglass/db/generated/crafting/mining.lua. Namen, Quoten und Quellen stehen so in der Quelle.
-- Gegenstandsname und Icon im Spiel kommen vom Client, nicht aus dieser Datei.
local _, ns = ...
ns.Add({
  id = "mining",
  category = "crafting",
  name = "Mining",
  nameDe = "Bergbau",
  nameDeProof = "https://www.wowhead.com/forever/de/skill=186",
  icon = "Interface\\Icons\\Trade_Mining",
  proof = "spyglass:ac2d0d8cea8d",
  groups = {
    {
      id = "mining-cat-2717",
      name = "Camping",
      order = 1,
      kind = "list",
      items = {
        { itemId = 279960, sourceName = "Lodestone", source = "Trainer", spell = 1230161, skill = 20, minSkill = 1, yellow = 20, green = 20, grey = 20, reagents = { { itemId = 2835, count = 1 }, { itemId = 2840, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 279948, sourceName = "Rock Garden", spell = 1262975, minSkill = 1, yellow = 140, green = 140, grey = 140, reagents = { { itemId = 2838, count = 2 }, { itemId = 2772, count = 1 }, { itemId = 2842, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 279952, sourceName = "Molten Foundry", spell = 1263071, minSkill = 1, yellow = 300, green = 300, grey = 300, reagents = { { itemId = 12359, count = 5 }, { itemId = 12365, count = 2 }, { itemId = 6037, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
      },
    },
    {
      id = "mining-cat-2575",
      name = "Smelted Bars",
      order = 100,
      kind = "list",
      items = {
        { itemId = 2840, sourceName = "Smelt Copper", source = "Automatisch", spell = 2657, minSkill = 1, yellow = 25, green = 47, grey = 70, reagents = { { itemId = 2770, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 3576, sourceName = "Smelt Tin", spell = 3304, minSkill = 1, yellow = 50, green = 62, grey = 75, reagents = { { itemId = 2771, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 2841, sourceName = "Smelt Bronze", spell = 2659, minSkill = 1, yellow = 65, green = 90, grey = 115, reagents = { { itemId = 2840, count = 1 }, { itemId = 3576, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 2842, sourceName = "Smelt Silver", spell = 2658, minSkill = 1, yellow = 100, green = 112, grey = 125, reagents = { { itemId = 2775, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 3575, sourceName = "Smelt Iron", spell = 3307, minSkill = 1, yellow = 130, green = 135, grey = 140, reagents = { { itemId = 2772, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 3859, sourceName = "Smelt Steel", spell = 3569, minSkill = 1, yellow = 165, green = 165, grey = 165, reagents = { { itemId = 3575, count = 1 }, { itemId = 3857, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 3577, sourceName = "Smelt Gold", spell = 3308, minSkill = 1, yellow = 170, green = 177, grey = 185, reagents = { { itemId = 2776, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 3860, sourceName = "Smelt Mithril", spell = 10097, minSkill = 1, yellow = 175, green = 175, grey = 175, reagents = { { itemId = 3858, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 6037, sourceName = "Smelt Truesilver", spell = 10098, minSkill = 1, yellow = 230, green = 230, grey = 230, reagents = { { itemId = 7911, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 11371, sourceName = "Smelt Dark Iron", spell = 14891, minSkill = 1, yellow = 230, green = 230, grey = 230, reagents = { { itemId = 11370, count = 8 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 12359, sourceName = "Smelt Thorium", spell = 16153, minSkill = 1, yellow = 250, green = 250, grey = 250, reagents = { { itemId = 10620, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 249726, sourceName = "Smelt Azerothium", spell = 1249637, minSkill = 1, yellow = 275, green = 275, grey = 275, reagents = { { itemId = 249426, count = 2 }, { itemId = 3857, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 251291, sourceName = "Smelt Heavy Thorium", spell = 1306126, minSkill = 1, yellow = 300, green = 307, grey = 315, reagents = { { itemId = 248815, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 17771, sourceName = "Smelt Elementium", spell = 22967, minSkill = 1, yellow = 310, green = 315, grey = 320, reagents = { { itemId = 18562, count = 1 }, { itemId = 12360, count = 10 }, { itemId = 17010, count = 1 }, { itemId = 18567, count = 3 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
      },
    },
  },
})
