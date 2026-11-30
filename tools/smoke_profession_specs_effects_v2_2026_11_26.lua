--[[ Offline runtime smoke: effects v2 rebuild + ProfessionSpecs mid-nav groups (Lua 5.1 / lupa).
  Loaded by tools/smoke_profession_specs_effects_v2_2026_11_26.py – not by the addon TOC. ]]
local ROOT, FILES = ...

local out = {}
local function log(s) out[#out + 1] = tostring(s) end

local Frame = {}
local frameMT = {
  __index = function(t, k)
    if Frame[k] ~= nil then return Frame[k] end
    if type(k) == "string" and k:match("^%u") then return function() return nil end end
    return nil
  end,
}
local function newFrame(parent, name)
  return setmetatable({ _scripts = {}, _shown = true, _parent = parent, _name = name }, frameMT)
end
function Frame:SetScript(n, fn) self._scripts[n] = fn end
function Frame:GetScript(n) return self._scripts[n] end
function Frame:Show() self._shown = true end
function Frame:Hide() self._shown = false end
function Frame:IsShown() return self._shown end

local G = {
  CreateFrame = function(_, name, parent)
    local f = newFrame(parent, name)
    if name then _G[name] = f end
    return f
  end,
  UIParent = newFrame(nil, "UIParent"),
  wipe = function(t) for k in pairs(t) do t[k] = nil end return t end,
  GetLocale = function() return "deDE" end,
  GetTime = function() return 0 end,
  print = function() end,
  SlashCmdList = {},
  hooksecurefunc = function() end,
  InterfaceOptions_AddCategory = function() end,
  IsModifiedClick = function() return false end,
}
for k, v in pairs(G) do _G[k] = v end
setmetatable(_G, { __index = function() return nil end })

local ns = {}
local loadErr = 0
for i = 1, #FILES do
  local rel = FILES[i]
  local fh = io.open(ROOT .. "/" .. rel, "rb")
  if not fh then
    loadErr = loadErr + 1
    log("MISSING " .. rel)
  else
    local src = fh:read("*a")
    fh:close()
    if src:sub(1, 3) == "\239\187\191" then src = src:sub(4) end
    local fn, err = loadstring(src, "@" .. rel)
    if not fn then
      loadErr = loadErr + 1
      log("LOADERR " .. tostring(err))
    else
      local ok, e = pcall(fn, "TOXIQLOOT", ns)
      if not ok then
        loadErr = loadErr + 1
        log("RUNERR " .. rel .. " " .. tostring(e))
      end
    end
  end
end

for _, f in pairs(_G) do
  if type(f) == "table" and f._scripts and f._scripts.OnEvent then
    pcall(f._scripts.OnEvent, f, "ADDON_LOADED", "TOXIQLOOT")
  end
end
if ns.BuildIndexes then
  local ok, e = pcall(function() ns:BuildIndexes() end)
  if not ok then log("BuildIndexes ERR " .. tostring(e)) end
end

local fail = 0
local function check(cond, msg)
  if not cond then fail = fail + 1 log("FAIL " .. msg) else log("OK " .. msg) end
end

check(loadErr == 0, "toc files load (err=" .. loadErr .. ")")
check(ns.ProfessionSpecs and ns.ProfessionSpecs.byEntry, "ProfessionSpecs data loaded")

local function kindOf(gid)
  if gid:sub(1, 9) == "craftset_" then return 1 end
  if gid:sub(1, 5) == "spec_" then return 2 end
  return 3
end

local function checkEntry(entryId, expectSpecs)
  local e = ns:GetEntry(entryId)
  check(e ~= nil, entryId .. " entry")
  if not e then return end
  local specs, order_ok, last, sets = {}, true, 0, 0
  for _, g in ipairs(e.groups) do
    local k = kindOf(g.id or "")
    if k < last then order_ok = false end
    last = k
    if k == 1 then sets = sets + 1 end
    if k == 2 then specs[#specs + 1] = g end
  end
  check(sets == 0, entryId .. " has no Set groups (Variante A: Hauptkategorie Herstellbare Sets)")
  check(#specs == expectSpecs, entryId .. " spec groups = " .. expectSpecs .. " (got " .. #specs .. ")")
  check(order_ok, entryId .. " group order Spezialisierung → Kategorien")
  for _, g in ipairs(specs) do
    check(#g.items > 0, entryId .. " " .. g.name .. " has recipes (" .. #g.items .. ")")
  end
  local names = {}
  for _, g in ipairs(ns:GetEntryGroups(e)) do names[g.id] = g.name end
  return e, names
end

local bs, bsNames = checkEntry("Blacksmithing", 5)
local lw, lwNames = checkEntry("Leatherworking", 3)
if lwNames then
  check(lwNames.spec_10656 == "Spezialisierung · Drachenlederverarbeitung", "LW label Drachenlederverarbeitung")
  check(lwNames.spec_10658 == "Spezialisierung · Elementarlederverarbeitung", "LW label Elementarlederverarbeitung")
  check(lwNames.spec_10660 == "Spezialisierung · Stammeslederverarbeitung", "LW label Stammeslederverarbeitung")
end
if bsNames then
  check(bsNames.spec_9788 == "Spezialisierung · Rüstungsschmied", "BS label Rüstungsschmied")
  check(bsNames.spec_9787 == "Spezialisierung · Waffenschmied", "BS label Waffenschmied")
  check(bsNames.spec_17039 == "Spezialisierung · Waffenschmied › Schwertschmiedemeister", "BS label Schwertschmiedemeister")
end
if bs then
  -- Waffenschmied directly followed by its "Waffenschmied › …" children
  local ids = {}
  for _, g in ipairs(bs.groups) do if kindOf(g.id or "") == 2 then ids[#ids + 1] = g end end
  local parentAt, childOk = nil, true
  for i, g in ipairs(ids) do
    if g.id == "spec_9787" then parentAt = i end
    if g.name:find("Waffenschmied › ", 1, true) and (not parentAt or i <= parentAt) then childOk = false end
  end
  check(parentAt ~= nil and childOk, "BS Waffenschmied before its child specs")
end

-- 6 LW mail recipes only under Leatherworking
local LW6 = { 16650, 16661, 16728, 16746, 23628, 23629 }
local function spellsOf(e)
  local s = {}
  for _, g in ipairs(e and e.groups or {}) do
    for _, it in ipairs(g.items or {}) do if it.spellId then s[it.spellId] = g.id end end
  end
  return s
end
local bsS, lwS = spellsOf(bs), spellsOf(lw)
for _, sid in ipairs(LW6) do
  check(lwS[sid] ~= nil and bsS[sid] == nil, "LW6 " .. sid .. " only in Leatherworking")
end
check(bsS[16650] == nil and (function()
  for _, g in ipairs(bs.groups) do if g.id == "unbekannt_wirkung" then return false end end
  return true
end)(), "Blacksmithing has no Wirkung-unbekannt group")

-- "Alle Gruppen": spec rows must not duplicate category rows
for _, e in ipairs({ bs, lw }) do
  local seen, dup = {}, 0
  for _, r in ipairs(ns:CollectEntryItems(e, nil)) do
    if r.spellId and r.groupId:sub(1, 5) == "spec_" then dup = dup + 1 end
  end
  check(dup == 0, e.id .. " all-groups view has no duplicate spec rows")
  local specRows = ns:CollectEntryItems(e, e.id == "Leatherworking" and "spec_10656" or "spec_9788")
  check(#specRows > 0, e.id .. " spec group rows listed (" .. #specRows .. ")")
end

log(fail == 0 and "PASS" or ("FAIL count=" .. fail))
return table.concat(out, "\n")
