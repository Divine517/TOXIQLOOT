--[[ Concrete recipe source (Fundort) from Data/Crafting/RecipeSourceDetails_v1.lua
  + Data/Crafting/NpcNames_RecipeSources.lua (Tradebook MIT / LibProfessionDB MIT; NPC names English, Tradebook only).
  Wraps the existing bridge; the UI keeps calling ns:GetRecipeFundortText(spellId).
  Describes where the recipe (pattern / plans / trainer) comes from, never where the crafted product is sold.
  Order: Forever-Händler geprüft > TOXIQLOOT-Lootfundort > nicht in Forever > Lehrer im Forever-Lehrerfenster gesichtet
  > mit Beruf erlernt > Forever-Drop/Quest > Drop (Tradebook) > Händler 1 Quelle > Vanilla-Listen > altes Label.
  No drop chances and no zone names from data: zone only via C_Map at runtime, else omitted.
]]
local _, ns = ...

local _prev = ns.GetRecipeFundortText
local MAX_LEN = 80

local function detailsFor(spellId)
  local p = ns.RecipeSourceDetails and ns.RecipeSourceDetails.bySpell
  return p and p[spellId]
end

local function npcRow(id)
  local p = ns.RecipeSourceNpcs and ns.RecipeSourceNpcs.byId
  return p and p[id]
end

local zoneCache = {}
local function zoneName(mapId)
  if not mapId then return nil end
  local c = zoneCache[mapId]
  if c ~= nil then return c or nil end
  local name
  if C_Map and C_Map.GetMapInfo then
    local ok, info = pcall(C_Map.GetMapInfo, mapId)
    if ok and type(info) == "table" and type(info.name) == "string" and info.name ~= "" then
      name = info.name
    end
  end
  zoneCache[mapId] = name or false
  return name
end

local function contains(list, v)
  if not list then return false end
  for i = 1, #list do
    if list[i] == v then return true end
  end
  return false
end

local function factionRank(id)
  return ns.NpcFactionRank and ns:NpcFactionRank(id) or 0
end

-- Best id: faction view (passend > unbekannt > Gegenfraktion, Data/NpcFaction_v1.lua), then
-- in `prefer` (e.g. confirmed droppers) > named with map > named > first.
local function pickNpc(ids, prefer)
  if not ids or #ids == 0 then return nil end
  local passes = {
    function(id, r) return contains(prefer, id) and r and r.n and r.m end,
    function(id, r) return contains(prefer, id) and r and r.n end,
    function(_, r) return r and r.n and r.m end,
    function(_, r) return r and r.n end,
  }
  local best, bestRank, bestPass
  for i = 1, #ids do
    local r = npcRow(ids[i])
    local pass = #passes + 1
    for p = prefer and 1 or 3, #passes do
      if passes[p](ids[i], r) then pass = p break end
    end
    local rank = factionRank(ids[i])
    if not best or rank < bestRank or (rank == bestRank and pass < bestPass) then
      best, bestRank, bestPass = ids[i], rank, pass
    end
  end
  return best, npcRow(best)
end

-- Only with a NpcFaction entry; unknown stays unlabelled (never "neutral").
local function factionTail(id)
  local a = ns.NpcAccess and ns:NpcAccess(id)
  local label = a and a ~= "U" and ns.FactionLabel and ns:FactionLabel(a)
  return label and (" · " .. label) or ""
end

local function npcLabel(id, r, withZone)
  local name = r and r.n
  local zone = withZone and r and zoneName(r.m) or nil
  if name and zone then return string.format("%s (#%d, %s)", name, id, zone) end
  -- withZone requested but no uiMapId in RecipeSourceNpcs: say so (never invent a zone)
  if name and withZone then return string.format("%s (#%d, Ort unbekannt)", name, id) end
  if name then return string.format("%s (#%d)", name, id) end
  return "NPC #" .. id
end

local function npcLine(kind, ids, total, status, prefer)
  local id, r = pickNpc(ids, prefer)
  if not id then return nil end
  local more = (tonumber(total) or #ids) - 1
  local tail = status and (" · " .. status) or ""
  if more > 0 then tail = tail .. " · +" .. more .. " weitere" end
  local fac = factionTail(id)
  local s = kind .. ": " .. npcLabel(id, r, true) .. fac .. tail
  -- Tagged NPCs sit in capitals/starting zones, so a shown zone already implies the faction.
  if #s > MAX_LEN then s = kind .. ": " .. npcLabel(id, r, true) .. tail end
  if #s > MAX_LEN then s = kind .. ": " .. npcLabel(id, r, false) .. fac .. tail end
  return s
end

local function questLine(ids, status)
  local q = ids and ids[1]
  if not q then return nil end
  local names = ns.RecipeSourceNpcs and ns.RecipeSourceNpcs.quests
  local name = names and names[q]
  local s = "Quest: " .. (name and (name .. " (#" .. q .. ")") or ("#" .. q))
  if status then s = s .. " · " .. status end
  if #ids > 1 then s = s .. " · +" .. (#ids - 1) .. " weitere" end
  return s
end

local function labelText(spellId)
  local p = ns.ProfessionRecipeSources and ns.ProfessionRecipeSources.bySpell
  local row = p and p[spellId]
  return row and row.text
end

-- All concrete source lines for a recipe spell, best first. Second result: TOXIQLOOT loot line used.
function ns:GetRecipeSourceLines(spellId)
  spellId = tonumber(spellId)
  if not spellId then return {} end
  local out = {}
  local function add(s) if s and s ~= "" then out[#out + 1] = s end end

  local existing = _prev and _prev(self, spellId) or nil
  if existing == "" then existing = nil end
  local loot = existing and existing ~= labelText(spellId) and existing or nil

  local d = detailsFor(spellId)
  if not d then
    add(existing)
    return out, loot ~= nil
  end

  local vanilla = d.b and "Vanilla unbestätigt" or nil

  add(npcLine("Händler", d.v, d.vn, "Forever-geprüft"))
  add(loot)
  if not d.v and (d.x == 1 or d.x == 4) then add("Nicht in Forever (laut Tradebook-Prüfung)") end
  add(npcLine("Lehrer", d.ts, d.tsn, "Forever gesichtet"))
  if d.a == 1 then add("Mit Beruf erlernt") end
  add(npcLine("Drop", d.fd, d.fdn, "Forever-geprüft"))
  add(questLine(d.fq, "Forever-geprüft"))
  if d.dr then
    local id = pickNpc(d.dr, d.drc)
    add(npcLine("Drop", d.dr, #d.dr, contains(d.drc, id) and "2 Quellen" or "1 Quelle", d.drc))
  end
  if d.w then add(string.format("Weltdrop (Gegner Stufe %d-%d)", d.w[1], d.w[2])) end
  add(npcLine("Händler", d.u, d.un, "1 Quelle, unbestätigt"))
  if not d.ts then
    if d.t then
      add(npcLine("Lehrer", d.t, d.tn, vanilla))
    elseif d.tr == 1 then
      add("Lehrer (laut Forever-Prüfung)")
    elseif d.tr == 2 then
      add("Lehrer (unbestätigt)")
    end
  end
  if not d.dr then add(npcLine("Drop", d.d, d.dn, vanilla)) end
  add(questLine(d.q, vanilla))
  if d.c and d.c[1] then
    add("Behälter: Gegenstand #" .. d.c[1] .. (vanilla and (" · " .. vanilla) or ""))
  end
  if #out == 0 then
    if d.x == 2 then add("Quellen uneinig (Tradebook)") end
    if d.x == 3 then add("Kein Forever-Händler bekannt") end
  end
  if #out == 0 then add(existing) end
  return out, loot ~= nil
end

function ns:GetRecipeFundortText(spellId)
  local lines = self:GetRecipeSourceLines(spellId)
  local first = lines[1]
  if not first then return nil end
  if #lines > 1 then
    local more = string.format("%s (+%d Quellenart%s)", first, #lines - 1, #lines > 2 and "en" or "")
    if #more <= MAX_LEN + 10 then return more end
  end
  return first
end
