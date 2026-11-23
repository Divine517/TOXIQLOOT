--[[ Bridge: prefer Forever-observed LootSources for drop display.
  Keeps original GetDropRateText as classic fallback via GetDropRateTextClassic.
]]
local _, ns = ...

ns.GetDropRateTextClassic = ns.GetDropRateText

function ns:GetDropRateText(itemId)
  -- Prefer Forever-observed display; still allow classic fallback for coverage.
  local forever = self.GetDropChanceDisplay and self:GetDropChanceDisplay(itemId, { allowClassic = false })
  if forever then
    return forever
  end
  -- Classic reference: keep prior wording but mark in tooltip via GetDropChanceTooltipLines.
  if self.GetDropRateTextClassic then
    return self:GetDropRateTextClassic(itemId)
  end
  return nil
end
