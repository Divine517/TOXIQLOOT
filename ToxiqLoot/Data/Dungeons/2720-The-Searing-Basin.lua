-- Spyglass MIT, Karl-HeinzSchneider, Commit ac2d0d8cea8d13452c0104b59cb2b03fc6b6be73.
-- Uebernommen aus Spyglass/db/generated/instances.lua + loot. Namen, Quoten und Quellen stehen so in der Quelle.
-- Gegenstandsname und Icon im Spiel kommen vom Client, nicht aus dieser Datei.
local _, ns = ...
ns.Add({
  id = "2720",
  category = "dungeons",
  name = "The Searing Basin",
  nameDe = "Das Sengende Becken",
  nameDeProof = "https://wago.tools/db2/AreaTable?product=wowf&filter[ID]=exact:15159",
  icon = "Interface\\Icons\\Achievement_Dungeon_ClassicDungeonMaster",
  proof = "spyglass:ac2d0d8cea8d:1.60.1.71139",
  groups = {
    {
      id = "3025",
      name = "Testwerk",
      order = 0,
      kind = "boss",
      items = {
      },
    },
  },
})
