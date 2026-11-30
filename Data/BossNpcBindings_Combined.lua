--[[ Combined boss NPC bindings loader hint: dropratesVote primary. ]]
local _, ns = ...
ns.BossNpcBindings = ns.BossNpcBindings or {}
-- Merge dropratesVote into everloot.byGroup slot used by BossNpcBindings.lua
do
  local src = ns.BossNpcBindings.dropratesVote and ns.BossNpcBindings.dropratesVote.byGroup
  if src then
    ns.BossNpcBindings.everloot = ns.BossNpcBindings.everloot or { byGroup = {}, attribution = { credit = "DropRates vote + Everloot when matched", licence = "mixed" } }
    ns.BossNpcBindings.everloot.byGroup = ns.BossNpcBindings.everloot.byGroup or {}
    for k, v in pairs(src) do
      ns.BossNpcBindings.everloot.byGroup[k] = v
    end
  end
end
