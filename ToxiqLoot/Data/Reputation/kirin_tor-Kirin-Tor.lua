-- Spyglass MIT, Karl-HeinzSchneider, Commit ac2d0d8cea8d13452c0104b59cb2b03fc6b6be73.
-- Uebernommen aus Spyglass/db/generated/reputation/kirin_tor.lua. Namen, Quoten und Quellen stehen so in der Quelle.
-- Gegenstandsname und Icon im Spiel kommen vom Client, nicht aus dieser Datei.
local _, ns = ...
ns.Add({
  id = "kirin_tor",
  category = "reputation",
  name = "Kirin Tor",
  factionID = 2740,
  icon = "Interface\\Icons\\Achievement_Reputation_01",
  proof = "spyglass:ac2d0d8cea8d",
  groups = {
    {
      id = "kirin_tor-1",
      name = "Friendly",
      nameDe = "Freundlich",
      nameDeProof = "https://www.wowhead.com/forever/de/item=274745",
      order = 0,
      kind = "list",
      items = {
        { itemId = 276986, sourceName = "Pattern: Azure Gustwoven Hood", standing = "Friendly", side = "Alliance", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 276987, sourceName = "Pattern: Azure Gustwoven Spaulders", standing = "Friendly", side = "Alliance", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 276990, sourceName = "Pattern: Azure Stormsewn Cowl", standing = "Friendly", side = "Alliance", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 276991, sourceName = "Pattern: Azure Stormsewn Epaulets", standing = "Friendly", side = "Alliance", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 276988, sourceName = "Pattern: Azure Windraveled Cover", standing = "Friendly", side = "Alliance", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 276989, sourceName = "Pattern: Azure Windraveled Drapes", standing = "Friendly", side = "Alliance", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 276984, sourceName = "Plans: Azure Skyforged Helm", standing = "Friendly", side = "Alliance", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 276985, sourceName = "Plans: Azure Skyforged Pauldrons", standing = "Friendly", side = "Alliance", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "kirin_tor-2",
      name = "Exalted",
      nameDe = "Ehrf\195\188rchtig",
      nameDeProof = "https://www.wowhead.com/forever/de/item=262765",
      order = 1,
      kind = "list",
      items = {
        { itemId = 285327, sourceName = "Kirin Tor Tabard", standing = "Exalted", side = "Alliance", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
  },
})
