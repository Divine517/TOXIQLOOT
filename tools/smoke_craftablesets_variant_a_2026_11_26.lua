--[[ Offline runtime smoke: CraftableSets UX Variante A (Hauptkategorie craftablesets).
  Loaded by tools/smoke_craftablesets_variant_a_2026_11_26.py – not by the addon TOC.
  Returns log text; last line PASS/FAIL. Line "QAJSON <json>" carries per-profession counts. ]]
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
-- second call must stay idempotent
if ns.BuildIndexes then pcall(function() ns:BuildIndexes() end) end

local fail = 0
local function check(cond, msg)
  if not cond then fail = fail + 1 log("FAIL " .. msg) else log("OK " .. msg) end
end

check(loadErr == 0, "toc files load (err=" .. loadErr .. ")")
local CS = ns.CraftableSets
check(CS and CS.count and CS.count > 0, "catalog loaded (count=" .. tostring(CS and CS.count) .. ")")

-- Category wiring
local inOrder, afterCrafting = false, false
for i, c in ipairs(ns.CATEGORY_ORDER or {}) do
  if c == "craftablesets" then
    inOrder = true
    afterCrafting = (ns.CATEGORY_ORDER[i - 1] == "crafting")
  end
end
check(inOrder, "CATEGORY_ORDER has craftablesets")
check(afterCrafting, "craftablesets directly after crafting")
check(ns.CATEGORY_LABEL and ns.CATEGORY_LABEL.craftablesets == "Herstellbare Sets", "label Herstellbare Sets")

check(ns:GetEntry("CraftableSets") == nil, "no legacy collections CraftableSets entry")
for _, e in ipairs(ns:GetCategoryEntries("collections") or {}) do
  if e.id == "CraftableSets" then check(false, "collections still lists CraftableSets") end
end

-- Expected pieces per set/profession straight from the catalog
local expectSets, expectPieces = {}, {}
for _, s in ipairs(CS.sets or {}) do
  local p = tonumber(s.profId)
  local n = 0
  for _, piece in ipairs(s.pieces or {}) do
    if tonumber(piece.spellId) then n = n + 1 end
  end
  if n > 0 then
    expectSets[p] = (expectSets[p] or 0) + 1
    expectPieces[p] = (expectPieces[p] or 0) + n
  end
end

local PROFS = {
  { prof = 2, id = "CraftableSets_Blacksmithing", name = "Schmiedekunst", craftEntry = "Blacksmithing" },
  { prof = 3, id = "CraftableSets_Leatherworking", name = "Lederverarbeitung", craftEntry = "Leatherworking" },
  { prof = 8, id = "CraftableSets_Tailoring", name = "Schneiderei", craftEntry = "Tailoring" },
  { prof = 9, id = "CraftableSets_Engineering", name = "Ingenieurskunst", craftEntry = "Engineering" },
}

local expectEntries = 0
for _, P in ipairs(PROFS) do
  if (expectSets[P.prof] or 0) > 0 then expectEntries = expectEntries + 1 end
end
local catEntries = ns:GetCategoryEntries("craftablesets") or {}
check(#catEntries == expectEntries,
  "craftablesets entries " .. #catEntries .. " == professions with sets " .. expectEntries)

local qa = {}
local totalSets, totalPieces = 0, 0
for _, P in ipairs(PROFS) do
  local e = ns:GetEntry(P.id)
  if (expectSets[P.prof] or 0) > 0 then
    check(e ~= nil, P.id .. " entry")
  else
    check(e == nil, P.id .. " no entry (catalog has no sets)")
  end
  local nSets, nPieces, badLabel, dupLabel, labels = 0, 0, 0, 0, {}
  if e then
    check(e.category == "craftablesets", P.id .. " category craftablesets")
    check(e.name == P.name, P.id .. " name " .. P.name)
    for _, g in ipairs(e.groups or {}) do
      nSets = nSets + 1
      nPieces = nPieces + #(g.items or {})
      local nm = g.name or ""
      if nm:find("Forever%-") or nm:find("%-Set%-Set") or nm:find("^Set · ") or nm:find("Panzer") then
        badLabel = badLabel + 1
        log("  bad label: " .. nm)
      end
      if labels[nm] then dupLabel = dupLabel + 1 log("  dup label: " .. nm) end
      labels[nm] = true
      if ns.ProfessionGroupLabel and ns:ProfessionGroupLabel(nm) ~= nm then
        badLabel = badLabel + 1
        log("  label rewritten by ProfessionGroupLabel: " .. nm)
      end
    end
    check(nSets == (expectSets[P.prof] or 0),
      P.id .. " sets " .. nSets .. " == catalog " .. tostring(expectSets[P.prof]))
    check(nPieces == (expectPieces[P.prof] or 0),
      P.id .. " pieces " .. nPieces .. " == catalog " .. tostring(expectPieces[P.prof]))
    check(badLabel == 0, P.id .. " labels short / no Forever- / no Panzer")
    check(dupLabel == 0, P.id .. " labels unique")
    local rows = ns:CollectEntryItems(e, nil)
    check(#rows == nPieces, P.id .. " all-groups rows " .. #rows .. " == pieces")
    local spellRows = 0
    for _, r in ipairs(rows) do if r.spellId and r.kind == "profession" then spellRows = spellRows + 1 end end
    check(spellRows == #rows, P.id .. " rows are recipe rows (spellId)")
  end
  totalSets, totalPieces = totalSets + nSets, totalPieces + nPieces

  local ce = ns:GetEntry(P.craftEntry)
  local craftsetGroups = 0
  for _, g in ipairs(ce and ce.groups or {}) do
    if tostring(g.id or ""):sub(1, 9) == "craftset_" then craftsetGroups = craftsetGroups + 1 end
  end
  check(ce ~= nil, P.craftEntry .. " crafting entry exists")
  check(craftsetGroups == 0, P.craftEntry .. " has zero craftset_ groups (got " .. craftsetGroups .. ")")
  qa[#qa + 1] = string.format(
    '{"profId":%d,"entryId":"%s","name":"%s","sets":%d,"pieces":%d,"professionEntry":"%s","professionCraftsetGroups":%d}',
    P.prof, P.id, P.name, nSets, nPieces, P.craftEntry, craftsetGroups)
end
check(totalSets == CS.count, "total sets " .. totalSets .. " == catalog count " .. tostring(CS.count))

-- Set pieces still findable under the profession (normal slot groups)
local missingInProf, crossProf = 0, 0
local haveByProf = {}
for _, P in ipairs(PROFS) do
  local have = {}
  for _, g in ipairs((ns:GetEntry(P.craftEntry) or {}).groups or {}) do
    for _, it in ipairs(g.items or {}) do if it.spellId then have[tonumber(it.spellId)] = true end end
  end
  haveByProf[P.prof] = have
end
for _, s in ipairs(CS.sets or {}) do
  for _, piece in ipairs(s.pieces or {}) do
    local pp = tonumber(piece.prof) or tonumber(s.profId)
    if pp ~= tonumber(s.profId) then crossProf = crossProf + 1 end
    local have = haveByProf[pp]
    if not (have and have[tonumber(piece.spellId)]) then missingInProf = missingInProf + 1 end
  end
end
log("INFO cross-profession set pieces kept in their set: " .. crossProf)
log("INFO set pieces not in profession slot groups: " .. missingInProf)

-- Mail labels: Ketten, never Panzer, on profession group names
local panzer, ketten = 0, 0
for _, id in ipairs({ "Blacksmithing", "Leatherworking", "Engineering" }) do
  local ce = ns:GetEntry(id)
  for _, g in ipairs(ns:GetEntryGroups(ce)) do
    local nm = g.name or ""
    if nm:find("^Panzer") then panzer = panzer + 1 log("  Panzer label: " .. id .. " " .. nm) end
    if nm:find("^Ketten") then ketten = ketten + 1 end
  end
end
check(panzer == 0, "no Panzer* mail group labels")
check(ketten == 17, "Ketten* mail group labels = 17 (got " .. ketten .. ")")
check(ns:ProfessionGroupLabel("Mail Helmets") == "Kettenhelme", "Mail Helmets → Kettenhelme")
check(ns:ProfessionGroupLabel("Mail Headgear") == "Kettenkopfschutz", "Mail Headgear → Kettenkopfschutz")

local catalogPieces = 0
for _, s in ipairs(CS.sets or {}) do
  for _, piece in ipairs(s.pieces or {}) do if tonumber(piece.spellId) then catalogPieces = catalogPieces + 1 end end
end
check(totalPieces == catalogPieces, "total pieces " .. totalPieces .. " == catalog pieces " .. catalogPieces)
log(string.format('QAJSON {"totalSets":%d,"totalPieces":%d,"catalogCount":%d,"catalogPieces":%d,"crossProfessionPieces":%d,"setPiecesNotInProfessionSlotGroups":%d,"ketten_labels":%d,"panzer_labels":%d,"professions":[%s]}',
  totalSets, totalPieces, CS.count or 0, catalogPieces, crossProf, missingInProf, ketten, panzer, table.concat(qa, ",")))
log(fail == 0 and "PASS" or ("FAIL count=" .. fail))
return table.concat(out, "\n")
