--[[ Recipe/pattern drop source for profession rows (Fundort).
  Uses ProfessionDB.recipeItemForSpell + DropRates.byItem + Registry item sources.
  If several NPCs drop the pattern, only the highest drop chance is shown.
  No invented sources: empty when unknown (trainer/vendor without data).
]]
local _, ns = ...

local function bestDropRow(itemId)
  local by = ns.DropRates and ns.DropRates.byItem
  local rows = itemId and by and by[itemId]
  if not rows or #rows == 0 then return nil end
  local best = rows[1]
  for i = 2, #rows do
    if rows[i][2] > best[2] then best = rows[i] end
  end
  return best -- { npcId, rate }
end

local function pickNamedSource(sources)
  if not sources or #sources == 0 then return nil end
  local preferred, trash
  for i = 1, #sources do
    local s = sources[i]
    local g = (s.groupName or ""):lower()
    if g:find("trash", 1, true) or g:find("müll", 1, true) or g:find("muell", 1, true) then
      trash = trash or s
    else
      preferred = preferred or s
    end
  end
  return preferred or trash or sources[1]
end

local function formatLoc(src)
  if not src then return nil end
  local e, g = src.entryName, src.groupName
  if e and e ~= "" and g and g ~= "" then return e .. " › " .. g end
  if g and g ~= "" then return g end
  if e and e ~= "" then return e end
  return nil
end

--- @return string|nil yellow Fundort line for a craft spell
function ns:GetRecipeFundortText(spellId)
  spellId = tonumber(spellId)
  if not spellId then return nil end

  local rid =
    (ns.ProfessionDB and ns.ProfessionDB.recipeItemForSpell and ns.ProfessionDB.recipeItemForSpell[spellId])
    or (ns.ProfessionDB and ns.ProfessionDB.forever and ns.ProfessionDB.forever.recipeItemForSpell and ns.ProfessionDB.forever.recipeItemForSpell[spellId])

  if not rid then
    local row = self:GetProfessionSpell(spellId)
    -- no pattern item → typically trainer; do not invent
    return nil
  end
  rid = tonumber(rid)
  if not rid then return nil end

  local best = bestDropRow(rid)
  local loc = formatLoc(pickNamedSource(self:GetItemSources(rid)))

  if loc and best then
    return string.format("%s · %.1f%%", loc, best[2])
  end
  if loc then
    return loc
  end
  if best then
    -- Rate known but no boss/zone binding in TOXIQLOOT loot tables
    return string.format("%.1f%% Dropchance", best[2])
  end
  return nil
end
