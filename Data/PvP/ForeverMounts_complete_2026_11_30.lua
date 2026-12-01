--[[
  TOXIQLOOT – Forever PvP mounts (GPLv2 AtlasLoot Classic Forever).
  Fills empty ForeverMounts stub. IDs from AtlasLootClassic_PvP/data.lua data["ForeverMounts"].
  Same 10 IDs as classic PvPMounts; no invented IDs.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "ForeverMounts",
  category = "pvp",
  name = "Forever-Reittiere",
  status = "confirmed",
  source = "AtlasLoot Classic Forever PvP data.lua ForeverMounts (GPLv2)",
  groups = {
    {
      id = "alliance",
      name = "Allianz",
      status = "confirmed",
      items = {
        { itemId = 19030, status = "confirmed" }, -- Stormpike Battle Charger
        { itemId = 18244, status = "confirmed" }, -- Black War Ram
        { itemId = 18243, status = "confirmed" }, -- Black Battlestrider
        { itemId = 18241, status = "confirmed" }, -- Black War Steed Bridle
        { itemId = 18242, status = "confirmed" }, -- Reins of the Black War Tiger
      },
    },
    {
      id = "horde",
      name = "Horde",
      status = "confirmed",
      items = {
        { itemId = 19029, status = "confirmed" }, -- Horn of the Frostwolf Howler
        { itemId = 18245, status = "confirmed" }, -- Horn of the Black War Wolf
        { itemId = 18247, status = "confirmed" }, -- Black War Kodo
        { itemId = 18246, status = "confirmed" }, -- Whistle of the Black War Raptor
        { itemId = 18248, status = "confirmed" }, -- Red Skeletal Warhorse
      },
    },
  },
})
