--[[ Drop rate lookup (from Data/DropRates.lua). ]]
local _, ns = ...

function ns:GetDropRateText(itemId)
  itemId = tonumber(itemId)
  local by = ns.DropRates and ns.DropRates.byItem
  local rows = itemId and by and by[itemId]
  if not rows or #rows == 0 then return nil end
  local minR, maxR = rows[1][2], rows[1][2]
  for i = 2, #rows do
    local r = rows[i][2]
    if r < minR then minR = r end
    if r > maxR then maxR = r end
  end
  if #rows == 1 or math.abs(maxR - minR) < 0.05 then
    return string.format("%.1f%% Dropchance", minR)
  end
  return string.format("%.1f–%.1f%% Dropchance", minR, maxR)
end
