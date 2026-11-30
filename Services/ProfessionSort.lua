--[[ Sort profession recipe rows within groups.
  Modes (ns.db.professionSort): "skill" (default) | "alpha"
  Categories stay in entry order; A–Z / skill never mix across groups. ]]
local _, ns = ...

local function sortMode()
  local m = ns.db and ns.db.professionSort
  if m == "alpha" then return "alpha" end
  return "skill"
end

function ns:GetProfessionSortMode()
  return sortMode()
end

function ns:SetProfessionSortMode(mode)
  if not ns.db then return end
  if mode ~= "alpha" then mode = "skill" end
  ns.db.professionSort = mode
end

function ns:ToggleProfessionSortMode()
  local nextMode = (sortMode() == "alpha") and "skill" or "alpha"
  self:SetProfessionSortMode(nextMode)
  return nextMode
end

local function skillOf(spellId)
  if ns.ProfessionEffectiveMinSkill then
    return ns:ProfessionEffectiveMinSkill(spellId)
  end
  local row = ns:GetProfessionSpell(spellId)
  if not row then return nil end
  local v = tonumber(row.minSkill)
  if not v then return nil end
  local yellow = tonumber(row.yellow) or 0
  if v <= 1 and yellow > v then return yellow end
  return v
end

local function nameOf(spellId)
  return ns:ProfessionSpellName(spellId) or ""
end

local _collect = ns.CollectEntryItems
function ns:CollectEntryItems(entry, groupId)
  local rows = _collect(self, entry, groupId)
  if not rows or #rows == 0 then return rows end

  -- Only reorder when this list is profession-spell heavy
  local spells = 0
  for i = 1, #rows do
    if rows[i].spellId then spells = spells + 1 end
  end
  if spells == 0 then return rows end

  -- Preserve category order from the entry; sort only within a group.
  local groupOrder = {}
  if entry and entry.groups then
    for i, g in ipairs(entry.groups) do
      if g.id then groupOrder[g.id] = i end
    end
  end

  local alpha = (sortMode() == "alpha")

  table.sort(rows, function(a, b)
    local ga = groupOrder[a.groupId] or 9999
    local gb = groupOrder[b.groupId] or 9999
    if ga ~= gb then return ga < gb end

    local as, bs = a.spellId, b.spellId
    if as and bs then
      if not alpha then
        local sa, sb = skillOf(as), skillOf(bs)
        local ua, ub = (sa == nil), (sb == nil)
        if ua ~= ub then
          return not ua -- known before unknown
        end
        if not ua and sa ~= sb then
          return sa < sb
        end
      end
      local na, nb = nameOf(as), nameOf(bs)
      if na ~= nb then return na < nb end
      return as < bs
    end
    if as and not bs then return true end  -- spells before plain items
    if bs and not as then return false end
    -- both items: stable by itemId (or name in alpha mode)
    if alpha then
      local na = (a.itemId and ns:ItemName(a.itemId)) or ""
      local nb = (b.itemId and ns:ItemName(b.itemId)) or ""
      if na ~= nb then return na < nb end
    end
    local ai, bi = tonumber(a.itemId) or 0, tonumber(b.itemId) or 0
    return ai < bi
  end)
  return rows
end
