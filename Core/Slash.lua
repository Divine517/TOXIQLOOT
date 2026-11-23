local _, ns = ...

-- ASCII-only file body avoids rare client encoding parse failures.
-- Register both global assignment styles used across Classic/Forever builds.

local function trim(s)
  return (tostring(s or ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function runDebug()
  if not ns.UI then
    ns:Print("UI nicht geladen.")
    return
  end
  if not ns.UI.frame then
    ns.UI:Create()
  end
  if ns.UI.DebugDump then
    ns.UI:DebugDump()
  else
    ns:Print("DebugDump fehlt - /reload")
  end
end

local function runResetFilters()
  if not ns.db then
    ns:Print("Settings nicht bereit.")
    return
  end
  ns.db.filters = ns:DefaultFilters()
  if ns.UI and ns.UI.RefreshItems then
    ns.UI:RefreshItems()
  end
  ns:Print("Filter zurueckgesetzt (slot/itype = ALL).")
end

local function dispatch(msg)
  msg = trim(msg):lower()
  local cmd = msg:match("^(%S+)") or ""
  local ok, err = pcall(function()
    if cmd == "" then
      if ns.UI and ns.UI.Toggle then
        ns.UI:Toggle()
      else
        ns:Print("UI nicht bereit - /reload")
      end
      return
    end
    if cmd == "stats" then
      local c = ns:Count()
      ns:Print(string.format("%d Eintraege | %d Gruppen | %d Links | %d Unique",
        c.entries, c.groups, c.itemLinks, c.uniqueItems))
    elseif cmd == "debug" then
      runDebug()
    elseif cmd == "resetfilters" or cmd == "resetfilter" then
      runResetFilters()
    elseif cmd == "reset" then
      ns.db.point, ns.db.x, ns.db.y = "CENTER", 0, 0
      ns.db.width, ns.db.height, ns.db.scale = 980, 640, 1
      if ns.UI and ns.UI.ApplyLayout then ns.UI:ApplyLayout() end
      ns:Print("Fenster zurueckgesetzt.")
    elseif cmd == "help" then
      ns:Print("/tox | /tox stats | /tox debug | /tox resetfilters | /tox reset")
      ns:Print("Aliase: /tl /toxiqloot /toxdebug /toxresetfilters")
    else
      ns:Print("Unbekannt: '" .. cmd .. "'. /tox help")
    end
  end)
  if not ok then
    ns:Print("Slash-Fehler: " .. tostring(err))
  end
end

function ns:RegisterSlashCommands()
  SLASH_TOXIQLOOT1 = "/tox"
  SLASH_TOXIQLOOT2 = "/toxiqloot"
  SLASH_TOXIQLOOT3 = "/tl"
  SlashCmdList.TOXIQLOOT = dispatch
  SlashCmdList["TOXIQLOOT"] = dispatch

  SLASH_TOXIQLOOTDEBUG1 = "/toxdebug"
  SlashCmdList.TOXIQLOOTDEBUG = function() runDebug() end
  SlashCmdList["TOXIQLOOTDEBUG"] = SlashCmdList.TOXIQLOOTDEBUG

  SLASH_TOXIQLOOTRESETFILTERS1 = "/toxresetfilters"
  SlashCmdList.TOXIQLOOTRESETFILTERS = function() runResetFilters() end
  SlashCmdList["TOXIQLOOTRESETFILTERS"] = SlashCmdList.TOXIQLOOTRESETFILTERS
end

ns:RegisterSlashCommands()

-- Re-bind after login in case another addon overwrote /tox
local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_LOGIN")
f:SetScript("OnEvent", function()
  ns:RegisterSlashCommands()
end)
