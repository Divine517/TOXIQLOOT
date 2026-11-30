--[[ TOXIQLOOT Core – independent of AtlasLoot runtime ]]
local ADDON, ns = ...
ns.ADDON = ADDON
ns.VERSION = "1.1.2"
TOXIQLOOT = ns

local boot = CreateFrame("Frame")
boot:RegisterEvent("ADDON_LOADED")
boot:RegisterEvent("PLAYER_LOGIN")
boot:SetScript("OnEvent", function(_, event, name)
  if event == "ADDON_LOADED" and name == ADDON then
    ns:InitDB()
    ns:InitSettings()
    ns:BuildIndexes()
  elseif event == "PLAYER_LOGIN" then
    ns:InitMinimap()
    local c = ns:Count()
    print(string.format(
      "|cff33ff99TOXIQLOOT|r %s geladen – %d Eintraege, %d Items. /tox",
      ns.VERSION, c.entries, c.uniqueItems
    ))
  end
end)

function ns:Print(msg)
  print("|cff33ff99TOXIQLOOT|r: " .. tostring(msg))
end
