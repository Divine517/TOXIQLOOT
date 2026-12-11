-- Spyglass MIT, Karl-HeinzSchneider, Commit ac2d0d8cea8d13452c0104b59cb2b03fc6b6be73.
-- Uebernommen aus Spyglass/db/generated/collections/toys.lua. Namen, Quoten und Quellen stehen so in der Quelle.
-- Gegenstandsname und Icon im Spiel kommen vom Client, nicht aus dieser Datei.
local _, ns = ...
ns.Add({
  id = "toys",
  category = "collections",
  name = "Toys",
  icon = "Interface\\Icons\\INV_Misc_Toy_01",
  proof = "spyglass:ac2d0d8cea8d",
  groups = {
    {
      id = "toys-1",
      name = "Toys",
      order = 0,
      kind = "list",
      items = {
        { itemId = 279471, sourceName = "Alcaz Operative Insignia", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 289439, sourceName = "Pouch of Violet Dust", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 284164, sourceName = "Scarlet Hearthstone", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 280740, sourceName = "Shen'dorei Windwell", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 221315, sourceName = "Traveler's Symbols", source = "Quest, Vendor", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 276242, sourceName = "Replica Dartol's Rod of Transformation", source = "Raene's Cleansing (Ashenvale)", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 276896, sourceName = "Everlasting Silvermoon Shimmerwine", source = "A Taste of Home (City of Dalaran)", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 1973, sourceName = "Orb of Deception", source = "Drop", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 276236, sourceName = "Holstered Replica Ironforge Air Rifle", source = "Legacy Reward: Replica Ironforge Air Rifle (The Barrens)", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 270868, sourceName = "Dwarven Tradeskill Signpost", source = "A Quick Craft (Ironforge)", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 288185, sourceName = "Adventurer's Tent", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 18660, sourceName = "World Enlarger", source = "Engineering", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 269900, sourceName = "Centaur Banner Deployment Device", source = "Engineering", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 270870, sourceName = "Orcish Tradeskill Signpost", source = "A Quick Craft (Orgrimmar)", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 13379, sourceName = "Piccolo of the Flaming Fire", source = "Hearthsinger Forresten (Stratholme)", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 21540, sourceName = "Elune's Lantern", source = "Elune's Blessing (Lunar Festival)", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 22728, sourceName = "Steam Tonk Controller", source = "Engineering", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 286573, sourceName = "Unleashed Swarm", proof = "spyglass:ac2d0d8cea8d" },
        { itemId = 17716, sourceName = "Snowmaster 9000", source = "Engineering", proof = "spyglass:ac2d0d8cea8d" },
      },
    },
  },
})
