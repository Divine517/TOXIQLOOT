-- Spyglass MIT, Karl-HeinzSchneider, Commit ac2d0d8cea8d13452c0104b59cb2b03fc6b6be73.
-- Uebernommen aus Spyglass/db/generated/reputation/the_watchers.lua. Namen, Quoten und Quellen stehen so in der Quelle.
-- Gegenstandsname und Icon im Spiel kommen vom Client, nicht aus dieser Datei.
local _, ns = ...
ns.Add({
  id = "the_watchers",
  category = "reputation",
  name = "The Watchers",
  nameDe = "Die Beh\195\188ter",
  nameDeProof = "https://www.wowhead.com/forever/de/faction=2819",
  factionID = 2819,
  icon = "Interface\\Icons\\Achievement_Reputation_01",
  proof = "spyglass:ac2d0d8cea8d",
  groups = {
    {
      id = "the_watchers-1",
      name = "Friendly",
      nameDe = "Freundlich",
      nameDeProof = "https://www.wowhead.com/forever/de/item=274745",
      order = 0,
      kind = "list",
      items = {
        { itemId = 275969, sourceName = "Initiate's Signet of Brilliance", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 275968, sourceName = "Initiate's Signet of Ferocity", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 275971, sourceName = "Initiate's Signet of Vigilance", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 275970, sourceName = "Initiate's Signet of Resolve", standing = "Friendly", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "the_watchers-2",
      name = "Honored",
      nameDe = "Wohlwollend",
      nameDeProof = "https://www.wowhead.com/forever/de/item=270888",
      order = 1,
      kind = "list",
      items = {
        { itemId = 275973, sourceName = "Tracker's Signet of Brilliance", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 275972, sourceName = "Tracker's Signet of Ferocity", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 277153, sourceName = "Intricate Filigree", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 277519, sourceName = "Nelanna's Enchanted Jewel", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 275975, sourceName = "Tracker's Signet of Vigilance", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 275974, sourceName = "Tracker's Signet of Resolve", standing = "Honored", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "the_watchers-3",
      name = "Revered",
      nameDe = "Respektvoll",
      nameDeProof = "https://www.wowhead.com/forever/de/item=274022",
      order = 2,
      kind = "list",
      items = {
        { itemId = 275977, sourceName = "Watcher's Signet of Brilliance", standing = "Revered", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 275976, sourceName = "Watcher's Signet of Ferocity", standing = "Revered", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 275980, sourceName = "Watcher's Signet of Vigilance", standing = "Revered", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 275979, sourceName = "Watcher's Signet of Resolve", standing = "Revered", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "the_watchers-4",
      name = "Exalted",
      nameDe = "Ehrf\195\188rchtig",
      nameDeProof = "https://www.wowhead.com/forever/de/item=262765",
      order = 3,
      kind = "list",
      items = {
        { itemId = 275982, sourceName = "Warden's Signet of Brilliance", standing = "Exalted", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 275981, sourceName = "Warden's Signet of Ferocity", standing = "Exalted", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 275984, sourceName = "Warden's Signet of Vigilance", standing = "Exalted", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 275983, sourceName = "Warden's Signet of Resolve", standing = "Exalted", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
  },
})
