-- Spyglass MIT, Karl-HeinzSchneider, Commit ac2d0d8cea8d13452c0104b59cb2b03fc6b6be73.
-- Uebernommen aus Spyglass/db/generated/crafting/herbalism.lua. Namen, Quoten und Quellen stehen so in der Quelle.
-- Gegenstandsname und Icon im Spiel kommen vom Client, nicht aus dieser Datei.
local _, ns = ...
ns.Add({
  id = "herbalism",
  category = "crafting",
  name = "Herbalism",
  nameDe = "Kr\195\164uterkunde",
  nameDeProof = "https://www.wowhead.com/forever/de/skill=182",
  icon = "Interface\\Icons\\Trade_Herbalism",
  proof = "spyglass:ac2d0d8cea8d",
  groups = {
    {
      id = "herbalism-cat-2716",
      name = "Camping",
      order = 1,
      kind = "list",
      items = {
        { itemId = 279962, sourceName = "Incense Candle", spell = 1229705, minSkill = 1, yellow = 20, green = 20, grey = 20, reagents = { { itemId = 2447, count = 1 }, { itemId = 765, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 279964, sourceName = "Greenhouse", spell = 1262980, minSkill = 1, yellow = 140, green = 140, grey = 140, reagents = { { itemId = 4470, count = 2 }, { itemId = 8836, count = 1 }, { itemId = 8831, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 279947, sourceName = "Seed Hybridizer", spell = 1263070, minSkill = 1, yellow = 300, green = 300, grey = 300, reagents = { { itemId = 13465, count = 4 }, { itemId = 8925, count = 1 }, { itemId = 14047, count = 2 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
      },
    },
  },
})
