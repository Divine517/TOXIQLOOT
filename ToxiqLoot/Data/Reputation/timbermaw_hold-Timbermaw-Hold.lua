-- Spyglass MIT, Karl-HeinzSchneider, Commit ac2d0d8cea8d13452c0104b59cb2b03fc6b6be73.
-- Uebernommen aus Spyglass/db/generated/reputation/timbermaw_hold.lua. Namen, Quoten und Quellen stehen so in der Quelle.
-- Gegenstandsname und Icon im Spiel kommen vom Client, nicht aus dieser Datei.
local _, ns = ...
ns.Add({
  id = "timbermaw_hold",
  category = "reputation",
  name = "Timbermaw Hold",
  nameDe = "Holzschlundfeste",
  nameDeProof = "https://www.wowhead.com/forever/de/faction=576",
  factionID = 576,
  icon = "Interface\\Icons\\Achievement_Reputation_01",
  proof = "spyglass:ac2d0d8cea8d",
  groups = {
    {
      id = "timbermaw_hold-1",
      name = "Friendly",
      nameDe = "Freundlich",
      nameDeProof = "https://www.wowhead.com/forever/de/item=274745",
      order = 0,
      kind = "list",
      items = {
        { itemId = 22392, sourceName = "Formula: Enchant 2H Weapon - Agility", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 20253, sourceName = "Pattern: Warbear Harness", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 20254, sourceName = "Pattern: Warbear Woolies", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 13484, sourceName = "Recipe: Transmute Earth to Water", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "timbermaw_hold-2",
      name = "Honored",
      nameDe = "Wohlwollend",
      nameDeProof = "https://www.wowhead.com/forever/de/item=270888",
      order = 1,
      kind = "list",
      items = {
        { itemId = 19445, sourceName = "Formula: Enchant Weapon - Agility", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 19202, sourceName = "Pattern: Heavy Timbermaw Belt", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 19326, sourceName = "Pattern: Might of the Timbermaw", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 19215, sourceName = "Pattern: Wisdom of the Timbermaw", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "timbermaw_hold-3",
      name = "Revered",
      nameDe = "Respektvoll",
      nameDeProof = "https://www.wowhead.com/forever/de/item=274022",
      order = 2,
      kind = "list",
      items = {
        { itemId = 228982, sourceName = "Formula: Enchant Shield - Law of Nature", standing = "Revered", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 19204, sourceName = "Pattern: Heavy Timbermaw Boots", standing = "Revered", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 19218, sourceName = "Pattern: Mantle of the Timbermaw", standing = "Revered", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 19327, sourceName = "Pattern: Timbermaw Brawlers", standing = "Revered", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 251470, sourceName = "Plans: Bagh Nakh", standing = "Revered", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 251469, sourceName = "Plans: Stormcarver", standing = "Revered", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "timbermaw_hold-4",
      name = "Exalted",
      nameDe = "Ehrf\195\188rchtig",
      nameDeProof = "https://www.wowhead.com/forever/de/item=262765",
      order = 3,
      kind = "list",
      items = {
        { itemId = 21326, sourceName = "Defender of the Timbermaw", standing = "Exalted", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
  },
})
