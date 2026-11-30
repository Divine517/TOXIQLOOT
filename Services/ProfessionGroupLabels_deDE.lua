--[[ German display labels for crafting group names from Data/Crafting/*_effects_v1.lua.
  UI only: group ids, recipe ids and filters keep the raw data names.
  Unmapped names fall through to ns:CraftingGroupLabel (Data/CraftingGroupLabels_deDE.lua),
  already-German names pass through unchanged.
]]
local _, ns = ...

local MAP = {
  -- Leder / Schneiderei: Taschen, Umhänge, Zubehör
  ["Bags"] = "Taschen",
  ["Specialty Bags"] = "Spezialtaschen",
  ["Cloaks"] = "Umhänge",
  ["Armor Kits"] = "Rüstungssets",
  ["Quivers"] = "Köcher",
  ["Ammo Pouches"] = "Munitionsbeutel",

  -- Leder
  ["Leather Helmets"] = "Lederhelme",
  ["Leather Pauldrons"] = "Lederschultern",
  ["Leather Chestguards"] = "Lederbrustschutz",
  ["Leather Bracers"] = "Lederarmschienen",
  ["Leather Gauntlets"] = "Lederhandschuhe",
  ["Leather Belts"] = "Ledergürtel",
  ["Leather Legguards"] = "Lederbeinschützer",
  ["Leather Boots"] = "Lederstiefel",

  -- Kette
  ["Mail Helmets"] = "Kettenhelme",
  ["Mail Pauldrons"] = "Kettenschultern",
  ["Mail Chestguards"] = "Kettenbrustschutz",
  ["Mail Bracers"] = "Kettenarmschienen",
  ["Mail Gauntlets"] = "Kettenhandschuhe",
  ["Mail Belts"] = "Kettengürtel",
  ["Mail Legguards"] = "Kettenbeinschützer",
  ["Mail Boots"] = "Kettenstiefel",

  -- Platte
  ["Plate Helmets"] = "Plattenhelme",
  ["Plate Pauldrons"] = "Plattenschultern",
  ["Plate Chestguards"] = "Plattenbrustschutz",
  ["Plate Bracers"] = "Plattenarmschienen",
  ["Plate Gauntlets"] = "Plattenhandschuhe",
  ["Plate Belts"] = "Plattengürtel",
  ["Plate Legguards"] = "Plattenbeinschützer",
  ["Plate Boots"] = "Plattenstiefel",

  -- Schmiedekunst: Waffen
  ["Weapon Stones"] = "Waffensteine",
  ["Two-Handed Axes"] = "Zweihandäxte",
  ["Two-Handed Maces"] = "Zweihandstreitkolben",
  ["Two-Handed Swords"] = "Zweihandschwerter",
  ["One-Handed Axes"] = "Einhandäxte",
  ["One-Handed Maces"] = "Einhandstreitkolben",
  ["One-Handed Swords"] = "Einhandschwerter",
  ["Polearms"] = "Stangenwaffen",
  ["Daggers"] = "Dolche",
  ["Fist Weapons"] = "Faustwaffen",
  ["Shields"] = "Schilde",
  ["Thrown"] = "Wurfwaffen",
  ["Inert Enchanting Rods"] = "Inerte Verzauberungsstäbe",

  -- Schneiderei
  ["Hoods"] = "Kapuzen",
  ["Spaulders"] = "Schulterstücke",
  ["Robes and Vests"] = "Roben und Westen",
  ["Bracers"] = "Armschienen",
  ["Gloves"] = "Handschuhe",
  ["Belts"] = "Gürtel",
  ["Leggings"] = "Gamaschen",
  ["Shoes"] = "Schuhe",
  ["Shirts"] = "Hemden",
  ["Dressed for the Occasion"] = "Festkleidung",

  -- Ingenieurskunst
  ["Parts"] = "Teile",
  ["Explosives"] = "Sprengstoff",
  ["Fireworks"] = "Feuerwerk",
  ["Consumable Devices"] = "Verbrauchbare Geräte",
  ["Devices"] = "Geräte",
  ["Gadgets"] = "Hilfsmittel",
  ["Pets and Guardians"] = "Haustiere und Wächter",
  ["Cloth Headgear"] = "Stoffkopfschutz",
  ["Leather Headgear"] = "Lederkopfschutz",
  ["Mail Headgear"] = "Kettenkopfschutz",
  ["Plate Headgear"] = "Plattenkopfschutz",
  ["Ranged Weapons"] = "Distanzwaffen",
  ["Scopes"] = "Zielfernrohre",
  ["Ammunition"] = "Munition",

  -- Erste Hilfe
  ["Bandages"] = "Bandagen",
  ["Healing Potions"] = "Heiltränke",
  ["Curatives"] = "Heilmittel",

  -- Bergbau / Gifte
  ["Smelted Bars"] = "Barren",
  ["Poisons"] = "Gifte",

  -- Alchemie: Client-Label „Draughts“ (kein separates DE-Clientwort in Forever-UI)
  ["Draughts"] = "Tränke",
  ["Tränke (Draughts)"] = "Tränke",
}

ns.ProfessionGroupLabels_deDE = MAP

-- Mapped targets pass through unchanged, so labelling twice (Nav + UI) stays stable.
local TARGET = {}
for _, de in pairs(MAP) do TARGET[de] = true end

function ns:ProfessionGroupLabel(name)
  if name == nil or name == "" then return name end
  local de = MAP[name]
  if de then return de end
  if TARGET[name] then return name end
  if type(name) == "string" and ns.CraftingGroupLabel then
    return ns:CraftingGroupLabel(name)
  end
  return name
end
