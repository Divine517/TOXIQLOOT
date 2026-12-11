local addonName, ns = ...

ns.rows = {}
ns.version = "0.2.33"

function ns.Add(entry)
  if type(entry) == "table" and type(entry.id) == "string" then
    ns.rows[#ns.rows + 1] = entry
  end
end

local function count(category)
  local entries, items = 0, 0
  for _, entry in ipairs(ns.rows) do
    if entry.category == category then
      entries = entries + 1
      for _, group in ipairs(entry.groups or {}) do
        items = items + #(group.items or {})
      end
    end
  end
  return entries, items
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("ADDON_LOADED")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function(_, event, name)
  if event == "ADDON_LOADED" and name == addonName then
    if type(ToxiqLootDB) ~= "table" then
      ToxiqLootDB = {}
    end
    ns.db = ToxiqLootDB
    return
  end
  if event ~= "PLAYER_LOGIN" then
    return
  end
  local dungeons, dungeonItems = count("dungeons")
  local raids, raidItems = count("raids")
  local crafting, craftItems = count("crafting")
  local pvp, pvpItems = count("pvp")
  local reputation, repItems = count("reputation")
  local collections, collectionItems = count("collections")
  print("|cff33ff99TOXIQ|rLOOT " .. ns.version .. "  /tox")
  print("Instanzen " .. dungeons .. " (" .. dungeonItems .. "), Schlachtzuege " .. raids .. " (" .. raidItems .. "), Berufe " .. crafting .. " (" .. craftItems .. "), PvP " .. pvp .. " (" .. pvpItems .. "), Ruf " .. reputation .. " (" .. repItems .. "), Sammlungen " .. collections .. " (" .. collectionItems .. ")")
  if ns.CreateMinimap then
    ns:CreateMinimap()
  end
end)
