--[[ Safe boss-NPC lookup: ONLY status=="verified" may drive Forever %.
  Spyglass name-match bindings are candidates only (QA 2026-11-22).
  Heuristic DropRates-vote remains candidates and never drives %.
]]
local _, ns = ...

local MIN_SAMPLE = 5

local function key(entryId, groupId)
  if not entryId or not groupId then return nil end
  return tostring(entryId) .. "\0" .. tostring(groupId)
end

local function everlootRowForNpc(itemId, npcId)
  itemId = tonumber(itemId)
  npcId = tonumber(npcId)
  if not itemId or not npcId then return nil end
  local pack = ns.LootSources and ns.LootSources.everloot
  local rows = pack and pack.byItem and pack.byItem[itemId]
  if not rows then return nil end
  for i = 1, #rows do
    local r = rows[i]
    if r and tonumber(r.sourceId) == npcId and (r.sourceKind == "npc" or r.sourceKind == nil or r.sourceKind == "unknown") then
      return r
    end
  end
  return nil
end

function ns:GetBossNpcBindingCandidate(entryId, groupId)
  local k = key(entryId, groupId)
  local cand = ns.BossNpcBindings and ns.BossNpcBindings.candidates
  if cand then
    local sg = cand.spyglass and cand.spyglass.byGroup and cand.spyglass.byGroup[k]
    if sg then return sg end
    local vote = cand.dropratesVote and cand.dropratesVote.byGroup and cand.dropratesVote.byGroup[k]
    if vote then return vote end
  end
  local vote2 = ns.BossNpcBindings and ns.BossNpcBindings.dropratesVote and ns.BossNpcBindings.dropratesVote.byGroup
  return vote2 and vote2[k] or nil
end

function ns:GetBossNpcBindingVerified(entryId, groupId)
  local pack = ns.BossNpcBindings and ns.BossNpcBindings.verified
  local by = pack and pack.byGroup
  local b = by and by[key(entryId, groupId)] or nil
  if not b then return nil end
  if b.status ~= "verified" then return nil end
  -- Refuse spyglass-only / name-match provenance even if mistakenly marked verified
  if b.source == "spyglass" or b.trust == "spyglass_name_match" then
    return nil
  end
  if b.verified == false then
    return nil
  end
  return b
end

function ns:GetBossNpcBinding(entryId, groupId)
  return self:GetBossNpcBindingVerified(entryId, groupId)
end

function ns:GetBossNpcId(entryId, groupId)
  local b = self:GetBossNpcBindingVerified(entryId, groupId)
  return b and b.npcId or nil
end

function ns:GetBossScopedDropChance(entryId, groupId, itemId)
  itemId = tonumber(itemId)
  local b = self:GetBossNpcBindingVerified(entryId, groupId)
  if not b or not itemId then
    return nil
  end

  if b.itemChances then
    for i = 1, #b.itemChances do
      local r = b.itemChances[i]
      if r.itemId == itemId and r.provenance == "forever_observed" then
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
          verified = true,
        }
      end
    end
  end

  local er = everlootRowForNpc(itemId, b.npcId)
  if er and er.provenance == "forever_observed" then
    if (er.sampleSize or 0) < MIN_SAMPLE then
      return "Unbekannt", { smallSample = true, sampleSize = er.sampleSize, npcId = b.npcId }
    end
    local s = string.format("%.1f", er.chance):gsub("%.", ",")
    return s .. " %", {
      sampleSize = er.sampleSize,
      npcId = b.npcId,
      provenance = "forever_observed",
      source = "everloot",
      tier = er.tier,
      verified = true,
      linkedVia = b.source or "verified_npc",
    }
  end

  return nil
end
