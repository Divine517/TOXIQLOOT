-- Spyglass MIT, Karl-HeinzSchneider, Commit ac2d0d8cea8d13452c0104b59cb2b03fc6b6be73.
-- Uebernommen aus Spyglass/db/generated/reputation/everlook.lua. Namen, Quoten und Quellen stehen so in der Quelle.
-- Gegenstandsname und Icon im Spiel kommen vom Client, nicht aus dieser Datei.
local _, ns = ...
ns.Add({
  id = "everlook",
  category = "reputation",
  name = "Everlook",
  factionID = 577,
  icon = "Interface\\Icons\\Achievement_Reputation_01",
  proof = "spyglass:ac2d0d8cea8d",
  groups = {
    {
      id = "everlook-1",
      name = "Friendly",
      nameDe = "Freundlich",
      nameDeProof = "https://www.wowhead.com/forever/de/item=274745",
      order = 0,
      kind = "list",
      items = {
        { itemId = 274758, sourceName = "Coldmetal Guard", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 274756, sourceName = "Impractical Headwarmer", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 274755, sourceName = "Steamwheedle Grips", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 274757, sourceName = "Substandard Belt Chain", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "everlook-2",
      name = "Honored",
      nameDe = "Wohlwollend",
      nameDeProof = "https://www.wowhead.com/forever/de/item=270888",
      order = 1,
      kind = "list",
      items = {
        { itemId = 274760, sourceName = "Everlook Delivery Bot", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 274759, sourceName = "Everlook Pathcarver", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 274761, sourceName = "Parachute-Priest Pager", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "everlook-3",
      name = "Revered",
      nameDe = "Respektvoll",
      nameDeProof = "https://www.wowhead.com/forever/de/item=274022",
      order = 2,
      kind = "list",
      items = {
        { itemId = 274024, sourceName = "Fizzbolt's Fashionable Fedora", standing = "Revered", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
  },
})
