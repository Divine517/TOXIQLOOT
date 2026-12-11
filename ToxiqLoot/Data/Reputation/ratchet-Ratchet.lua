-- Spyglass MIT, Karl-HeinzSchneider, Commit ac2d0d8cea8d13452c0104b59cb2b03fc6b6be73.
-- Uebernommen aus Spyglass/db/generated/reputation/ratchet.lua. Namen, Quoten und Quellen stehen so in der Quelle.
-- Gegenstandsname und Icon im Spiel kommen vom Client, nicht aus dieser Datei.
local _, ns = ...
ns.Add({
  id = "ratchet",
  category = "reputation",
  name = "Ratchet",
  factionID = 470,
  icon = "Interface\\Icons\\Achievement_Reputation_01",
  proof = "spyglass:ac2d0d8cea8d",
  groups = {
    {
      id = "ratchet-1",
      name = "Friendly",
      nameDe = "Freundlich",
      nameDeProof = "https://www.wowhead.com/forever/de/item=274745",
      order = 0,
      kind = "list",
      items = {
        { itemId = 274740, sourceName = "Quilted Cloak", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 274742, sourceName = "Ratchet Wristwraps", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 274741, sourceName = "Rumpled Kilt", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "ratchet-2",
      name = "Honored",
      nameDe = "Wohlwollend",
      nameDeProof = "https://www.wowhead.com/forever/de/item=270888",
      order = 1,
      kind = "list",
      items = {
        { itemId = 274744, sourceName = "Barrens Basher", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 274743, sourceName = "Defective Samophlange", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "ratchet-3",
      name = "Revered",
      nameDe = "Respektvoll",
      nameDeProof = "https://www.wowhead.com/forever/de/item=274022",
      order = 2,
      kind = "list",
      items = {
        { itemId = 274021, sourceName = "Barrens Headband", standing = "Revered", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
  },
})
