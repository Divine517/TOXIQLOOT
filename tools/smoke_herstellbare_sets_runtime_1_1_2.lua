--[[ Offline runtime smoke: CraftableSets registration (Lua 5.1 / lupa).
  Loaded by tools/smoke_herstellbare_sets_runtime_1_1_2.py – not by the addon TOC. ]]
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
  print = function(...) local t = {} for i = 1, select("#", ...) do t[#t + 1] = tostring(select(i, ...)) end log("PRINT " .. table.concat(t, " ")) end,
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

-- Fire ADDON_LOADED path via any boot frame that registered it
for _, f in pairs(_G) do
  if type(f) == "table" and f._scripts and f._scripts.OnEvent then
    pcall(f._scripts.OnEvent, f, "ADDON_LOADED", "TOXIQLOOT")
  end
end

if ns.RegisterCraftableSets then
  pcall(function() ns:RegisterCraftableSets() end)
end
if ns.BuildIndexes then
  pcall(function() ns:BuildIndexes() end)
end

local fail = 0
local function check(cond, msg)
  if not cond then
    fail = fail + 1
    log("FAIL " .. msg)
  else
    log("OK " .. msg)
  end
end

check(loadErr == 0, "toc files load (err=" .. tostring(loadErr) .. ")")
check(ns.CraftableSets and ns.CraftableSets.count and ns.CraftableSets.count > 0, "catalog loaded")

-- UX Variante A: Hauptkategorie craftablesets, ein Eintrag je Beruf; keine Set-Gruppen am Beruf.
check(ns.GetEntry and ns:GetEntry("CraftableSets") == nil, "no legacy collections CraftableSets entry")
check(ns.CATEGORY_LABEL and ns.CATEGORY_LABEL.craftablesets == "Herstellbare Sets", "category label Herstellbare Sets")

local lwSets = ns.GetEntry and ns:GetEntry("CraftableSets_Leatherworking")
check(lwSets ~= nil and lwSets.category == "craftablesets", "craftablesets Leatherworking entry")
check(lwSets and lwSets.groups and #lwSets.groups > 0, "Leatherworking set groups > 0")
local bsSets = ns.GetEntry and ns:GetEntry("CraftableSets_Blacksmithing")
check(bsSets ~= nil and bsSets.category == "craftablesets", "craftablesets Blacksmithing entry")

local function countCraftset(e)
  local n = 0
  for _, g in ipairs(e and e.groups or {}) do
    if g.id and tostring(g.id):sub(1, 9) == "craftset_" then n = n + 1 end
  end
  return n
end
for _, id in ipairs({ "Blacksmithing", "Leatherworking", "Tailoring", "Engineering" }) do
  check(countCraftset(ns:GetEntry(id)) == 0, id .. " has no craftset_ groups")
end

local function findGroup(e, needle)
  if not e or not e.groups then return nil end
  for _, g in ipairs(e.groups) do
    if g.id and g.id:find(needle, 1, true) then return g end
  end
  return nil
end
local lDevil = findGroup(lwSets, "devilsaur")
check(lDevil ~= nil and #lDevil.items == 2, "devilsaur set under Herstellbare Sets › Lederverarbeitung (2 pieces)")

log(fail == 0 and "PASS" or ("FAIL count=" .. fail))
return table.concat(out, "\n")
