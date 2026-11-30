local _, ns = ...

local DEFAULTS = {
  point = "CENTER", x = 0, y = 0,
  width = 980, height = 640, scale = 1, opacity = 0.95,
  minimap = { hide = false, angle = 210 },
  filters = nil,
  favourites = {},
  factionView = "auto", -- auto | Alliance | Horde | both (Services/Faction.lua)
  -- Berufe / Herstellbare Sets: recipe list sort ("skill" default, "alpha" = A–Z within group)
  professionSort = "skill",
  -- Profession detail panel (TOXIQLOOTMatsFrame); nil = dock beside main window
  matsFrame = nil, -- { point=, x=, y= } when user has dragged
}

function ns:InitSettings()
  TOXIQLOOTDB = TOXIQLOOTDB or {}
  ns.db = TOXIQLOOTDB
  for k, v in pairs(DEFAULTS) do
    if ns.db[k] == nil then
      if type(v) == "table" then
        local c = {}
        for ck, cv in pairs(v) do c[ck] = cv end
        ns.db[k] = c
      else
        ns.db[k] = v
      end
    end
  end
  -- Merge/sanitize filters. Early 1.0.0 UI cycled Qualitaet ALL→0 first;
  -- a stuck quality=0 filter hides almost all loot (looks like empty tabs).
  ns.db.filters = ns:SanitizeFilters(ns.db.filters)
  -- _filterFix 2: any stuck quality filter (e.g. Q:1) emptied loot panes Ingame.
  if (ns.db._filterFix or 0) < 2 then
    ns.db.filters = ns:DefaultFilters()
    ns.db._filterFix = 2
  end
  -- Migrate bad window anchors that jump to the top edge on drag (point=TOP,y=0).
  if ns.db.point == "TOP" or ns.db.point == "TOPLEFT" or ns.db.point == "TOPRIGHT" then
    ns.db.point, ns.db.x, ns.db.y = "CENTER", 0, 0
  end
  if type(ns.db.opacity) ~= "number" or ns.db.opacity < 0.9 then
    ns.db.opacity = 0.97
  end
  if not ns.db.favourites then ns.db.favourites = {} end
  local ps = ns.db.professionSort
  if ps ~= "skill" and ps ~= "alpha" then
    ns.db.professionSort = "skill"
  end
  -- Profession detail panel position (TOXIQLOOTMatsFrame)
  local mf = ns.db.matsFrame
  if mf ~= nil then
    local okPoint = type(mf) == "table" and type(mf.point) == "string" and mf.point ~= ""
      and type(mf.x) == "number" and type(mf.y) == "number"
    if not okPoint then
      ns.db.matsFrame = nil
    end
  end
end

function ns:IsFavourite(itemId)
  return ns.db.favourites[tonumber(itemId)] ~= nil
end

function ns:ToggleFavourite(itemId)
  itemId = tonumber(itemId)
  if not itemId then return end
  if ns.db.favourites[itemId] then
    ns.db.favourites[itemId] = nil
  else
    ns.db.favourites[itemId] = { t = time() }
  end
end

function ns:FavouriteRows()
  local rows = {}
  for itemId in pairs(ns.db.favourites or {}) do
    local sources = ns:GetItemSources(itemId)
    table.insert(rows, {
      itemId = itemId,
      status = "confirmed",
      groupName = ns.CATEGORY_LABEL.favourites,
      entryName = "Favorit",
      sources = sources,
    })
  end
  table.sort(rows, function(a, b) return ns:ItemName(a.itemId) < ns:ItemName(b.itemId) end)
  return rows
end
