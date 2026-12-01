--[[ Phase 4: compact right-column text for item main rows.
  Prefer Forever Drop% (boss-safe). Else Kurzquelle from existing bridges.
  No Wowhead live data. No invented NPC/zone/%. Encounter≠NPC not mixed.
]]
local _, ns = ...

local MIN_SAMPLE = 5

local function clip(s, maxLen)
  if not s or s == "" then return s end
  if #s <= maxLen then return s end
  return s:sub(1, math.max(1, maxLen - 3)) .. "..."
end

local function npcLabel(sourceId, sourceName)
  if sourceName and sourceName ~= "" then return sourceName end
  local pack = ns.RecipeSourceNpcs and ns.RecipeSourceNpcs.byId
  local row = pack and sourceId and pack[sourceId]
  if row and row.n and row.n ~= "" then return row.n end
  if sourceId then return "NPC #" .. tostring(sourceId) end
  return nil
end

--- Right-column label for an item list row.
-- @return text, kind  kind = drop|source|vendor|registry|unknown
function ns:GetItemRowAsideDisplay(itemId, opts)
  opts = opts or {}
  itemId = tonumber(itemId)
  if not itemId then return "Unbekannt", "unknown" end

  local inBossContext = opts.entryId and opts.groupId

  -- 1) Drop% via existing boss-safe / Everloot / classic path (no forced Unbekannt yet)
  if self.GetDropChanceDisplay then
    local drop = self:GetDropChanceDisplay(itemId, {
      showUnknown = false,
      allowClassic = opts.allowClassic,
      entryId = opts.entryId,
      groupId = opts.groupId,
      groupName = opts.groupName,
      sourceId = opts.sourceId,
    })
    if drop and drop ~= "" and drop ~= "Unbekannt" then
      return drop, "drop"
    end
  end

  -- Boss lists: no verified Forever % → honest unknown (do not leak unscoped Everloot as boss fact)
  if inBossContext then
    return "Unbekannt", "unknown"
  end

  -- 2) Kurzquelle: best Everloot row name (even when n < MIN_SAMPLE → name only, no fake %)
  if self.GetLootSourceRow then
    local row = self:GetLootSourceRow(itemId, opts.sourceId)
    if row and row.sourceId then
      local name = npcLabel(row.sourceId, row.sourceName)
      if name and name ~= "" then
        local n = row.sampleSize or 0
        if n >= MIN_SAMPLE and row.chance ~= nil then
          -- Should normally have been caught in step 1; keep as safety
          local s = string.format("%.1f", row.chance):gsub("%.", ",")
          return clip(name, 14) .. " " .. s .. "%", "drop"
        end
        return clip(name, 18), "source"
      end
    end
  end

  -- 3) Vendor
  local buy = self.GetItemBuyPriceText and self:GetItemBuyPriceText(itemId)
  if buy and buy ~= "" then
    return "Kauf", "vendor"
  end

  -- 4) Katalog-Kurzpfad
  local sources = self.GetItemSources and self:GetItemSources(itemId)
  if sources and #sources > 0 then
    local s = sources[1]
    local label = s.entryName or s.groupName or "Katalog"
    return clip(tostring(label), 18), "registry"
  end

  return "Unbekannt", "unknown"
end
