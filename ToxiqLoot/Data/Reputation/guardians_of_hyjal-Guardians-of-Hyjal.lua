-- Spyglass MIT, Karl-HeinzSchneider, Commit ac2d0d8cea8d13452c0104b59cb2b03fc6b6be73.
-- Uebernommen aus Spyglass/db/generated/reputation/guardians_of_hyjal.lua. Namen, Quoten und Quellen stehen so in der Quelle.
-- Gegenstandsname und Icon im Spiel kommen vom Client, nicht aus dieser Datei.
local _, ns = ...
ns.Add({
  id = "guardians_of_hyjal",
  category = "reputation",
  name = "Guardians of Hyjal",
  nameDe = "W\195\164chter des Hyjal",
  nameDeProof = "https://www.wowhead.com/forever/de/faction=2765",
  factionID = 2765,
  icon = "Interface\\Icons\\Achievement_Reputation_01",
  proof = "spyglass:ac2d0d8cea8d",
  groups = {
    {
      id = "guardians_of_hyjal-1",
      name = "Revered",
      nameDe = "Respektvoll",
      nameDeProof = "https://www.wowhead.com/forever/de/item=274022",
      order = 0,
      kind = "list",
      items = {
        { itemId = 274379, sourceName = "Rousing Seed Pod", standing = "Revered", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
    {
      id = "guardians_of_hyjal-2",
      name = "Exalted",
      nameDe = "Ehrf\195\188rchtig",
      nameDeProof = "https://www.wowhead.com/forever/de/item=262765",
      order = 1,
      kind = "list",
      items = {
        { itemId = 274025, sourceName = "Guardians of Hyjal Tabard", standing = "Exalted", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
  },
})
