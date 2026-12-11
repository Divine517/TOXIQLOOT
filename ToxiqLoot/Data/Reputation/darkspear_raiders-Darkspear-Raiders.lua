-- Spyglass MIT, Karl-HeinzSchneider, Commit ac2d0d8cea8d13452c0104b59cb2b03fc6b6be73.
-- Uebernommen aus Spyglass/db/generated/reputation/darkspear_raiders.lua. Namen, Quoten und Quellen stehen so in der Quelle.
-- Gegenstandsname und Icon im Spiel kommen vom Client, nicht aus dieser Datei.
local _, ns = ...
ns.Add({
  id = "darkspear_raiders",
  category = "reputation",
  name = "Darkspear Raiders",
  nameDe = "Darkspear-R\195\164uber",
  nameDeProof = "https://www.wowhead.com/forever/de/faction=2798",
  factionID = 2798,
  info = "Horde",
  icon = "Interface\\Icons\\Achievement_Reputation_01",
  proof = "spyglass:ac2d0d8cea8d",
  groups = {
    {
      id = "darkspear_raiders-1",
      name = "Friendly",
      nameDe = "Freundlich",
      nameDeProof = "https://www.wowhead.com/forever/de/item=274745",
      order = 0,
      kind = "list",
      items = {
        { itemId = 272059, sourceName = "Darkspear Voodoo Seal", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 272061, sourceName = "Darkspear Voodoo Seal", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 272060, sourceName = "Relentless Raider's Seal", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 272062, sourceName = "Relentless Raider's Seal", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "darkspear_raiders-2",
      name = "Honored",
      nameDe = "Wohlwollend",
      nameDeProof = "https://www.wowhead.com/forever/de/item=270888",
      order = 1,
      kind = "list",
      items = {
        { itemId = 272068, sourceName = "Darkspear Signet", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 272069, sourceName = "Darkspear Signet", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 272070, sourceName = "Darkspear Signet", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 272071, sourceName = "Darkspear Signet", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 272072, sourceName = "Darkspear Warding Pendant", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 272073, sourceName = "Darkspear Warding Pendant", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 272074, sourceName = "Darkspear Warding Pendant", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 272075, sourceName = "Darkspear Warding Pendant", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 272064, sourceName = "Insurgent's Band", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 272065, sourceName = "Insurgent's Band", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 272066, sourceName = "Insurgent's Band", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 272067, sourceName = "Insurgent's Band", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "darkspear_raiders-3",
      name = "Exalted",
      nameDe = "Ehrf\195\188rchtig",
      nameDeProof = "https://www.wowhead.com/forever/de/item=262765",
      order = 2,
      kind = "list",
      items = {
        { itemId = 276502, sourceName = "Darkspear Battle Tabard", standing = "Exalted", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 272105, sourceName = "Darkspear Pauldrons", standing = "Exalted", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 272095, sourceName = "Raider Gauntlets", standing = "Exalted", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 272096, sourceName = "Raider Gauntlets", standing = "Exalted", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 272097, sourceName = "Raider Handwraps", standing = "Exalted", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 272098, sourceName = "Raider Handwraps", standing = "Exalted", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
  },
})
