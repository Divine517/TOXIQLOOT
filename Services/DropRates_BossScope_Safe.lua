--[[ Boss-list Forever %: only verified boss-scoped Everloot, else Unbekannt.
  Does not use heuristic NPC bindings. Does not silently show classic as Forever.
  Classic comparison remains available via GetDropRateTextClassic / tooltips only.
]]
local _, ns = ...

local _prev = ns.GetDropChanceDisplay

function ns:GetDropChanceDisplay(itemId, opts)
  opts = opts or {}
  local inBossContext = opts.entryId and opts.groupId

  if inBossContext then
    if self.GetBossScopedDropChance then
      local text = self:GetBossScopedDropChance(opts.entryId, opts.groupId, itemId)
      if text then return text end
    end
    -- No verified forever boss link → honest unknown (not classic, not heuristic)
    if opts.showUnknown ~= false then
      return "Unbekannt"
    end
    return nil
  end

  -- Non-boss contexts (search etc.): previous unscoped forever/classic behaviour
  if _prev then
    return _prev(self, itemId, opts)
  end
  return nil
end

function ns:GetDropChanceTooltipLines(itemId, sourceId)
  local lines = {}
  -- If we have a verified binding in current UI state, prefer that — callers may pass opts later.
  local forever = self.GetLootSourceRow and self:GetLootSourceRow(itemId, sourceId)
  if forever and (forever.sampleSize or 0) >= 5 then
    local s = string.format("%.1f", forever.chance):gsub("%.", ",")
    lines[#lines + 1] = s .. " % (Everloot, Gegenstandsebene – nicht bossbestätigt)"
    local credit = ns.LootSources and ns.LootSources.everloot and ns.LootSources.everloot.attribution
    lines[#lines + 1] = (credit and credit.credit) or "Everloot (CC BY-SA 4.0)"
    lines[#lines + 1] = string.format("Beobachtungen: %d", forever.sampleSize or 0)
    if (forever.sampleSize or 0) < 30 then
      lines[#lines + 1] = "Kleine Stichprobe – unsicher"
    end
    lines[#lines + 1] = "Hinweis: Ohne bestätigte Boss-NPC-ID keine bossgenaue Forever-%"
  end
  if self.GetDropRateTextClassic then
    local classic = self:GetDropRateTextClassic(itemId)
    if classic then
      lines[#lines + 1] = "Classic-Vergleich: " .. classic
      lines[#lines + 1] = "Herkunft: classic_reference (kein Forever-Messwert)"
    end
  end
  if #lines == 0 then
    lines[1] = "Dropchance: Unbekannt"
  end
  return lines
end
