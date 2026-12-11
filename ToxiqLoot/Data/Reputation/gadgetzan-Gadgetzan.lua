-- Spyglass MIT, Karl-HeinzSchneider, Commit ac2d0d8cea8d13452c0104b59cb2b03fc6b6be73.
-- Uebernommen aus Spyglass/db/generated/reputation/gadgetzan.lua. Namen, Quoten und Quellen stehen so in der Quelle.
-- Gegenstandsname und Icon im Spiel kommen vom Client, nicht aus dieser Datei.
local _, ns = ...
ns.Add({
  id = "gadgetzan",
  category = "reputation",
  name = "Gadgetzan",
  factionID = 369,
  icon = "Interface\\Icons\\Achievement_Reputation_01",
  proof = "spyglass:ac2d0d8cea8d",
  groups = {
    {
      id = "gadgetzan-1",
      name = "Friendly",
      nameDe = "Freundlich",
      nameDeProof = "https://www.wowhead.com/forever/de/item=274745",
      order = 0,
      kind = "list",
      items = {
        { itemId = 274750, sourceName = "Reflective Wristguards", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 274752, sourceName = "Sandstorm Cover", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 274751, sourceName = "Sunburn Spaulders", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "gadgetzan-2",
      name = "Honored",
      nameDe = "Wohlwollend",
      nameDeProof = "https://www.wowhead.com/forever/de/item=270888",
      order = 1,
      kind = "list",
      items = {
        { itemId = 274753, sourceName = "Jhordy's Misplaced Screwdriver", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 274754, sourceName = "Suspicious Spare Part", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "gadgetzan-3",
      name = "Revered",
      nameDe = "Respektvoll",
      nameDeProof = "https://www.wowhead.com/forever/de/item=274022",
      order = 2,
      kind = "list",
      items = {
        { itemId = 274023, sourceName = "Stolen Wastewander Cowl", standing = "Revered", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
  },
})
