--[[ TOXIQLOOT ProfessionSpecs – Spezialisierungen als zusätzliche Mid-Nav-Gruppen.
  Schmiedekunst / Lederverarbeitung: „Spezialisierung · …“ vor den normalen Rezeptgruppen
  (Sets liegen in der eigenen Hauptkategorie „Herstellbare Sets“). Daten: Data/Crafting/ProfessionSpecs_v1.lua.
  Spezialisierungen sind keine Rezepte: gelistet werden nur spezialisierungsgebundene Rezepte.
]]
local _, ns = ...

local PREFIX = "spec_"
local registered = false

local function isSpecGroup(gid)
  return type(gid) == "string" and gid:sub(1, #PREFIX) == PREFIX
end

local function specName(spec)
  if spec.deName and spec.deName ~= "" then return spec.deName end
  return spec.enName or tostring(spec.spellId)
end

-- Parent spec first, its child specs directly after (data order otherwise kept).
local function orderedSpecs(specs, byId)
  local out, used = {}, {}
  for _, s in ipairs(specs) do
    if not (s.parentSpellId and byId[s.parentSpellId]) then
      out[#out + 1] = s
      used[s] = true
      for _, c in ipairs(specs) do
        if c.parentSpellId == s.spellId and not used[c] then
          out[#out + 1] = c
          used[c] = true
        end
      end
    end
  end
  for _, s in ipairs(specs) do
    if not used[s] then out[#out + 1] = s end
  end
  return out
end

local function buildGroups(specs)
  local byId = {}
  for _, s in ipairs(specs) do byId[s.spellId] = s end
  local groups = {}
  for _, s in ipairs(orderedSpecs(specs, byId)) do
    local items = {}
    for _, r in ipairs(s.recipes or {}) do
      local spellId = tonumber(r.spellId)
      if spellId then
        local row = { spellId = spellId, status = "confirmed" }
        local iid = tonumber(r.itemId)
        if iid and iid > 0 then row.itemId = iid end
        table.insert(items, row)
      end
    end
    if #items > 0 then
      local label = specName(s)
      local parent = s.parentSpellId and byId[s.parentSpellId]
      if parent then label = specName(parent) .. " › " .. label end
      table.insert(groups, {
        id = PREFIX .. s.spellId,
        name = "Spezialisierung · " .. label,
        status = (s.status == "confirmed") and "confirmed" or "incomplete",
        specSpellId = s.spellId,
        items = items,
      })
    end
  end
  return groups
end

local function inject(entry, specGroups)
  local lead, rest = {}, {}
  for _, g in ipairs(entry.groups) do
    local gid = g.id or ""
    if isSpecGroup(gid) then
      -- drop prior spec groups (idempotent)
    elseif #rest == 0 and gid:sub(1, 9) == "craftset_" then
      table.insert(lead, g)
    else
      table.insert(rest, g)
    end
  end
  local merged = {}
  for _, g in ipairs(lead) do table.insert(merged, g) end
  for _, g in ipairs(specGroups) do table.insert(merged, g) end
  for _, g in ipairs(rest) do table.insert(merged, g) end
  entry.groups = merged
end

function ns:RegisterProfessionSpecs()
  if registered then return end
  local PS = ns.ProfessionSpecs
  if not PS or not PS.byEntry then return end
  for entryId, specs in pairs(PS.byEntry) do
    local entry = ns.GetEntry and ns:GetEntry(entryId)
    if entry and entry.groups then
      inject(entry, buildGroups(specs))
    end
  end
  registered = true
end

-- "Alle Gruppen": spec rows duplicate recipes already listed in their category group.
do
  local prev = ns.CollectEntryItems
  function ns:CollectEntryItems(entry, groupId)
    local rows = prev(self, entry, groupId)
    if groupId ~= nil or not rows or #rows == 0 then return rows end
    local listed = {}
    for _, r in ipairs(rows) do
      if r.spellId and not isSpecGroup(r.groupId) then listed[r.spellId] = true end
    end
    local out = {}
    for _, r in ipairs(rows) do
      if not (r.spellId and isSpecGroup(r.groupId) and listed[r.spellId]) then
        table.insert(out, r)
      end
    end
    return out
  end
end

-- Hook BuildIndexes so registration runs after all TOC data files have loaded.
do
  local prev = ns.BuildIndexes
  function ns:BuildIndexes()
    self:RegisterProfessionSpecs()
    if prev then prev(self) end
  end
end
