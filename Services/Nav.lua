local _, ns = ...

ns.CATEGORY_ORDER = {
  "dungeons", "raids", "crafting", "craftablesets", "factions", "pvp", "collections", "world", "favourites", "search",
}

-- UTF-8 German UI labels (WoW Forever deDE client)
ns.CATEGORY_LABEL = {
  dungeons = "Instanzen",
  raids = "Schlachtzüge",
  crafting = "Berufe",
  craftablesets = "Herstellbare Sets",
  factions = "Fraktionen",
  pvp = "PvP",
  collections = "Sammlungen",
  world = "Welt",
  favourites = "Favoriten",
  search = "Suche",
  settings = "Einstellungen",
}

local function levelKey(entry)
  local lv = entry and entry.level
  if type(lv) == "table" and tonumber(lv[1]) then
    return tonumber(lv[1]), tonumber(lv[2]) or tonumber(lv[1]), entry.name or entry.id or ""
  end
  -- missing level → sort last
  return 9999, 9999, entry.name or entry.id or ""
end

function ns:GetCategoryEntries(category)
  local list = {}
  for _, e in ipairs(ns._byCategory[category] or {}) do
    table.insert(list, e)
  end
  table.sort(list, function(a, b)
    local a1, a2, an = levelKey(a)
    local b1, b2, bn = levelKey(b)
    if a1 ~= b1 then return a1 < b1 end
    if a2 ~= b2 then return a2 < b2 end
    return an < bn
  end)
  return list
end

local function groupLabel(entry, name)
  if entry and entry.category == "crafting" and ns.ProfessionGroupLabel then
    return ns:ProfessionGroupLabel(name)
  end
  return name
end
ns.CraftingGroupDisplayName = groupLabel

function ns:CollectEntryItems(entry, groupId)
  local rows = {}
  if not entry then return rows end
  for _, g in ipairs(entry.groups or {}) do
    if not groupId or g.id == groupId then
      local gname = groupLabel(entry, g.name)
      for _, it in ipairs(g.items or {}) do
        local spellId = tonumber(it.spellId)
        local id = tonumber(it.itemId or it.id)
        if spellId then
          -- Keep crafted item id from entry data when present (not the same as recipe/scroll item).
          -- itemId 0 = Forever enchant with no create-item — store as nil.
          local created = id
          if created and created <= 0 then created = nil end
          table.insert(rows, {
            spellId = spellId,
            createdItemId = created,
            status = it.status or g.status or entry.status or "confirmed",
            groupId = g.id,
            groupName = gname,
            entryName = entry.name,
            kind = "profession",
          })
        elseif id then
          table.insert(rows, {
            itemId = id,
            status = it.status or g.status or entry.status or "confirmed",
            groupId = g.id,
            groupName = gname,
            entryName = entry.name,
            sources = ns:GetItemSources(id),
            kind = "item",
          })
        end
      end
    end
  end
  return rows
end

function ns:GetEntryGroups(entry)
  local out = {}
  if not entry then return out end
  for _, g in ipairs(entry.groups or {}) do
    local n = 0
    for _, it in ipairs(g.items or {}) do
      if tonumber(it.spellId) or tonumber(it.itemId or it.id) then n = n + 1 end
    end
    table.insert(out, {
      id = g.id,
      name = groupLabel(entry, g.name),
      status = g.status or entry.status,
      itemCount = n,
    })
  end
  return out
end
