-- Spyglass MIT, Karl-HeinzSchneider, Commit ac2d0d8cea8d13452c0104b59cb2b03fc6b6be73.
-- Uebernommen aus Spyglass/db/generated/crafting/fishing.lua. Namen, Quoten und Quellen stehen so in der Quelle.
-- Gegenstandsname und Icon im Spiel kommen vom Client, nicht aus dieser Datei.
local _, ns = ...
ns.Add({
  id = "fishing",
  category = "crafting",
  name = "Fishing",
  nameDe = "Angeln",
  nameDeProof = "https://www.wowhead.com/forever/de/skill=356",
  icon = "Interface\\Icons\\Trade_Fishing",
  proof = "spyglass:ac2d0d8cea8d",
  groups = {
    {
      id = "fishing-cat-2715",
      name = "Camping",
      order = 1,
      kind = "list",
      items = {
        { itemId = 279967, sourceName = "Fish Bowl", source = "Trainer", spell = 1229745, skill = 20, minSkill = 1, yellow = 20, green = 20, grey = 20, reagents = { { itemId = 6291, count = 1 }, { itemId = 3371, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 279965, sourceName = "Fishing Rack", spell = 1262990, minSkill = 1, yellow = 140, green = 140, grey = 140, reagents = { { itemId = 4470, count = 2 }, { itemId = 8925, count = 1 }, { itemId = 8365, count = 2 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
        { itemId = 279966, sourceName = "Fishing Hut", spell = 1262998, minSkill = 1, yellow = 300, green = 300, grey = 300, reagents = { { itemId = 4470, count = 5 }, { itemId = 14048, count = 2 }, { itemId = 273295, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
      },
    },
  },
})
