--[[ Central logical data accessors for TOXIQLOOT.
  Does not replace modular Data/* files; provides a single query surface.
]]
local _, ns = ...

ns.DataModel = ns.DataModel or {}
local DM = ns.DataModel

function DM:GetInstance(entryId)
  local e = ns.GetEntry and ns:GetEntry(entryId)
  if e and (e.category == "dungeons" or e.category == "raids") then
    return e
  end
  return e
end

function DM:GetBossGroup(entryId, groupId)
  local e = ns.GetEntry and ns:GetEntry(entryId)
  if not e or not e.groups then return nil end
  for _, g in ipairs(e.groups) do
    if g.id == groupId then return g, e end
  end
  return nil
end

function DM:GetBossNpcId(entryId, groupId)
  if ns.GetBossNpcId then
    return ns:GetBossNpcId(entryId, groupId)
  end
  local g = self:GetBossGroup(entryId, groupId)
  return g and g.npcId or nil
end

function DM:GetItemSources(itemId)
  return ns.GetItemSources and ns:GetItemSources(itemId) or {}
end

function DM:GetProfessionSpell(spellId)
  spellId = tonumber(spellId)
  if not spellId then return nil end
  local pdb = ns.ProfessionDB
  if not pdb then return nil end
  local forever = pdb.forever and pdb.forever.spells and pdb.forever.spells[spellId]
  local classic = pdb.spells and pdb.spells[spellId]
  local row = forever or classic
  if not row then return nil end
  return {
    spellId = spellId,
    itemId = row.itemId,
    minSkill = row.minSkill,
    mats = row.mats,
    counts = row.counts,
    qty = row.qty,
    recipeItemId = pdb.recipeItemForSpell and pdb.recipeItemForSpell[spellId],
    forever = forever ~= nil,
    source = forever and (forever.src or "forever_client") or "classic_reference",
  }
end

function DM:DescribeProvenance(tag)
  local map = {
    forever_observed = "In Forever beobachtet (Everloot)",
    forever_confirmed = "Forever-Zuordnung aus geprüfter Datenquelle",
    forever_client = "Forever-Clientdaten (Wago/DB2)",
    classic_reference = "Classic-Referenz",
    spyglass = "Spyglass (MIT)",
    atlasloot = "AtlasLoot Forever (GPL-2)",
    unknown = "Unbekannt",
  }
  return map[tag] or tag or "Unbekannt"
end
