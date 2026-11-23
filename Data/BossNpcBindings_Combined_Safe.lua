--[[ SAFE combined loader: do NOT promote DropRates-vote into verified production.
  Replaces the unsafe Combined.lua behaviour (vote → everloot.byGroup).
]]
local _, ns = ...
ns.BossNpcBindings = ns.BossNpcBindings or {}

-- Clear any previously merged heuristic table from unsafe Combined.lua if it ran.
if ns.BossNpcBindings.everloot and ns.BossNpcBindings.everloot.byGroup then
  -- Only wipe if it looks like vote-merge (has voteCount fields)
  local looksLikeVote = false
  for _, row in pairs(ns.BossNpcBindings.everloot.byGroup) do
    if row.voteCount or row.source == "droprates_vote" then
      looksLikeVote = true
      break
    end
  end
  if looksLikeVote then
    ns.BossNpcBindings.everloot.byGroup = {}
  end
end

ns.BossNpcBindings.verified = ns.BossNpcBindings.verified or {
  byGroup = {},
  note = "Empty until independently verified Forever NPC identities exist.",
}
