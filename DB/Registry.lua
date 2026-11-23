local _, ns = ...

ns._entries = {}          -- id -> entry
ns._byCategory = {}       -- category -> {entry,...}
ns._itemSources = {}      -- itemId -> { {entryId, groupId, groupName, entryName, status}, ... }
ns._search = {}           -- flat search rows

ns.Registry = {}
local R = ns.Registry

function R:Add(entry)
  if not entry or not entry.id then return end
  -- replace if re-registered
  local prev = ns._entries[entry.id]
  if prev then
    local list = ns._byCategory[prev.category]
    if list then
      for i, e in ipairs(list) do
        if e.id == entry.id then table.remove(list, i) break end
      end
    end
  end
  ns._entries[entry.id] = entry
  local cat = entry.category or "world"
  ns._byCategory[cat] = ns._byCategory[cat] or {}
  table.insert(ns._byCategory[cat], entry)

  for _, g in ipairs(entry.groups or {}) do
    for _, it in ipairs(g.items or {}) do
      local id = tonumber(it.itemId or it.id)
      if id then
        ns._itemSources[id] = ns._itemSources[id] or {}
        table.insert(ns._itemSources[id], {
          entryId = entry.id,
          entryName = entry.name,
          groupId = g.id,
          groupName = g.name,
          status = it.status or g.status or entry.status or "confirmed",
        })
      end
    end
  end
end

function ns:InitDB()
  -- data files call Registry:Add during load; indexes built after
end

function ns:BuildIndexes()
  wipe(ns._search)
  for itemId, sources in pairs(ns._itemSources) do
    table.insert(ns._search, {
      itemId = itemId,
      sources = sources,
      nameLower = "",
    })
  end
  -- names filled lazily / on item info
end

function ns:GetEntry(id)
  return ns._entries[id]
end

-- GetCategoryEntries lives in Services/Nav.lua (level-sorted).

function ns:GetItemSources(itemId)
  return ns._itemSources[tonumber(itemId)] or {}
end

function ns:Count()
  local entries, groups, links = 0, 0, 0
  local uniq = {}
  for _, e in pairs(ns._entries) do
    entries = entries + 1
    for _, g in ipairs(e.groups or {}) do
      groups = groups + 1
      for _, it in ipairs(g.items or {}) do
        local id = tonumber(it.itemId or it.id)
        if id then
          links = links + 1
          uniq[id] = true
        end
      end
    end
  end
  local n = 0
  for _ in pairs(uniq) do n = n + 1 end
  return { entries = entries, groups = groups, itemLinks = links, uniqueItems = n }
end
