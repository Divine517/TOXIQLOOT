-- Spyglass MIT, Karl-HeinzSchneider, Commit ac2d0d8cea8d13452c0104b59cb2b03fc6b6be73.
-- Uebernommen aus Spyglass/db/generated/reputation/theramore_expeditionary_force.lua. Namen, Quoten und Quellen stehen so in der Quelle.
-- Gegenstandsname und Icon im Spiel kommen vom Client, nicht aus dieser Datei.
local _, ns = ...
ns.Add({
  id = "theramore_expeditionary_force",
  category = "reputation",
  name = "Theramore Expeditionary Force",
  nameDe = "Expeditionskorps von Theramore",
  nameDeProof = "https://www.wowhead.com/forever/de/faction=2799",
  factionID = 2799,
  info = "Alliance",
  icon = "Interface\\Icons\\Achievement_Reputation_01",
  proof = "spyglass:ac2d0d8cea8d",
  groups = {
    {
      id = "theramore_expeditionary_force-1",
      name = "Friendly",
      nameDe = "Freundlich",
      nameDeProof = "https://www.wowhead.com/forever/de/item=274745",
      order = 0,
      kind = "list",
      items = {
        { itemId = 271903, sourceName = "Enriched Seal", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 271905, sourceName = "Enriched Seal", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 271904, sourceName = "Volunteer's Lucky Seal", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 271906, sourceName = "Volunteer's Lucky Seal", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "theramore_expeditionary_force-2",
      name = "Honored",
      nameDe = "Wohlwollend",
      nameDeProof = "https://www.wowhead.com/forever/de/item=270888",
      order = 1,
      kind = "list",
      items = {
        { itemId = 271913, sourceName = "Militant's Band", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 271914, sourceName = "Militant's Band", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 271915, sourceName = "Militant's Band", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 271916, sourceName = "Militant's Band", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 271917, sourceName = "Seal of the Expedition", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 271918, sourceName = "Seal of the Expedition", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 271919, sourceName = "Seal of the Expedition", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 271920, sourceName = "Seal of the Expedition", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 271908, sourceName = "Theramore Signet", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 271909, sourceName = "Theramore Signet", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 271910, sourceName = "Theramore Signet", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 271911, sourceName = "Theramore Signet", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "theramore_expeditionary_force-3",
      name = "Exalted",
      nameDe = "Ehrf\195\188rchtig",
      nameDeProof = "https://www.wowhead.com/forever/de/item=262765",
      order = 2,
      kind = "list",
      items = {
        { itemId = 276504, sourceName = "Theramore Battle Tabard", standing = "Exalted", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 271940, sourceName = "Theramore Gauntlets", standing = "Exalted", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 271941, sourceName = "Theramore Gauntlets", standing = "Exalted", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 271945, sourceName = "Theramore Handwraps", standing = "Exalted", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 271946, sourceName = "Theramore Handwraps", standing = "Exalted", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 271955, sourceName = "Theramore Pauldrons", standing = "Exalted", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
  },
})
