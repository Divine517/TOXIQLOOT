-- Spyglass MIT, Karl-HeinzSchneider, Commit ac2d0d8cea8d13452c0104b59cb2b03fc6b6be73.
-- Uebernommen aus Spyglass/db/generated/crafting/comprehension.lua. Namen, Quoten und Quellen stehen so in der Quelle.
-- Gegenstandsname und Icon im Spiel kommen vom Client, nicht aus dieser Datei.
local _, ns = ...
ns.Add({
  id = "comprehension",
  category = "crafting",
  name = "Comprehension",
  nameDe = "Verst\195\164ndnis",
  nameDeProof = "https://www.wowhead.com/forever/de/skill=3012",
  proof = "spyglass:ac2d0d8cea8d",
  groups = {
    {
      id = "comprehension-cat-2757",
      name = "Comprehension",
      nameDe = "Verst\195\164ndnis",
      nameDeProof = "https://www.wowhead.com/forever/de/skill=3012",
      order = 1000,
      kind = "list",
      items = {
        { itemId = 277651, sourceName = "Study", spell = 1302508, minSkill = 1, yellow = 0, green = 0, grey = 0, reagents = { { itemId = 17056, count = 1 } }, proof = "spyglass:ac2d0d8cea8d:1.60.1.71139" },
      },
    },
  },
})
