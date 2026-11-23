--[[ Kontextbezogener Fraktionsblick (kein globaler Alles-Filter).
  ns.db.factionView = "auto" | "Alliance" | "Horde" | "both" (nicht unter filters: SanitizeFilters
  verwirft unbekannte Keys). Auto liest UnitFactionGroup("player") bei jedem Aufruf (Twinks);
  fehlt die API oder liefert sie nichts Eindeutiges → wie "both".
  Ausblenden nur mit Beleg: Item-Tag (Data/FactionTags_v1.lua) in PvP/Sammlungen/Fraktionen,
  Gruppen-Tag (Alcaz, Krol'Dok, Wintersäbler) überall. Ohne Tag = unbekannt = sichtbar.
  Rezepte werden nie ausgeblendet; RecipeSource_Details sortiert nur die NPC-Wahl.
]]
local _, ns = ...

local VIEWS = { "auto", "Alliance", "Horde", "both" }
local VALID = { auto = true, Alliance = true, Horde = true, both = true }
local SHORT = { Alliance = "A", Horde = "H" }
-- Item tags only where AtlasLoot data is faction-bound; boss loot stays shared.
local ITEM_TAG_CATEGORIES = { pvp = true, collections = true, factions = true }

local function itemTags()
  local t = ns.FactionTags
  return t and t.byItem
end

local function groupTags()
  local t = ns.FactionTags
  return t and t.byEntryGroup
end

function ns:GetFactionView()
  local v = ns.db and ns.db.factionView
  if not VALID[v] then v = "auto" end
  return v
end

function ns:SetFactionView(v)
  if not VALID[v] then v = "auto" end
  if ns.db then ns.db.factionView = v end
  return v
end

function ns:CycleFactionView()
  local cur = self:GetFactionView()
  for i = 1, #VIEWS do
    if VIEWS[i] == cur then return self:SetFactionView(VIEWS[(i % #VIEWS) + 1]) end
  end
  return self:SetFactionView("auto")
end

function ns:GetPlayerFaction()
  if type(UnitFactionGroup) ~= "function" then return nil end
  local ok, f = pcall(UnitFactionGroup, "player")
  if ok and (f == "Alliance" or f == "Horde") then return f end
  return nil
end

-- "Alliance" | "Horde" | "both"
function ns:GetResolvedFaction()
  local v = self:GetFactionView()
  if v == "auto" then return self:GetPlayerFaction() or "both" end
  if v == "Alliance" or v == "Horde" then return v end
  return "both"
end

-- "A" | "H" | nil (unknown)
function ns:ItemFactionTag(itemId)
  local t = itemTags()
  return t and t[tonumber(itemId)] or nil
end

function ns:GroupFactionTag(entryId, groupId)
  local t = groupTags()
  if not t or entryId == nil or groupId == nil then return nil end
  return t[tostring(entryId) .. "/" .. tostring(groupId)]
end

local function foreign(tag, resolved)
  return tag ~= nil and resolved ~= "both" and tag ~= SHORT[resolved]
end

-- groupName is accepted for callers that only know the label; tags are id-based only.
function ns:GroupPassesFaction(entryId, groupId, groupName)
  return not foreign(self:GroupFactionTag(entryId, groupId), self:GetResolvedFaction())
end

function ns:ItemPassesFaction(itemId, entryId, groupId)
  local resolved = self:GetResolvedFaction()
  if resolved == "both" then return true end
  if foreign(self:GroupFactionTag(entryId, groupId), resolved) then return false end
  local entry = entryId and ns.GetEntry and ns:GetEntry(entryId)
  if entry and ITEM_TAG_CATEGORIES[entry.category] then
    return not foreign(self:ItemFactionTag(itemId), resolved)
  end
  return true
end

-- "A" | "H" | "B" | "U"
function ns:NpcAccess(npcId)
  local t = ns.NpcFaction and ns.NpcFaction.byNpc
  return (t and t[tonumber(npcId)]) or "U"
end

-- 0 = passt zur Sicht (oder beide), 1 = unbekannt, 2 = nur Gegenfraktion
function ns:NpcFactionRank(npcId)
  local resolved = self:GetResolvedFaction()
  if resolved == "both" then return 0 end
  local a = self:NpcAccess(npcId)
  if a == "B" or a == SHORT[resolved] then return 0 end
  if a == "U" then return 1 end
  return 2
end

function ns:FactionLabel(tag)
  if tag == "A" or tag == "Alliance" then return "Allianz" end
  if tag == "H" or tag == "Horde" then return "Horde" end
  if tag == "B" then return "beide Fraktionen" end
  return nil
end

function ns:FactionViewLabel()
  local v = self:GetFactionView()
  if v == "auto" then
    local p = self:GetPlayerFaction()
    return "Auto" .. (p and (" · " .. SHORT[p]) or "")
  end
  if v == "both" then return "Beide" end
  return self:FactionLabel(v)
end

-- Marker for item rows: in "both" for every known tag, otherwise only when a known
-- opposite-faction item stays visible (categories without item filtering, e.g. raids).
function ns:ItemFactionMarker(itemId)
  local tag = self:ItemFactionTag(itemId)
  if not tag then return nil end
  local resolved = self:GetResolvedFaction()
  if resolved ~= "both" and tag == SHORT[resolved] then return nil end
  if tag == "A" then return "|cff4da6ff[A]|r" end
  return "|cffe8616b[H]|r"
end

-- Faction pass after the existing quality/slot/type filters (rows carry entryId via Nav_EntryId).
local _filterRows = ns.FilterRows
function ns:FilterRows(rows, filters)
  local out = _filterRows(self, rows, filters)
  if self:GetResolvedFaction() == "both" then return out end
  local kept = {}
  for _, row in ipairs(out) do
    if row.spellId or not row.itemId or self:ItemPassesFaction(row.itemId, row.entryId, row.groupId) then
      kept[#kept + 1] = row
    end
  end
  return kept
end

-- Group lists (mid tree + right overview): drop opposite-faction groups and groups that only
-- become empty through the faction pass; counts reflect what the item list will show.
local _entryGroups = ns.GetEntryGroups
function ns:GetEntryGroups(entry)
  local list = _entryGroups(self, entry)
  if not entry or self:GetResolvedFaction() == "both" then return list end
  local byId = {}
  for _, g in ipairs(entry.groups or {}) do
    if g.id ~= nil then byId[g.id] = g end
  end
  local out = {}
  for _, g in ipairs(list) do
    if self:GroupPassesFaction(entry.id, g.id, g.name) then
      local raw = byId[g.id]
      if raw and ITEM_TAG_CATEGORIES[entry.category] and (g.itemCount or 0) > 0 then
        local n = 0
        for _, it in ipairs(raw.items or {}) do
          if tonumber(it.spellId) then
            n = n + 1
          else
            local id = tonumber(it.itemId or it.id)
            if id and self:ItemPassesFaction(id, entry.id, g.id) then n = n + 1 end
          end
        end
        if n > 0 then
          local c = {}
          for k, v in pairs(g) do c[k] = v end
          c.itemCount = n
          out[#out + 1] = c
        end
      else
        out[#out + 1] = g
      end
    end
  end
  return out
end
