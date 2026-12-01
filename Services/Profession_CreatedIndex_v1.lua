--[[ Phase 5: created-item → profession spell (lazy reverse index).
  Forever DB preferred over classic ProfessionDB. First match wins per itemId.
]]
local _, ns = ...

local index -- [itemId] = spellId

local function ingest(db)
  if type(db) ~= "table" then return end
  for spellId, row in pairs(db) do
    local sid = tonumber(spellId)
    local iid = row and tonumber(row.itemId)
    if sid and iid and iid > 0 and index[iid] == nil then
      index[iid] = sid
    end
  end
end

local function ensure()
  if index then return end
  index = {}
  local pack = ns.ProfessionDB
  -- Forever first so Forever itemId wins when both define the same craft product
  ingest(pack and pack.forever and pack.forever.spells)
  ingest(pack and pack.spells)
end

--- Spell that creates this item, or nil (enchants / unknown).
function ns:GetSpellIdForCreatedItem(itemId)
  itemId = tonumber(itemId)
  if not itemId or itemId <= 0 then return nil end
  ensure()
  return index[itemId]
end
