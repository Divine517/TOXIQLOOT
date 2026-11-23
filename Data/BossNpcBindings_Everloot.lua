--[[
  TOXIQLOOT – Boss NPC bindings from Everloot Forever observations.
  Provenance: forever_observed (Everloot CC BY-SA 4.0).
  Method: groupName == sourceName (normalized) AND shared itemId in group loot.
  NOT derived from DungeonJournal. Not official Blizzard rates.
  importedAt: 2026-11-22T16:06:42Z
  bindings: 0  bossScopedChances_ge5: 0
]]

local _, ns = ...
ns.BossNpcBindings = ns.BossNpcBindings or {}
ns.BossNpcBindings.everloot = {
  importedAt = "2026-11-22T16:06:42Z",
  attribution = {
    licence = "CC BY-SA 4.0",
    credit = "Data from Everloot (https://everloot.app), CC BY-SA 4.0.",
    source = "https://everloot.app/database/drops",
  },
  -- key = entryId .. "\0" .. groupId
  byGroup = {
  },
}
