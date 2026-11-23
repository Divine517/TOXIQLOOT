--[[ Resolve Everloot-observed NPC IDs for TOXIQLOOT boss groups.
  Data: Data/BossNpcBindings_Everloot.lua (CC BY-SA 4.0 Everloot).
]]
local _, ns = ...

local MIN_SAMPLE = 5

local function key(entryId, groupId)
  if not entryId or not groupId then return nil end
  return tostring(entryId) .. "\0" .. tostring(groupId)
end

function ns:GetBossNpcBinding(entryId, groupId)
  local pack = ns.BossNpcBindings and ns.BossNpcBindings.everloot
  local by = pack and pack.byGroup
  if not by then return nil end
  return by[key(entryId, groupId)]
end

function ns:GetBossNpcId(entryId, groupId)
  local b = self:GetBossNpcBinding(entryId, groupId)
  return b and b.npcId or nil
end

--- Boss-scoped Forever chance for an item in a known group.
-- @return chanceText or nil, meta
function ns:GetBossScopedDropChance(entryId, groupId, itemId)
  itemId = tonumber(itemId)
  local b = self:GetBossNpcBinding(entryId, groupId)
  if not b or not itemId or not b.itemChances then return nil end
  for i = 1, #b.itemChances do
    local r = b.itemChances[i]
    if r.itemId == itemId then
      -- Only show % for Forever-observed Everloot rows attached to this npc
      if r.provenance and r.provenance ~= "forever_observed" then
        return nil
      end
      if (r.sampleSize or 0) < MIN_SAMPLE then
        return "Unbekannt", { smallSample = true, sampleSize = r.sampleSize, npcId = b.npcId }
      end
      local s = string.format("%.1f", r.chance):gsub("%.", ",")
      return s .. " %", {
        sampleSize = r.sampleSize,
        npcId = b.npcId,
        provenance = "forever_observed",
        source = "everloot",
        tier = r.tier,
      }
    end
  end
  return nil
end
