-- Spyglass MIT, Karl-HeinzSchneider, Commit ac2d0d8cea8d13452c0104b59cb2b03fc6b6be73.
-- Uebernommen aus Spyglass/db/generated/reputation/powderfuse.lua. Namen, Quoten und Quellen stehen so in der Quelle.
-- Gegenstandsname und Icon im Spiel kommen vom Client, nicht aus dieser Datei.
local _, ns = ...
ns.Add({
  id = "powderfuse",
  category = "reputation",
  name = "Powderfuse",
  factionID = 2827,
  icon = "Interface\\Icons\\Achievement_Reputation_01",
  proof = "spyglass:ac2d0d8cea8d",
  groups = {
    {
      id = "powderfuse-1",
      name = "Friendly",
      nameDe = "Freundlich",
      nameDeProof = "https://www.wowhead.com/forever/de/item=274745",
      order = 0,
      kind = "list",
      items = {
        { itemId = 276200, sourceName = "Crawler's Clackers", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 276202, sourceName = "Disengagement Ring", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 276201, sourceName = "Misplaced Pantaloons", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "powderfuse-2",
      name = "Honored",
      nameDe = "Wohlwollend",
      nameDeProof = "https://www.wowhead.com/forever/de/item=270888",
      order = 1,
      kind = "list",
      items = {
        { itemId = 276203, sourceName = "Primitive Fishing Pole", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 276204, sourceName = "Thrash's Trash", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "powderfuse-3",
      name = "Revered",
      nameDe = "Respektvoll",
      nameDeProof = "https://www.wowhead.com/forever/de/item=274022",
      order = 2,
      kind = "list",
      items = {
        { itemId = 276199, sourceName = "Haughty Fellow's Monocle", standing = "Revered", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
  },
})
