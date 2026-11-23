--[[ Relabel DropRates-vote NPC bindings as CANDIDATES only.
  Does not delete prior data. Sets status = "candidate" on every vote binding.
  Productive Forever % must ignore status ~= "verified".
]]
local _, ns = ...

ns.BossNpcBindings = ns.BossNpcBindings or {}

local vote = ns.BossNpcBindings.dropratesVote
if vote and vote.byGroup then
  for _, row in pairs(vote.byGroup) do
    row.status = "candidate"
    row.identityProvenance = "classic_reference_heuristic"
    row.verified = false
    -- Keep itemChances for research, but mark them non-productive
    if row.itemChances then
      for i = 1, #row.itemChances do
        row.itemChances[i].productive = false
        row.itemChances[i].blockedReason = "npc_identity_unverified"
      end
    end
  end
end

-- Do NOT merge candidates into a "verified" production table.
ns.BossNpcBindings.verified = ns.BossNpcBindings.verified or { byGroup = {} }
ns.BossNpcBindings.candidates = ns.BossNpcBindings.candidates or {}
ns.BossNpcBindings.candidates.dropratesVote = vote
