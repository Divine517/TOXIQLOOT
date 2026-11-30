--[[ Compact item/recipe acquisition view for expandable list rows (UX Variante A + Tooltip B).
  Display: Typ · Name · Zone|Ort unbekannt · Drop% (only when sampleSize allows).
  Details (NPC-ID, Stichprobe, Katalog, Classic, Status) go into tipLines for tooltips.
  Never invents zones, coordinates, NPCs, or drop %. No Spyglass encounter→NPC binding.
]]
local _, ns = ...

local MIN_SAMPLE_FOR_PCT = 5
local SMALL_SAMPLE = 30
local DEFAULT_MAX_NPC = 8

local function formatPct(chance)
  if chance == nil then return nil end
  local s = string.format("%.1f", chance)
  s = s:gsub("%.", ",")
  return s .. " %"
end

local function zoneName(uiMapId)
  uiMapId = tonumber(uiMapId)
  if not uiMapId then return nil end
  if C_Map and C_Map.GetMapInfo then
    local ok, info = pcall(C_Map.GetMapInfo, uiMapId)
    if ok and type(info) == "table" and type(info.name) == "string" and info.name ~= "" then
      return info.name
    end
  end
  return nil
end

local function npcPack(sourceId)
  local pack = ns.RecipeSourceNpcs and ns.RecipeSourceNpcs.byId
  return pack and pack[sourceId]
end

local function npcName(sourceId, sourceName, sourceKind)
  if sourceName and sourceName ~= "" then return sourceName end
  local row = npcPack(sourceId)
  if row and row.n and row.n ~= "" then return row.n end
  if sourceKind and sourceKind ~= "npc" then
    return "Objekt #" .. tostring(sourceId)
  end
  return "NPC #" .. tostring(sourceId)
end

local function npcZone(sourceId)
  local row = npcPack(sourceId)
  if not row or not row.m then return nil end
  return zoneName(row.m)
end

local function locLabel(zone)
  return zone or "Ort unbekannt"
end

local function groupDisplay(entryName, groupName)
  local g = groupName or "?"
  if ns.ProfessionGroupLabel then
    g = ns:ProfessionGroupLabel(g) or g
  elseif ns.CraftingGroupLabel then
    g = ns:CraftingGroupLabel(g) or g
  end
  return string.format("%s › %s", entryName or "?", g)
end

local function addLine(lines, text, subKind, tipLines, extra)
  local row = {
    text = text,
    subKind = subKind or "detail",
    tipLines = tipLines,
  }
  if extra then
    for k, v in pairs(extra) do row[k] = v end
  end
  lines[#lines + 1] = row
end

local function dropPctParts(chance, sampleSize)
  local n = sampleSize or 0
  local short, tipExtra
  if n >= MIN_SAMPLE_FOR_PCT and chance ~= nil then
    short = formatPct(chance)
    tipExtra = string.format("Stichprobe n=%d", n)
    if n < SMALL_SAMPLE then tipExtra = tipExtra .. " (klein)" end
  else
    short = "Unbekannt"
    if n > 0 then
      tipExtra = string.format("Zu wenig Beobachtungen (n=%d) – keine %%", n)
    else
      tipExtra = "Keine Stichprobe – keine %"
    end
  end
  return short, tipExtra
end

--- Compact acquisition lines for a crafted/loot item.
-- opts.maxNpc (default 8), opts.skipRegistry, opts.skipClassic, opts.skipEmpty
function ns:GetItemAcquisitionView(itemId, opts)
  opts = opts or {}
  itemId = tonumber(itemId)
  local maxNpc = tonumber(opts.maxNpc) or DEFAULT_MAX_NPC
  local lines = {}
  local out = {
    lines = lines,
    totalDrops = 0,
    shownDrops = 0,
    hasDrops = false,
    hasVendor = false,
    hasRegistry = false,
  }
  if not itemId or itemId <= 0 then return out end

  if self.ItemFactionMarker then
    local mk = self:ItemFactionMarker(itemId)
    if mk and mk ~= "" then
      addLine(lines, "Fraktion · " .. mk, "faction", { "Fraktionsmarker aus TOXIQLOOT-Daten" })
    end
  end

  -- Forever Everloot first (player-facing priority)
  local pack = ns.LootSources and ns.LootSources.everloot
  local rows = pack and pack.byItem and pack.byItem[itemId]
  if rows and #rows > 0 then
    local sorted = {}
    for i = 1, #rows do sorted[i] = rows[i] end
    table.sort(sorted, function(a, b)
      local sa, sb = a.sampleSize or 0, b.sampleSize or 0
      if sa ~= sb then return sa > sb end
      return (a.chance or 0) > (b.chance or 0)
    end)
    out.totalDrops = #sorted
    out.hasDrops = true
    local shown = 0
    for i = 1, #sorted do
      if shown >= maxNpc then break end
      local r = sorted[i]
      local sid = tonumber(r.sourceId)
      if sid then
        shown = shown + 1
        local kind = r.sourceKind or "npc"
        local typ = (kind ~= "npc") and "Objekt" or "Drop"
        local name = npcName(sid, r.sourceName, kind)
        local zone = npcZone(sid)
        local pctShort, pctTip = dropPctParts(r.chance, r.sampleSize)
        local text = string.format("%s · %s · %s · %s", typ, name, locLabel(zone), pctShort)
        local tip = {
          string.format("NPC/Objekt-ID: %d", sid),
          "Zone: " .. (zone or "nicht in RecipeSourceNpcs belegt (Ort unbekannt)"),
          pctTip,
          "Quelle: Forever Everloot (beobachtet)",
        }
        addLine(lines, text, "drop", tip, { sourceId = sid })
      end
    end
    out.shownDrops = shown
    if out.totalDrops > shown then
      local moreTip = {}
      for i = shown + 1, math.min(out.totalDrops, shown + 20) do
        local r = sorted[i]
        local sid = tonumber(r.sourceId)
        if sid then
          local pctShort = dropPctParts(r.chance, r.sampleSize)
          moreTip[#moreTip + 1] = string.format(
            "%s · %s · %s",
            npcName(sid, r.sourceName, r.sourceKind),
            locLabel(npcZone(sid)),
            pctShort
          )
        end
      end
      if out.totalDrops > shown + 20 then
        moreTip[#moreTip + 1] = string.format("… und %d weitere", out.totalDrops - shown - 20)
      end
      addLine(
        lines,
        string.format("+%d weitere Beutequellen", out.totalDrops - shown),
        "more",
        moreTip
      )
    end
  end

  -- Vendor / costs (single compact line; details in tip)
  local tipBuy = self.GetItemBuyPriceTooltip and self:GetItemBuyPriceTooltip(itemId)
  local textBuy = self.GetItemBuyPriceText and self:GetItemBuyPriceText(itemId)
  if (tipBuy and tipBuy ~= "") or (textBuy and textBuy ~= "") then
    out.hasVendor = true
    addLine(
      lines,
      "Kauf · " .. (textBuy or tipBuy),
      "vendor",
      { tipBuy or textBuy, "Nur belegte Kaufpreis-Daten – kein erfundener Händlername" }
    )
  end

  -- Registry (compact; optional skip for recipe-created expand)
  if not opts.skipRegistry then
    local sources = self.GetItemSources and self:GetItemSources(itemId)
    if sources and #sources > 0 then
      out.hasRegistry = true
      local show = math.min(3, #sources)
      for i = 1, show do
        local s = sources[i]
        local path = groupDisplay(s.entryName, s.groupName)
        addLine(lines, "Katalog · " .. path, "registry", {
          "TOXIQLOOT-Eintrag (Navigation)",
          path,
          "Keine Dropchance – nur Katalogzuordnung",
        })
      end
      if #sources > show then
        local moreTip = {}
        for i = show + 1, #sources do
          moreTip[#moreTip + 1] = groupDisplay(sources[i].entryName, sources[i].groupName)
        end
        addLine(lines, string.format("+%d weitere Katalogeinträge", #sources - show), "more", moreTip)
      end
    end
  end

  -- Classic reference: prefer tooltip-only summary line
  if not opts.skipClassic then
    local classic = ns.DropRates and ns.DropRates.byItem and ns.DropRates.byItem[itemId]
    if classic and #classic > 0 then
      local tip = { "Classic-Referenz – kein Forever-Messwert" }
      for i = 1, math.min(8, #classic) do
        local c = classic[i]
        tip[#tip + 1] = string.format("NPC #%s · Ref. %s", tostring(c[1]), formatPct(c[2]) or "?")
      end
      if #classic > 8 then tip[#tip + 1] = string.format("… +%d", #classic - 8) end
      addLine(
        lines,
        string.format("Classic-Ref · %d Einträge (Details im Tooltip)", #classic),
        "classic",
        tip
      )
    end
  end

  if #lines == 0 and not opts.skipEmpty then
    addLine(lines, "Keine belegten Bezugsquellen", "empty", {
      "In Everloot, Katalog und Kaufpreis-Daten nichts belegt",
      "Keine Standorte oder Chancen erfunden",
    })
  end
  return out
end

local function recipeNpcCompact(kind, ids, total, status, prefer)
  if not ids or #ids == 0 then return nil end
  -- Reuse RecipeSource_Details pick via GetRecipeSourceLines structure: pick first with map prefer
  local pack = ns.RecipeSourceNpcs and ns.RecipeSourceNpcs.byId
  local bestId, bestRow, bestScore
  for i = 1, #ids do
    local id = ids[i]
    local r = pack and pack[id]
    local score = 0
    if prefer then
      for p = 1, #prefer do
        if prefer[p] == id then score = score + 100 break end
      end
    end
    if r and r.n then score = score + 10 end
    if r and r.m then score = score + 5 end
    if ns.NpcFactionRank then score = score - (ns:NpcFactionRank(id) or 0) end
    if not bestId or score > bestScore then
      bestId, bestRow, bestScore = id, r, score
    end
  end
  if not bestId then return nil end
  local name = (bestRow and bestRow.n and bestRow.n ~= "") and bestRow.n or ("NPC #" .. bestId)
  local zone = bestRow and bestRow.m and zoneName(bestRow.m) or nil
  local more = (tonumber(total) or #ids) - 1
  local text = string.format("%s · %s · %s", kind, name, locLabel(zone))
  if more > 0 then text = text .. string.format(" · +%d", more) end
  local tip = {
    string.format("NPC-ID: %d", bestId),
    "Zone: " .. (zone or "nicht belegt (Ort unbekannt)"),
  }
  if status then tip[#tip + 1] = "Status: " .. status end
  if more > 0 then tip[#tip + 1] = string.format("+%d weitere IDs in den Quelldaten", more) end
  local fac = ns.NpcAccess and ns:NpcAccess(bestId)
  if fac and fac ~= "U" and ns.FactionLabel then
    tip[#tip + 1] = "Fraktion: " .. ns:FactionLabel(fac)
  end
  return { text = text, tipLines = tip, sourceId = bestId, subKind = "recipe" }
end

--- Compact recipe-scroll / trainer / vendor sources for a profession spell.
function ns:GetRecipeAcquisitionView(spellId, opts)
  opts = opts or {}
  spellId = tonumber(spellId)
  local lines = {}
  local out = { lines = lines, hasSources = false }
  if not spellId then return out end

  local d = ns.RecipeSourceDetails and ns.RecipeSourceDetails.bySpell and ns.RecipeSourceDetails.bySpell[spellId]
  if not d then
    -- Fallback: plain GetRecipeSourceLines texts (already human-readable)
    local plain = self.GetRecipeSourceLines and self:GetRecipeSourceLines(spellId)
    if plain and #plain > 0 then
      out.hasSources = true
      for i = 1, #plain do
        addLine(lines, plain[i], "recipe", { "Rezeptfundort", "SpellID " .. spellId })
      end
    else
      addLine(lines, "Rezeptfundort unbekannt", "empty", { "Keine RecipeSourceDetails für Spell " .. spellId })
    end
    return out
  end

  local function pushNpc(kind, ids, total, status, prefer)
    local row = recipeNpcCompact(kind, ids, total, status, prefer)
    if row then
      out.hasSources = true
      addLine(lines, row.text, row.subKind, row.tipLines, { sourceId = row.sourceId })
    end
  end

  local vanilla = d.b and "Vanilla unbestätigt" or nil
  pushNpc("Händler", d.v, d.vn, "Forever-geprüft")
  if not d.v and (d.x == 1 or d.x == 4) then
    addLine(lines, "Hinweis · Nicht in Forever (Tradebook)", "recipe", { "Tradebook-Prüfung" })
    out.hasSources = true
  end
  pushNpc("Lehrer", d.ts, d.tsn, "Forever gesichtet")
  if d.a == 1 then
    addLine(lines, "Lehrer · Mit Beruf erlernt", "recipe", { "Kein separater Rezeptgegenstand nötig" })
    out.hasSources = true
  end
  pushNpc("Drop", d.fd, d.fdn, "Forever-geprüft")
  if d.fq and d.fq[1] then
    local q = d.fq[1]
    local qn = ns.RecipeSourceNpcs and ns.RecipeSourceNpcs.quests and ns.RecipeSourceNpcs.quests[q]
    local label = qn and (qn .. " (#" .. q .. ")") or ("#" .. q)
    addLine(lines, "Quest · " .. label, "recipe", { "Forever-geprüft", "Quest-ID " .. q })
    out.hasSources = true
  end
  if d.dr then
    local status = (d.drc and #d.drc > 0) and "bestätigt" or "1 Quelle"
    pushNpc("Drop", d.dr, #d.dr, status, d.drc)
  end
  if d.w then
    addLine(
      lines,
      string.format("Weltdrop · Gegner Stufe %d–%d", d.w[1], d.w[2]),
      "recipe",
      { "Kein einzelner NPC belegt" }
    )
    out.hasSources = true
  end
  pushNpc("Händler", d.u, d.un, "1 Quelle, unbestätigt")
  if not d.ts then
    if d.t then
      pushNpc("Lehrer", d.t, d.tn, vanilla)
    elseif d.tr == 1 then
      addLine(lines, "Lehrer · Forever-Prüfung", "recipe", { "Kein NPC-ID-Satz" })
      out.hasSources = true
    elseif d.tr == 2 then
      addLine(lines, "Lehrer · unbestätigt", "recipe", { "Vanilla/Tradebook" })
      out.hasSources = true
    end
  end
  if not d.dr then pushNpc("Drop", d.d, d.dn, vanilla) end
  if d.q and d.q[1] then
    local q = d.q[1]
    local qn = ns.RecipeSourceNpcs and ns.RecipeSourceNpcs.quests and ns.RecipeSourceNpcs.quests[q]
    local label = qn and (qn .. " (#" .. q .. ")") or ("#" .. q)
    addLine(lines, "Quest · " .. label .. (vanilla and (" · " .. vanilla) or ""), "recipe", { "Quest-ID " .. q })
    out.hasSources = true
  end
  if d.c and d.c[1] then
    addLine(lines, "Behälter · Gegenstand #" .. d.c[1], "recipe", { "Container-Item" })
    out.hasSources = true
  end

  if #lines == 0 then
    addLine(lines, "Rezeptfundort unbekannt", "empty", { "SpellID " .. spellId })
  end
  return out
end
