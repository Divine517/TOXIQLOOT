--[[ Unified loot-source lookup.
  Prefer Forever-observed Everloot rows (CC BY-SA 4.0 attributed data file).
  Fall back to classic AtlasLoot-derived DropRates (classic_reference).
  Chance is always tied to item + source (npc/object), never item-only merge as fact.
]]
local _, ns = ...

local MIN_SAMPLE_FOR_PCT = 5

local function everlootRows(itemId)
  local pack = ns.LootSources and ns.LootSources.everloot
  local by = pack and pack.byItem
  return itemId and by and by[itemId] or nil
end

local function classicRows(itemId)
  local by = ns.DropRates and ns.DropRates.byItem
  return itemId and by and by[itemId] or nil
end

--- Best Forever-observed row for item, optionally filtered by npc/object id.
-- @return row table or nil
function ns:GetLootSourceRow(itemId, sourceId)
  itemId = tonumber(itemId)
  sourceId = tonumber(sourceId)
  local rows = everlootRows(itemId)
  if not rows or #rows == 0 then return nil end
  if sourceId then
    for i = 1, #rows do
      if rows[i].sourceId == sourceId then return rows[i] end
    end
    return nil
  end
  -- No source filter: prefer largest sample among rows that may show a percent
  local best
  for i = 1, #rows do
    local r = rows[i]
    if (r.sampleSize or 0) >= MIN_SAMPLE_FOR_PCT then
      if not best or (r.sampleSize or 0) > (best.sampleSize or 0) then
        best = r
      end
    end
  end
  return best or rows[1]
end

local function formatPct(chance)
  if not chance then return nil end
  -- German decimal comma for display
  local s = string.format("%.1f", chance)
  s = s:gsub("%.", ",")
  return s .. " %"
end

--- Compact right-column text for item rows.
-- @param itemId number
-- @param opts optional { sourceId=, allowClassic=, showUnknown= }
-- @return string|nil
function ns:GetDropChanceDisplay(itemId, opts)
  opts = opts or {}
  itemId = tonumber(itemId)
  if not itemId then return nil end

  local row = self:GetLootSourceRow(itemId, opts.sourceId)
  if row then
    local n = row.sampleSize or 0
    if n < MIN_SAMPLE_FOR_PCT then
      if opts.showUnknown then return "Unbekannt" end
      return nil
    end
    return formatPct(row.chance)
  end

  if opts.allowClassic ~= false then
    local classic = classicRows(itemId)
    if classic and #classic > 0 then
      local minR, maxR = classic[1][2], classic[1][2]
      for i = 2, #classic do
        local r = classic[i][2]
        if r < minR then minR = r end
        if r > maxR then maxR = r end
      end
      if #classic == 1 or math.abs(maxR - minR) < 0.05 then
        return formatPct(minR)
      end
      local a = string.format("%.1f", minR):gsub("%.", ",")
      local b = string.format("%.1f", maxR):gsub("%.", ",")
      return a .. "–" .. b .. " %"
    end
  end

  if opts.showUnknown then return "Unbekannt" end
  return nil
end

--- Tooltip lines for a drop chance (provenance / sample size).
function ns:GetDropChanceTooltipLines(itemId, sourceId)
  local row = self:GetLootSourceRow(itemId, sourceId)
  local lines = {}
  if row then
    lines[#lines + 1] = formatPct(row.chance) or ""
    local credit = ns.LootSources and ns.LootSources.everloot and ns.LootSources.everloot.attribution
    lines[#lines + 1] = (credit and credit.credit) or "Everloot (CC BY-SA 4.0)"
    lines[#lines + 1] = string.format("Beobachtungen: %d", row.sampleSize or 0)
    if (row.sampleSize or 0) < 30 then
      lines[#lines + 1] = "Kleine Stichprobe – unsicher"
    end
    if ns.LootSources.everloot.dataAsOf then
      lines[#lines + 1] = "Stand: " .. tostring(ns.LootSources.everloot.dataAsOf)
    end
    lines[#lines + 1] = "Herkunft: forever_observed (kein offizieller Blizzard-Wert)"
    return lines
  end
  local text = self:GetDropRateText(itemId)
  if text then
    lines[#lines + 1] = text
    lines[#lines + 1] = "Herkunft: classic_reference (AtlasLoot-abgeleitet)"
  end
  return lines
end
