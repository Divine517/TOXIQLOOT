-- Spyglass MIT, Karl-HeinzSchneider, Commit ac2d0d8cea8d13452c0104b59cb2b03fc6b6be73.
-- Uebernommen aus Spyglass/db/generated/reputation/azeroth_commerce_authority.lua. Namen, Quoten und Quellen stehen so in der Quelle.
-- Gegenstandsname und Icon im Spiel kommen vom Client, nicht aus dieser Datei.
local _, ns = ...
ns.Add({
  id = "azeroth_commerce_authority",
  category = "reputation",
  name = "Azeroth Commerce Authority",
  nameDe = "Handelskommission von Azeroth",
  nameDeProof = "https://www.wowhead.com/forever/de/faction=2586",
  factionID = 2586,
  info = "Alliance",
  icon = "Interface\\Icons\\Achievement_Reputation_01",
  proof = "spyglass:ac2d0d8cea8d",
  groups = {
    {
      id = "azeroth_commerce_authority-1",
      name = "Honored",
      nameDe = "Wohlwollend",
      nameDeProof = "https://www.wowhead.com/forever/de/item=270888",
      order = 0,
      kind = "list",
      items = {
        { itemId = 270888, sourceName = "Advertising License Application", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "azeroth_commerce_authority-2",
      name = "Exalted",
      nameDe = "Ehrf\195\188rchtig",
      nameDeProof = "https://www.wowhead.com/forever/de/item=262765",
      order = 1,
      kind = "list",
      items = {
        { itemId = 262765, sourceName = "Azeroth Commerce Authority Tabard", standing = "Exalted", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 280449, sourceName = "Skyborne Tabard", standing = "Exalted", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
  },
})
