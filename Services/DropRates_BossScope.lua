--[[ Prefer boss-scoped Everloot chances when entry/group context is known. ]]
local _, ns = ...

ns.GetDropChanceDisplayUnscoped = ns.GetDropChanceDisplay

function ns:GetDropChanceDisplay(itemId, opts)
  opts = opts or {}
  if opts.entryId and opts.groupId and self.GetBossScopedDropChance then
    local text = self:GetBossScopedDropChance(opts.entryId, opts.groupId, itemId)
    if text then return text end
  end
  if opts.npcId and self.GetLootSourceRow then
    local row = self:GetLootSourceRow(itemId, opts.npcId)
    if row and (row.sampleSize or 0) >= 5 then
      local s = string.format("%.1f", row.chance):gsub("%.", ",")
      return s .. " %"
    end
  end
  if self.GetDropChanceDisplayUnscoped then
    return self:GetDropChanceDisplayUnscoped(itemId, opts)
  end
  return nil
end
