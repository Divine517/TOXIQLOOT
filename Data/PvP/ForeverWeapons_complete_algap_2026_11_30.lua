--[[
  TOXIQLOOT – ForeverWeapons = prior complete extract + 8 IDs from AL data["ForeverWeapons"].
  Missing vs AtlasLootClassic_PvP/data.lua: 272591,272685,272686,272838,278157,278158,278468,278469.
  No invented IDs. Supersedes ForeverWeapons via Registry last-wins.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "ForeverWeapons",
  category = "pvp",
  name = "Forever-Waffen",
  status = "confirmed",
  source = "AtlasLoot Classic Forever PvP CreatePVPPage + data.lua ForeverWeapons gapfill (GPLv2)",
  groups = {
    {
      id = "episch_waffen",
      name = "Episch – Waffen",
      status = "confirmed",
      items = {
        -- prior ForeverWeapons_complete
        { itemId = 272851, status = "confirmed" },
        { itemId = 272848, status = "confirmed" },
        { itemId = 272682, status = "confirmed" },
        { itemId = 272452, status = "confirmed" },
        { itemId = 272693, status = "confirmed" },
        { itemId = 272594, status = "confirmed" },
        { itemId = 272681, status = "confirmed" },
        { itemId = 272858, status = "confirmed" },
        { itemId = 272601, status = "confirmed" },
        { itemId = 272683, status = "confirmed" },
        { itemId = 272593, status = "confirmed" },
        { itemId = 272604, status = "confirmed" },
        { itemId = 272841, status = "confirmed" },
        { itemId = 272596, status = "confirmed" },
        { itemId = 272850, status = "confirmed" },
        { itemId = 272857, status = "confirmed" },
        { itemId = 272856, status = "confirmed" },
        { itemId = 272840, status = "confirmed" },
        { itemId = 272603, status = "confirmed" },
        { itemId = 272849, status = "confirmed" },
        { itemId = 272843, status = "confirmed" },
        { itemId = 272846, status = "confirmed" },
        { itemId = 272595, status = "confirmed" },
        { itemId = 272684, status = "confirmed" },
        { itemId = 272602, status = "confirmed" },
        { itemId = 272842, status = "confirmed" },
        { itemId = 272845, status = "confirmed" },
        { itemId = 272859, status = "confirmed" },
        { itemId = 272599, status = "confirmed" },
        { itemId = 272839, status = "confirmed" },
        { itemId = 272844, status = "confirmed" },
        { itemId = 272592, status = "confirmed" },
        { itemId = 272597, status = "confirmed" },
        { itemId = 272598, status = "confirmed" },
        { itemId = 272847, status = "confirmed" },
        { itemId = 272600, status = "confirmed" },
        -- AL ForeverWeapons gapfill (Alliance extras + Horde extras)
        { itemId = 278157, status = "confirmed" },
        { itemId = 278158, status = "confirmed" },
        { itemId = 278468, status = "confirmed" },
        { itemId = 272838, status = "confirmed" },
        { itemId = 272591, status = "confirmed" },
        { itemId = 272685, status = "confirmed" },
        { itemId = 272686, status = "confirmed" },
        { itemId = 278469, status = "confirmed" },
      },
    },
  },
})
