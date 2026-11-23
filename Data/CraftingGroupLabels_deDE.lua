--[[ Display labels for crafting group names (UI only; does not change IDs). ]]
local _, ns = ...

local EXACT = {
  ["Oil"] = "Öle",
  ["Bag"] = "Taschen",
  ["Fishing Pole"] = "Angelruten",
  ["Fishes"] = "Fische",
  ["Shields"] = "Schilde",
  ["Smelting"] = "Schmelzen",
  ["Poisons"] = "Gifte",
  ["Special"] = "Spezial",
  ["Stamina"] = "Ausdauer",
  ["Intellect"] = "Intelligenz",
  ["Agility"] = "Beweglichkeit",
  ["Strength"] = "Stärke",
  ["Spirit"] = "Willenskraft",
  ["Stamina – Spirit"] = "Ausdauer – Willenskraft",
  ["Mana Per 5 Sec."] = "Mana alle 5 Sek.",
  ["Health Per 5 Sec."] = "Gesundheit alle 5 Sek.",
  ["Apprentice"] = "Lehrling",
  ["Journeyman"] = "Geselle",
  ["Expert"] = "Experte",
  ["Artisan"] = "Fachmann",
  ["2H Weapon – Verbesserungen"] = "Zweihandwaffenverzauberungen",
  ["2H Weapon - Verbesserungen"] = "Zweihandwaffenverzauberungen",
  ["Waffe – Verbesserungen"] = "Waffenverzauberungen",
  ["Waffe - Verbesserungen"] = "Waffenverzauberungen",
  ["Umhang – Verbesserungen"] = "Umhangverzauberungen",
  ["Brust – Verbesserungen"] = "Brustverzauberungen",
  ["Füße – Verbesserungen"] = "Stiefelverzauberungen",
  ["Hände – Verbesserungen"] = "Handschuhverzauberungen",
  ["Schild – Verbesserungen"] = "Schildverzauberungen",
  ["Handgelenke – Verbesserungen"] = "Armschienenverzauberungen",
  ["Projektil – Bullet"] = "Munition",
  ["Waffen – Schusswaffen"] = "Schusswaffen",
  ["Teile"] = "Bauteile",
  ["Feuerwerk"] = "Feuerwerk",
  ["Sprengstoffe"] = "Sprengstoffe",
  ["Haustiere"] = "Haustiere",
  ["Rüstung"] = "Rüstung",
  ["Rüstung – Kopf"] = "Rüstung – Kopf",
  ["Rüstung – Schmuck"] = "Rüstung – Schmuck",
  ["Waffe – Verbesserungen"] = "Waffenverbesserungen",
  ["Essen"] = "Essen",
  ["Erste Hilfe"] = "Erste Hilfe",
  ["Sonstiges"] = "Sonstiges",
  ["Zauberstäbe"] = "Zauberstäbe",
}

function ns:CraftingGroupLabel(name)
  if not name or name == "" then return name end
  if EXACT[name] then return EXACT[name] end
  if name:find("^Forever ") then
    return name:gsub("^Forever ", "Forever: ")
  end
  return name
end
