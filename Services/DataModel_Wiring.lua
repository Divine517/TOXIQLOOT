--[[ Wire DataModel as the preferred query surface used by other services.
  Does not replace Safe drop-chance rules; only routes accessors through DM.
]]
local _, ns = ...

local DM = ns.DataModel
if not DM then return end

-- Expose drop-chance helper on DataModel (uses Safe GetBossScopedDropChance).
function DM:GetBossScopedDropChance(entryId, groupId, itemId)
  if ns.GetBossScopedDropChance then
    return ns:GetBossScopedDropChance(entryId, groupId, itemId)
  end
  return nil
end

function DM:GetDropChanceDisplay(itemId, opts)
  if ns.GetDropChanceDisplay then
    return ns:GetDropChanceDisplay(itemId, opts)
  end
  return nil
end

-- Convenience: recipe fundort prefers ProfessionDB via DataModel row.
function DM:GetRecipeItemId(spellId)
  local row = self:GetProfessionSpell(spellId)
  return row and row.recipeItemId or nil
end
