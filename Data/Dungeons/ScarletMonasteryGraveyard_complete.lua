--[[
  TOXIQLOOT – cleaned dungeon module.
  Derived from ScarletMonasteryGraveyard.lua: removed global AtlasLoot KEYS group (schl_ssel).
  Instance-specific keys remain only if listed under a real boss/group.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "ScarletMonasteryGraveyard",
  category = "dungeons",
  name = "Scharlachrotes Kloster - Friedhof",
  level = {26, 36},
  status = "confirmed",
  source = "AtlasLoot Classic Forever (GPLv2)",
  groups = {
    {
      id = "interrogator_vishas",
      name = "Interrogator Vishas",
      status = "confirmed",
      items = {
        { itemId = 7682, status = "confirmed" },
        { itemId = 7683, status = "confirmed" },
        { itemId = 252513, status = "confirmed" },
        { itemId = 252455, status = "confirmed" },
        { itemId = 274290, status = "confirmed" },
      },
    },
    {
      id = "azshir_the_sleepless",
      name = "Azshir the Sleepless",
      status = "confirmed",
      items = {
        { itemId = 7709, status = "confirmed" },
        { itemId = 7708, status = "confirmed" },
        { itemId = 7731, status = "confirmed" },
        { itemId = 252512, status = "confirmed" },
        { itemId = 252456, status = "confirmed" },
      },
    },
    {
      id = "fallen_champion",
      name = "Fallen Champion",
      status = "confirmed",
      items = {
        { itemId = 7691, status = "confirmed" },
        { itemId = 7690, status = "confirmed" },
        { itemId = 7689, status = "confirmed" },
        { itemId = 252513, status = "confirmed" },
      },
    },
    {
      id = "ironspine",
      name = "Ironspine",
      status = "confirmed",
      items = {
        { itemId = 7688, status = "confirmed" },
        { itemId = 7687, status = "confirmed" },
        { itemId = 7686, status = "confirmed" },
      },
    },
    {
      id = "bloodmage_thalnos",
      name = "Bloodmage Thalnos",
      status = "confirmed",
      items = {
        { itemId = 7685, status = "confirmed" },
        { itemId = 7684, status = "confirmed" },
        { itemId = 252513, status = "confirmed" },
        { itemId = 252455, status = "confirmed" },
        { itemId = 274291, status = "confirmed" },
        { itemId = 252822, status = "confirmed" },
      },
    },
    {
      id = "trash",
      name = "Trash",
      status = "confirmed",
      items = {
        { itemId = 5819, status = "confirmed" },
        { itemId = 7727, status = "confirmed" },
        { itemId = 7728, status = "confirmed" },
        { itemId = 7754, status = "confirmed" },
        { itemId = 10332, status = "confirmed" },
        { itemId = 2262, status = "confirmed" },
        { itemId = 7787, status = "confirmed" },
        { itemId = 7729, status = "confirmed" },
        { itemId = 7761, status = "confirmed" },
        { itemId = 7752, status = "confirmed" },
        { itemId = 8226, status = "confirmed" },
        { itemId = 7786, status = "confirmed" },
        { itemId = 7753, status = "confirmed" },
        { itemId = 7730, status = "confirmed" },
        { itemId = 10328, status = "confirmed" },
        { itemId = 10329, status = "confirmed" },
        { itemId = 10330, status = "confirmed" },
        { itemId = 10331, status = "confirmed" },
        { itemId = 10333, status = "confirmed" },
      },
    },
    {
      id = "scorn",
      name = "Scorn",
      status = "confirmed",
      items = {
        { itemId = 23169, status = "confirmed" },
        { itemId = 23170, status = "confirmed" },
        { itemId = 23168, status = "confirmed" },
      },
    },
    {
      id = "headless_horseman",
      name = "Headless Horseman",
      status = "confirmed",
      items = {
        { itemId = 211817, status = "confirmed" },
        { itemId = 211844, status = "confirmed" },
        { itemId = 211847, status = "confirmed" },
        { itemId = 211850, status = "confirmed" },
        { itemId = 211851, status = "confirmed" },
        { itemId = 33292, status = "confirmed" },
        { itemId = 34068, status = "confirmed" },
        { itemId = 33277, status = "confirmed" },
        { itemId = 37012, status = "confirmed" },
        { itemId = 33182, status = "confirmed" },
        { itemId = 33176, status = "confirmed" },
        { itemId = 33184, status = "confirmed" },
        { itemId = 37011, status = "confirmed" },
        { itemId = 33154, status = "confirmed" },
      },
    },

  },
})
