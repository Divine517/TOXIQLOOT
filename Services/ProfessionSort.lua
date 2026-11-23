--[[ Sort profession recipe rows by minSkill ascending within a group. ]]
local _, ns = ...

local function skillOf(spellId)
  local row = ns:GetProfessionSpell(spellId)
  if not row then return nil end
  local v = row.minSkill
  if v == nil then return nil end
  v = tonumber(v)
  if not v then return nil end
  -- Treat unknown/placeholder 1 with no yellow? keep as 1 if that's what DB says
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

  table.sort(rows, function(a, b)
    local as, bs = a.spellId, b.spellId
    if as and bs then
      local sa, sb = skillOf(as), skillOf(bs)
      local ua, ub = (sa == nil), (sb == nil)
      if ua ~= ub then
        return not ua -- known before unknown
      end
      if not ua and sa ~= sb then
        return sa < sb
      end
      local na, nb = nameOf(as), nameOf(bs)
      if na ~= nb then return na < nb end
      return as < bs
    end
    if as and not bs then return true end  -- spells before plain items
    if bs and not as then return false end
    -- both items: stable by itemId
    local ai, bi = tonumber(a.itemId) or 0, tonumber(b.itemId) or 0
    return ai < bi
  end)
  return rows
end
