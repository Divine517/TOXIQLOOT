--[[ Offline smoke test for UI/Main-nav3-dyn.lua (Lua 5.1, WoW API mocked).
  Run via tools/smoke_nav3_repair_2026_11_22.py. Not loaded by the addon. ]]
local ROOT, FILES = ...

local missing = {}
local out = {}
local function log(s) out[#out + 1] = tostring(s) end

local Frame = {}
local frameMT = {
  __index = function(t, k)
    local v = Frame[k]
    if v ~= nil then return v end
    -- WoW widget methods are CamelCase; lowercase keys are addon data fields (nil until set)
    if type(k) == "string" and k:match("^%u") then return function() return nil end end
    return nil
  end,
}
local allFrames = {}
local function newFrame(parent, name)
  local f = setmetatable({ _scripts = {}, _shown = true, _parent = parent, _children = {}, _name = name }, frameMT)
  if parent and parent._children then table.insert(parent._children, f) end
  allFrames[#allFrames + 1] = f
  return f
end
function Frame:CreateFontString() return newFrame(self) end
function Frame:CreateTexture() return newFrame(self) end
function Frame:SetScript(n, fn) self._scripts[n] = fn end
function Frame:GetScript(n) return self._scripts[n] end
function Frame:HookScript(n, fn) self._scripts[n] = fn end
function Frame:SetText(t) self._text = t end
function Frame:GetText() return self._text or "" end
function Frame:Show() self._shown = true end
function Frame:Hide() self._shown = false end
function Frame:SetShown(v) self._shown = v and true or false end
function Frame:IsShown() return self._shown end
function Frame:IsVisible() return self._shown end
function Frame:SetHeight(h) self._h = h end
function Frame:SetWidth(w) self._w = w end
function Frame:SetSize(w, h) self._w, self._h = w, h end
function Frame:GetHeight() return self._h or 600 end
function Frame:GetWidth() return self._w or 700 end
function Frame:GetLeft() return 100 end
function Frame:GetBottom() return 100 end
function Frame:GetTop() return 700 end
function Frame:GetEffectiveScale() return 1 end
function Frame:GetParent() return self._parent end
function Frame:GetName() return self._name end
function Frame:IsMouseOver() return false end
function Frame:GetNumPoints() return 0 end

local G = {}
G.CreateFrame = function(_, name, parent) local f = newFrame(parent, name) if name then _G[name] = f end return f end
G.UIParent = newFrame(nil, "UIParent")
G.Minimap = newFrame(nil, "Minimap")
G.GameTooltip = newFrame(nil, "GameTooltip")
G.UISpecialFrames = {}
G.tinsert = table.insert
G.tremove = table.remove
G.wipe = function(t) for k in pairs(t) do t[k] = nil end return t end
G.strsplit = function(sep, s)
  local res = {}
  for piece in (s .. sep):gmatch("(.-)" .. sep:gsub("%p", "%%%0")) do res[#res + 1] = piece end
  return unpack(res)
end
G.strtrim = function(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end
G.GetLocale = function() return "deDE" end
G.GetTime = function() return 0 end
G.time = os.time
G.date = os.date
G.GetCursorPosition = function() return 0, 0 end
G.IsModifiedClick = function() return false end
G.IsAltKeyDown = function() return false end
G.IsShiftKeyDown = function() return false end
G.IsControlKeyDown = function() return false end
G.GetItemInfo = function() return nil end
G.GetItemIcon = function() return nil end
G.GetSpellInfo = function() return nil end
G.GetSpellTexture = function() return nil end
G.print = function(...) local t = {} for i = 1, select("#", ...) do t[#t + 1] = tostring(select(i, ...)) end log("PRINT " .. table.concat(t, " ")) end
G.SlashCmdList = {}
G.hooksecurefunc = function() end
G.InterfaceOptions_AddCategory = function() end
for k, v in pairs(G) do _G[k] = v end
setmetatable(_G, { __index = function(_, k) missing[k] = true return nil end })

local ns = {}
local loadErr = 0
for i = 1, #FILES do
  local rel = FILES[i]
  local fh = io.open(ROOT .. "/" .. rel, "rb")
  local src = fh:read("*a") fh:close()
  if src:sub(1, 3) == "\239\187\191" then src = src:sub(4) end
  local fn, err = loadstring(src, "@" .. rel)
  if not fn then
    loadErr = loadErr + 1 log("LOADERR " .. tostring(err))
  else
    local ok, e = pcall(fn, "TOXIQLOOT", ns)
    if not ok then loadErr = loadErr + 1 log("RUNERR " .. rel .. " " .. tostring(e)) end
  end
end
for _, f in ipairs(allFrames) do
  local h = f._scripts.OnEvent
  if h then
    local ok, e = pcall(h, f, "ADDON_LOADED", "TOXIQLOOT")
    if not ok then log("EVTERR ADDON_LOADED " .. tostring(e)) loadErr = loadErr + 1 end
    ok, e = pcall(h, f, "PLAYER_LOGIN")
    if not ok then log("EVTERR PLAYER_LOGIN " .. tostring(e)) loadErr = loadErr + 1 end
  end
end
log("loadErrors=" .. loadErr)

local UI = ns.UI
local function upv(fn, name)
  local i = 1
  while true do
    local n, v = debug.getupvalue(fn, i)
    if not n then return nil end
    if n == name then return v end
    i = i + 1
  end
end

local fails, checks = 0, 0
local function check(cond, msg)
  checks = checks + 1
  if not cond then fails = fails + 1 log("FAIL " .. msg) end
end
local function try(label, fn, ...)
  local ok, e = pcall(fn, ...)
  check(ok, label .. " raised: " .. tostring(e))
  return ok
end

try("Toggle", function() UI:Toggle() end)
local state = upv(UI.SelectEntry, "state")
local midBtns = upv(UI.PaintMiddle, "midBtns") or upv(upv(UI.PaintMiddle, "ensureMidBtn") or function() end, "midBtns")
local groupRows = upv(UI.PaintGroups, "groupRows")
check(state ~= nil, "state upvalue found")
check(midBtns ~= nil, "midBtns upvalue found")
check(groupRows ~= nil, "groupRows upvalue found")
if not (state and midBtns and groupRows) then
  log("checks=" .. checks .. " fails=" .. fails)
  return table.concat(out, "\n")
end

local function click(b, label) return try(label, function() b._scripts.OnClick(b, "LeftButton") end) end
local function findMid(pred)
  for i = 1, #midBtns do
    local b = midBtns[i]
    if b._shown and b.entryId and pred(b) then return b end
  end
end

for _, cat in ipairs({ "dungeons", "raids", "crafting" }) do
  try("SelectCategory " .. cat, function() UI:SelectCategory(cat) end)
  local entries = ns:GetCategoryEntries(cat)
  log(string.format("[%s] entries=%d", cat, #entries))
  check(#entries > 0, cat .. ": has entries")
  check(#state.mid == #entries, cat .. ": collapsed mid == entries")
  local nonEmpty
  for _, e in ipairs(entries) do
    if #ns:CollectEntryItems(e, nil) > 0 then nonEmpty = e break end
  end
  local b = nonEmpty and findMid(function(x) return x.rowKind == "entry" and x.entryId == nonEmpty.id end)
  check(b ~= nil, cat .. ": visible mid button for non-empty entry")
  if b then
    local eid = b.entryId
    click(b, cat .. " click entry")
    check(state.entryId == eid, cat .. ": entry selected")
    check(state.expandedEntryId == eid, cat .. ": entry expanded")
    check(state.rightMode == "items", cat .. ": right=items")
    check(#state.rows > 0, cat .. ": items shown after entry click")
    local expandedLen = #state.mid
    check(expandedLen > #entries, cat .. ": subgroups visible in mid")
    log(string.format("[%s] %s rows=%d midExpanded=%d", cat, eid, #state.rows, expandedLen))

    local b2 = findMid(function(x) return x.rowKind == "entry" and x.entryId == eid end)
    click(b2, cat .. " click entry again (collapse)")
    check(state.expandedEntryId == nil, cat .. ": collapsed after second click")
    check(state.entryId == eid, cat .. ": still selected after collapse")
    check(#state.rows > 0, cat .. ": items kept after collapse")
    check(#state.mid == #entries, cat .. ": mid back to entries after collapse")

    b2 = findMid(function(x) return x.rowKind == "entry" and x.entryId == eid end)
    click(b2, cat .. " click entry third (expand)")
    check(state.expandedEntryId == eid, cat .. ": re-expanded")

    local gb = findMid(function(x) return x.rowKind == "group" end)
    check(gb ~= nil, cat .. ": group row visible")
    if gb then
      local gid = gb.groupId
      click(gb, cat .. " click group")
      check(state.groupId == gid, cat .. ": group selected")
      check(#state.rows > 0, cat .. ": group items shown")
      local same = true
      for _, r in ipairs(state.rows) do if r.groupId ~= gid then same = false break end end
      check(same, cat .. ": rows belong to group")
      log(string.format("[%s] group=%s rows=%d", cat, tostring(gid), #state.rows))

      local back = findMid(function(x) return x.rowKind == "entry" and x.entryId == eid end)
      click(back, cat .. " collapse with group selected")
      check(state.expandedEntryId == nil and state.groupId == gid and #state.rows > 0, cat .. ": collapse keeps group items")

      try(cat .. " switch away+back", function() UI:SelectCategory("factions") UI:SelectCategory(cat) end)
      check(state.entryId == eid and state.groupId == gid, cat .. ": memory restores entry+group")
      check(#state.rows > 0, cat .. ": memory restore shows items")
    end
    try(cat .. " mid wheel", function() UI.frame.mid._scripts.OnMouseWheel(nil, -1) end)
    try(cat .. " relayout", function() UI:RelayoutLists() end)
    try(cat .. " GoBack", function() UI:GoBack() end)
  end
end

for _, cat in ipairs({ "factions", "pvp", "collections", "world" }) do
  try("SelectCategory " .. cat, function() UI:SelectCategory(cat) end)
  local entries = ns:GetCategoryEntries(cat)
  log(string.format("[%s] entries=%d", cat, #entries))
  check(#state.mid == #entries, cat .. ": mid == entries (no tree)")
  local b = findMid(function(x) return x.rowKind == "entry" end)
  check(b ~= nil, cat .. ": entry button")
  if b then
    click(b, cat .. " click entry")
    check(state.rightMode == "groups", cat .. ": right=groups (Nav2 mode)")
    check(#state.mid == #entries, cat .. ": no subgroup expansion")
    local target
    for i = 1, #groupRows do
      if groupRows[i]._shown and groupRows[i].groupId ~= nil then target = groupRows[i] break end
    end
    check(target ~= nil, cat .. ": group row on right")
    if target then
      click(target, cat .. " click right group")
      check(state.rightMode == "items" and #state.rows > 0, cat .. ": items after group pick")
      try(cat .. " GoBack", function() UI:GoBack() end)
      check(state.rightMode == "groups", cat .. ": back to groups")
      click(groupRows[1], cat .. " click all groups")
      check(state.rightMode == "items" and state.groupId == nil and #state.rows > 0, cat .. ": all groups items")
    end
  end
end

try("favourites", function() UI:SelectCategory("favourites") end)
check(state.rightMode == "items" and #state.mid == 0, "favourites: items mode, empty mid")
try("search", function() UI:ShowSearch("a") end)
check(state.category == "search" and #state.mid == 0, "search: empty mid")
try("back to crafting", function() UI:SelectCategory("crafting") end)
try("DebugDump", function() UI:DebugDump() end)

local spells = 0
for _, e in ipairs(ns:GetCategoryEntries("crafting")) do
  for _, r in ipairs(ns:CollectEntryItems(e, nil)) do if r.spellId then spells = spells + 1 end end
end
log("craftingSpellRows=" .. spells)
for _, id in ipairs({ "Cooking", "Alchemy" }) do
  local e = ns:GetEntry(id)
  if e then
    for _, g in ipairs(e.groups or {}) do
      if tostring(g.id):find("^category_259") then log(id .. " " .. g.id .. " -> " .. tostring(g.name) .. " (" .. #g.items .. ")") end
    end
  end
end

local m = {}
for k in pairs(missing) do m[#m + 1] = k end
table.sort(m)
log("missingGlobals=" .. table.concat(m, ","))
log("checks=" .. checks .. " fails=" .. fails)
return table.concat(out, "\n")
