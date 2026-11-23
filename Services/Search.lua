local _, ns = ...

function ns:SearchItems(query, limit)
  query = string.lower(strtrim(query or ""))
  limit = limit or 300
  local out = {}
  if query == "" then return out end
  for itemId, sources in pairs(ns._itemSources) do
    local name = string.lower(ns:ItemName(itemId))
    if string.find(name, query, 1, true) or string.find(tostring(itemId), query, 1, true) then
      table.insert(out, {
        itemId = itemId,
        status = sources[1] and sources[1].status or "confirmed",
        groupName = sources[1] and sources[1].groupName or "",
        entryName = sources[1] and sources[1].entryName or "",
        sources = sources,
      })
      if #out >= limit then break end
    end
  end
  table.sort(out, function(a, b)
    return ns:ItemName(a.itemId) < ns:ItemName(b.itemId)
  end)
  return out
end
