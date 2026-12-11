-- Spyglass MIT, Karl-HeinzSchneider, Commit ac2d0d8cea8d13452c0104b59cb2b03fc6b6be73.
-- Uebernommen aus Spyglass/db/generated/crafting/skinning.lua. Namen, Quoten und Quellen stehen so in der Quelle.
-- Gegenstandsname und Icon im Spiel kommen vom Client, nicht aus dieser Datei.
local _, ns = ...
ns.Add({
  id = "skinning",
  category = "crafting",
  name = "Skinning",
  nameDe = "K\195\188rschnerei",
  nameDeProof = "https://www.wowhead.com/forever/de/skill=393",
  icon = "Interface\\Icons\\INV_Misc_Pelt_Wolf_01",
  proof = "spyglass:ac2d0d8cea8d",
  groups = {
    {
      id = "skinning-cat-2718",
      name = "Camping",
      order = 1,
      kind = "list",
      items = {
        { itemId = 279979, sourceName = "Camp Chair", spell = 1229517, minSkill = 1, yellow = 20, green = 20, grey = 20, reagents = { { itemId = 2318, count = 3 }, { itemId = 4470, count = 2 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 279969, sourceName = "Field Guide", spell = 1262985, minSkill = 1, yellow = 140, green = 140, grey = 140, reagents = { { itemId = 2319, count = 3 }, { itemId = 5784, count = 2 }, { itemId = 2321, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 279938, sourceName = "Trapper's Workbench", spell = 1262982, minSkill = 1, yellow = 300, green = 300, grey = 300, reagents = { { itemId = 4470, count = 2 }, { itemId = 4234, count = 4 }, { itemId = 3575, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
      },
    },
  },
})
