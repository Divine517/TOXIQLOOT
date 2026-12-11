-- Spyglass MIT, Karl-HeinzSchneider, Commit ac2d0d8cea8d13452c0104b59cb2b03fc6b6be73.
-- Uebernommen aus Spyglass/db/generated/reputation/barkskin_burrow.lua. Namen, Quoten und Quellen stehen so in der Quelle.
-- Gegenstandsname und Icon im Spiel kommen vom Client, nicht aus dieser Datei.
local _, ns = ...
ns.Add({
  id = "barkskin_burrow",
  category = "reputation",
  name = "Barkskin Burrow",
  nameDe = "Bau der Baumrindenfurbolgs",
  nameDeProof = "https://www.wowhead.com/forever/de/faction=2747",
  factionID = 2747,
  icon = "Interface\\Icons\\Achievement_Reputation_01",
  proof = "spyglass:ac2d0d8cea8d",
  groups = {
    {
      id = "barkskin_burrow-1",
      name = "Friendly",
      nameDe = "Freundlich",
      nameDeProof = "https://www.wowhead.com/forever/de/item=274745",
      order = 0,
      kind = "list",
      items = {
        { itemId = 274415, sourceName = "Recipe: Sweetpaw Jam", standing = "Friendly", costs = { { amount = 5, item = 263439 } }, proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "barkskin_burrow-2",
      name = "Honored",
      nameDe = "Wohlwollend",
      nameDeProof = "https://www.wowhead.com/forever/de/item=270888",
      order = 1,
      kind = "list",
      items = {
        { itemId = 254134, sourceName = "Pattern: Mooncloth Reagent Bag", standing = "Honored", costs = { { amount = 10, item = 263439 } }, proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 262801, sourceName = "Barkskin Satchel", standing = "Honored", costs = { { amount = 15, item = 263439 } }, proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 274424, sourceName = "Formula: Enchant Gloves - Lotus Claw", standing = "Honored", costs = { { amount = 10, item = 263439 } }, proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "barkskin_burrow-3",
      name = "Revered",
      nameDe = "Respektvoll",
      nameDeProof = "https://www.wowhead.com/forever/de/item=274022",
      order = 2,
      kind = "list",
      items = {
        { itemId = 274417, sourceName = "Barkskin Baubles", standing = "Revered", costs = { { amount = 10, item = 263439 } }, proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 274418, sourceName = "Burrow Barricade", standing = "Revered", costs = { { amount = 10, item = 263439 } }, proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 274419, sourceName = "Bear Poking Stick", standing = "Revered", costs = { { amount = 20, item = 263439 } }, proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 274420, sourceName = "Wisepaw Totem", standing = "Revered", costs = { { amount = 20, item = 263439 } }, proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "barkskin_burrow-4",
      name = "Exalted",
      nameDe = "Ehrf\195\188rchtig",
      nameDeProof = "https://www.wowhead.com/forever/de/item=262765",
      order = 3,
      kind = "list",
      items = {
        { itemId = 13517, sourceName = "Recipe: Alchemist's Stone", standing = "Exalted", costs = { { amount = 10, item = 263439 } }, proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 268873, sourceName = "Defender of the Barkskin", standing = "Exalted", costs = { { amount = 25, item = 263439 } }, proof = "spyglass:ac2d0d8cea8d" },
      },
    },
  },
})
