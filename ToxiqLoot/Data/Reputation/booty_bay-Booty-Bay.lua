-- Spyglass MIT, Karl-HeinzSchneider, Commit ac2d0d8cea8d13452c0104b59cb2b03fc6b6be73.
-- Uebernommen aus Spyglass/db/generated/reputation/booty_bay.lua. Namen, Quoten und Quellen stehen so in der Quelle.
-- Gegenstandsname und Icon im Spiel kommen vom Client, nicht aus dieser Datei.
local _, ns = ...
ns.Add({
  id = "booty_bay",
  category = "reputation",
  name = "Booty Bay",
  factionID = 21,
  icon = "Interface\\Icons\\Achievement_Reputation_01",
  proof = "spyglass:ac2d0d8cea8d",
  groups = {
    {
      id = "booty_bay-1",
      name = "Friendly",
      nameDe = "Freundlich",
      nameDeProof = "https://www.wowhead.com/forever/de/item=274745",
      order = 0,
      kind = "list",
      items = {
        { itemId = 274745, sourceName = "Deckswabber's Mitts", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 274746, sourceName = "Sea Giant's Toe Ring", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 274747, sourceName = "Soggy Boots", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "booty_bay-2",
      name = "Honored",
      nameDe = "Wohlwollend",
      nameDeProof = "https://www.wowhead.com/forever/de/item=270888",
      order = 1,
      kind = "list",
      items = {
        { itemId = 274748, sourceName = "Booty Bay Bruiser's Buckshot", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 274749, sourceName = "Souvenir Sea Shell", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "booty_bay-3",
      name = "Revered",
      nameDe = "Respektvoll",
      nameDeProof = "https://www.wowhead.com/forever/de/item=274022",
      order = 2,
      kind = "list",
      items = {
        { itemId = 274022, sourceName = "Tough Guy's Eyepatch", standing = "Revered", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
  },
})
