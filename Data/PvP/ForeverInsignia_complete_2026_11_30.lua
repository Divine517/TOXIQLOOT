--[[
  TOXIQLOOT – Forever-Insignien filled from AtlasLoot Insignia (GPLv2).
  AL has no separate ForeverInsignia table; prior ForeverInsignia_* stubs were empty.
  IDs from AtlasLootClassic_PvP/data.lua data["Insignia"] — no invented IDs.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "ForeverInsignia",
  category = "pvp",
  name = "Forever-Insignien",
  status = "confirmed",
  source = "AtlasLoot Classic Forever PvP data.lua Insignia (GPLv2)",
  groups = {
    {
      id = "alliance",
      name = "Allianz",
      status = "confirmed",
      items = {
        { itemId = 18854, status = "confirmed" }, -- Warrior
        { itemId = 18856, status = "confirmed" }, -- Hunter
        { itemId = 18857, status = "confirmed" }, -- Rogue
        { itemId = 18858, status = "confirmed" }, -- Warlock
        { itemId = 18862, status = "confirmed" }, -- Priest
        { itemId = 18863, status = "confirmed" }, -- Druid
        { itemId = 18864, status = "confirmed" }, -- Paladin
        { itemId = 18859, status = "confirmed" }, -- Mage
      },
    },
    {
      id = "horde",
      name = "Horde",
      status = "confirmed",
      items = {
        { itemId = 18834, status = "confirmed" }, -- Warrior
        { itemId = 18846, status = "confirmed" }, -- Hunter
        { itemId = 18849, status = "confirmed" }, -- Rogue
        { itemId = 18852, status = "confirmed" }, -- Warlock
        { itemId = 18851, status = "confirmed" }, -- Priest
        { itemId = 18853, status = "confirmed" }, -- Druid
        { itemId = 18845, status = "confirmed" }, -- Shaman
        { itemId = 18850, status = "confirmed" }, -- Mage
      },
    },
  },
})
