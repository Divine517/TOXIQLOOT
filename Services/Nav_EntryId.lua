--[[ Attach entryId onto CollectEntryItems rows for boss-scoped lookups. ]]
local _, ns = ...

local _collect = ns.CollectEntryItems
function ns:CollectEntryItems(entry, groupId)
  local rows = _collect(self, entry, groupId)
  if not rows or not entry then return rows end
  local eid = entry.id
  for i = 1, #rows do
    rows[i].entryId = eid
  end
  return rows
end
