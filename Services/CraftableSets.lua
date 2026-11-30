--[[ TOXIQLOOT CraftableSets – Hauptkategorie „Herstellbare Sets“ (UX Variante A).
  Ein Eintrag je Beruf (Kategorie craftablesets), Gruppen = Sets dieses Berufs.
  Berufs-Einträge (Kategorie crafting) bekommen keine Set-Gruppen mehr; Set-Teile
  bleiben dort in den normalen Slot-Gruppen.
  Registriert bei BuildIndexes (nach Data-Load).
]]
local _, ns = ...

ns.CRAFTABLE_SETS_CATEGORY = "craftablesets"

local PROF_ORDER = { 2, 3, 8, 9 }
local PROF_ENTRY = {
  [2] = { id = "CraftableSets_Blacksmithing", name = "Schmiedekunst" },
  [3] = { id = "CraftableSets_Leatherworking", name = "Lederverarbeitung" },
  [8] = { id = "CraftableSets_Tailoring", name = "Schneiderei" },
  [9] = { id = "CraftableSets_Engineering", name = "Ingenieurskunst" },
}

local ARMOR_ORDER = { plate = 1, mail = 2, leather = 3, cloth = 4, misc = 5 }
local ARMOR_PREFIX = {
  plate = "Platte",
  mail = "Ketten",
  leather = "Leder",
  cloth = "Stoff",
  misc = "Gemischt",
}

local registered = false

local function pieceRows(pieces, profFilter)
  local items = {}
  for _, p in ipairs(pieces or {}) do
    local spellId = tonumber(p.spellId)
    if spellId then
      local pieceProf = tonumber(p.prof)
      if not profFilter or not pieceProf or pieceProf == profFilter then
        local row = { spellId = spellId, status = "confirmed" }
        local iid = tonumber(p.itemId)
        if iid and iid > 0 then
          row.itemId = iid
        end
        table.insert(items, row)
      end
    end
  end
  return items
end

local function sortedSets()
  local CS = ns.CraftableSets
  local list = {}
  if not CS or not CS.sets then return list end
  for _, s in ipairs(CS.sets) do
    table.insert(list, s)
  end
  table.sort(list, function(a, b)
    local ao = ARMOR_ORDER[a.armor] or 9
    local bo = ARMOR_ORDER[b.armor] or 9
    if ao ~= bo then return ao < bo end
    local as = a.source == "classic" and 0 or 1
    local bs = b.source == "classic" and 0 or 1
    if as ~= bs then return as < bs end
    return (a.name or "") < (b.name or "")
  end)
  return list
end

-- "Forever-Akolyten-Set" → "Akolyten-Set"; classic names stay as-is.
local function shortSetName(s)
  local name = s.name or s.id or "?"
  name = name:gsub("^Forever%-", "")
  return name
end

local function buildProfessionGroups(profId, sets)
  local armorKinds, nKinds = {}, 0
  for _, s in ipairs(sets) do
    local a = s.armor or "misc"
    if not armorKinds[a] then armorKinds[a] = true nKinds = nKinds + 1 end
  end
  local groups = {}
  for _, s in ipairs(sets) do
    -- All pieces stay in the set, incl. cross-profession ones (Holzschlundfeste: Schneiderei-Umhang).
    local items = pieceRows(s.pieces, nil)
    if #items > 0 then
      local name = shortSetName(s)
      if nKinds > 1 then
        name = name .. " (" .. (ARMOR_PREFIX[s.armor] or "Set") .. ")"
      end
      table.insert(groups, {
        id = "craftset_" .. (s.id or s.baseId or ("n" .. #groups)),
        name = name,
        status = "confirmed",
        craftableSetId = s.id,
        armor = s.armor,
        profId = s.profId,
        items = items,
      })
    end
  end
  return groups
end

function ns:RegisterCraftableSets()
  if registered then return end
  local CS = ns.CraftableSets
  if not CS or not CS.sets or not CS.count or CS.count < 1 then
    return
  end
  local R = ns.Registry
  if not R or not R.Add then return end

  local byProf = {}
  for _, s in ipairs(sortedSets()) do
    local p = tonumber(s.profId)
    if p and PROF_ENTRY[p] then
      byProf[p] = byProf[p] or {}
      table.insert(byProf[p], s)
    end
  end

  for _, profId in ipairs(PROF_ORDER) do
    local info = PROF_ENTRY[profId]
    local groups = buildProfessionGroups(profId, byProf[profId] or {})
    if #groups > 0 then
      R:Add({
        id = info.id,
        category = ns.CRAFTABLE_SETS_CATEGORY,
        name = info.name,
        status = "confirmed",
        source = "TOXIQLOOT CraftableSets_v1 (ProfessionDB-belegt)",
        professionId = profId,
        groups = groups,
      })
    end
  end
  registered = true
end

-- Hook BuildIndexes so registration runs after all TOC data files have loaded.
do
  local prev = ns.BuildIndexes
  function ns:BuildIndexes()
    self:RegisterCraftableSets()
    if prev then prev(self) end
  end
end
