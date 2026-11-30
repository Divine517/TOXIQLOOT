"""Offline smoke for the faction view (Services/Faction.lua + Data/FactionTags_v1.lua + Data/NpcFaction_v1.lua).

Reuses the WoW mocks + TOC loader of tools/smoke_nav3_repair_2026_11_22.lua (up to the
`loadErrors=` line), mocks UnitFactionGroup at runtime and appends faction checks. Not loaded by the addon.
Usage: py tools/smoke_fraktionen_2026_11_22.py [addon_root] [lupa_dir]
"""
import pathlib
import sys

root = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else pathlib.Path(__file__).resolve().parents[1])
if len(sys.argv) > 2:
    sys.path.insert(0, sys.argv[2])
import lupa.lua51 as lupa_mod  # noqa: E402

files = []
for line in (root / "TOXIQLOOT.toc").read_text(encoding="utf-8").splitlines():
    s = line.strip()
    if s and not s.startswith("#"):
        files.append(s.replace("\\", "/"))

base = (pathlib.Path(__file__).resolve().parent / "smoke_nav3_repair_2026_11_22.lua").read_text(encoding="utf-8")
cut = base.index('log("loadErrors=" .. loadErr)')
prefix = base[:cut] + 'log("loadErrors=" .. loadErr)\n'

checks = r'''
rawset(_G, "C_Map", { GetMapInfo = function(id) return { name = "Zone" .. id } end })
local fails, checks = 0, 0
local function check(cond, msg) checks = checks + 1 if not cond then fails = fails + 1 log("FAIL " .. msg) end end
local function upv(fn, name)
  local i = 1
  while true do
    local n, v = debug.getupvalue(fn, i)
    if not n then return nil end
    if n == name then return v end
    i = i + 1
  end
end
local PLAYER = nil
rawset(_G, "UnitFactionGroup", function(unit) if PLAYER == "ERR" then error("boom") end return PLAYER end)
local function view(v, player) ns.db.factionView = v PLAYER = player end

check(loadErr == 0, "toc loads")
check(ns.FactionTags and (ns.FactionTags.count or 0) > 0, "FactionTags loaded")
check(ns.NpcFaction and (ns.NpcFaction.count or 0) > 0, "NpcFaction loaded")
local nItems, nA, nH = 0, 0, 0
for _, t in pairs(ns.FactionTags.byItem) do nItems = nItems + 1 if t == "A" then nA = nA + 1 else nH = nH + 1 end end
local nG = 0 for _ in pairs(ns.FactionTags.byEntryGroup) do nG = nG + 1 end
local npcC = { A = 0, H = 0, B = 0 }
for _, t in pairs(ns.NpcFaction.byNpc) do npcC[t] = (npcC[t] or 0) + 1 end
log(string.format("COVER itemTags=%d (A=%d H=%d) groupTags=%d npc A=%d H=%d B=%d", nItems, nA, nH, nG, npcC.A, npcC.H, npcC.B))

-- resolution / persistence
check(ns.db.factionView == "auto", "default factionView auto (got " .. tostring(ns.db.factionView) .. ")")
view("auto", nil) check(ns:GetResolvedFaction() == "both", "auto without API -> both")
view("auto", "Alliance") check(ns:GetResolvedFaction() == "Alliance", "auto Alliance")
view("auto", "Horde") check(ns:GetResolvedFaction() == "Horde", "auto Horde (runtime, twink switch)")
view("auto", "ERR") check(ns:GetResolvedFaction() == "both", "auto pcall error -> both")
view("auto", "Neutral") check(ns:GetResolvedFaction() == "both", "auto Neutral -> both")
view("bogus", "Horde") check(ns:GetFactionView() == "auto" and ns:GetResolvedFaction() == "Horde", "invalid view -> auto")
view("auto", nil)
local seq = {}
for i = 1, 4 do seq[#seq + 1] = ns:CycleFactionView() end
check(table.concat(seq, ",") == "Alliance,Horde,both,auto", "cycle order " .. table.concat(seq, ","))
ns.db.filters = ns:SanitizeFilters(ns.db.filters)
check(ns.db.filters.faction == nil and ns.db.factionView == "auto", "factionView not in filters")

local function rowsFor(entryId, groupId)
  local e = ns:GetEntry(entryId)
  local out, set = ns:FilterRows(ns:CollectEntryItems(e, groupId), ns.db.filters), {}
  for _, r in ipairs(out) do if r.itemId then set[r.itemId] = true end end
  return out, set
end
local function groupSet(entryId)
  local s, n = {}, 0
  for _, g in ipairs(ns:GetEntryGroups(ns:GetEntry(entryId))) do s[g.id] = g n = n + 1 end
  return s, n
end

-- PvP Stormpike vs Frostwolf (AtlasLoot AV)
for _, v in ipairs({ "Alliance", "Horde", "both" }) do
  view(v, nil)
  local rows, s = rowsFor("AlteracValley")
  log(string.format("PVP AV view=%s rows=%d 19030(Stormpike Charger)=%s 19029(Frostwolf Horn)=%s 19032(Stormpike Tabard)=%s 19031(Frostwolf Tabard)=%s 19312(shared)=%s",
    v, #rows, tostring(s[19030]), tostring(s[19029]), tostring(s[19032]), tostring(s[19031]), tostring(s[19312])))
  check(s[19312], v .. ": shared AV item always visible")
  if v == "Alliance" then check(s[19030] and not s[19029] and s[19032] and not s[19031], "Alliance AV split") end
  if v == "Horde" then check(s[19029] and not s[19030] and s[19031] and not s[19032], "Horde AV split") end
  if v == "both" then check(s[19029] and s[19030], "both AV all") end
end
view("Alliance", nil)
local _, sA = rowsFor("Weapons")
view("Horde", nil)
local _, sH = rowsFor("Weapons")
check(sA[18827] and not sH[18827] and sH[18828] and not sA[18828], "PvP weapons GM handaxe vs HW cleaver")

-- unknown (untagged) items never hidden: every untagged item in pvp/collections/factions visible in A and H
local hiddenUnknown = 0
for _, cat in ipairs({ "pvp", "collections", "factions" }) do
  for _, e in ipairs(ns:GetCategoryEntries(cat)) do
    for _, v in ipairs({ "Alliance", "Horde" }) do
      view(v, nil)
      local _, s = rowsFor(e.id)
      for _, r in ipairs(ns:CollectEntryItems(e, nil)) do
        if r.itemId and not ns:ItemFactionTag(r.itemId) and not ns:GroupFactionTag(e.id, r.groupId) and not s[r.itemId] then
          hiddenUnknown = hiddenUnknown + 1
        end
      end
    end
  end
end
check(hiddenUnknown == 0, "no untagged item hidden (" .. hiddenUnknown .. ")")

-- Wintersaber (Allianz)
view("Horde", nil)
local _, wn = groupSet("WintersaberTrainers")
local wr = rowsFor("WintersaberTrainers")
view("Alliance", nil)
local _, wnA = groupSet("WintersaberTrainers")
local wrA, wsA = rowsFor("WintersaberTrainers")
log(string.format("WINTERSABER Horde groups=%d rows=%d | Alliance groups=%d rows=%d has13086=%s", wn, #wr, wnA, #wrA, tostring(wsA[13086])))
check(wn == 0 and #wr == 0 and wnA == 1 and wsA[13086], "Wintersaber Alliance only")

-- Alcaz / Krol'Dok groups
local function neutralGroupCount(entryId)
  local n = 0
  for _, g in ipairs(ns:GetEntry(entryId).groups or {}) do if not ns:GroupFactionTag(entryId, g.id) then n = n + 1 end end
  return n
end
for _, eid in ipairs({ "TheAlcazPrison", "TheKrolDokStronghold" }) do
  for _, v in ipairs({ "Alliance", "Horde", "both" }) do
    view(v, nil)
    local gs, gn = groupSet(eid)
    local names = {}
    for id in pairs(gs) do if ns:GroupFactionTag(eid, id) then names[#names + 1] = id end end
    table.sort(names)
    local rows, s = rowsFor(eid)
    log(string.format("GROUPS %s view=%s groups=%d factionGroups=[%s] rows=%d", eid, v, gn, table.concat(names, ","), #rows))
    for id in pairs(gs) do
      local t = ns:GroupFactionTag(eid, id)
      if v == "Alliance" then check(t ~= "H", eid .. " Alliance hides horde group " .. id) end
      if v == "Horde" then check(t ~= "A", eid .. " Horde hides alliance group " .. id) end
    end
    if v == "both" then check(gn == #ns:GetEntry(eid).groups, eid .. " both keeps all groups") end
    check(gn >= neutralGroupCount(eid), eid .. " " .. v .. " neutral boss groups kept")
    if eid == "TheAlcazPrison" then
      if v == "Alliance" then check(s[279825] and s[279826] and not s[279448], "Alcaz Alliance: Wet Work items, no Bandanas") end
      if v == "Horde" then check(not s[279825] and s[279826] and s[279448], "Alcaz Horde: shared Wet Work item stays, alliance-only gone") end
    end
  end
end

-- boss loot / raids / crafting unchanged across views
local function totals(cat)
  local n = 0
  for _, e in ipairs(ns:GetCategoryEntries(cat)) do
    if e.id ~= "TheAlcazPrison" and e.id ~= "TheKrolDokStronghold" then n = n + #rowsFor(e.id) end
  end
  return n
end
for _, cat in ipairs({ "dungeons", "raids", "crafting", "world" }) do
  view("both", nil) local b = totals(cat)
  view("Alliance", nil) local a = totals(cat)
  view("Horde", nil) local h = totals(cat)
  log(string.format("UNCHANGED %s both=%d A=%d H=%d", cat, b, a, h))
  check(b == a and b == h, cat .. ": no rows hidden by faction")
end
for _, cat in ipairs({ "pvp", "collections", "factions" }) do
  local t = {}
  for _, v in ipairs({ "both", "Alliance", "Horde" }) do
    view(v, nil)
    local n = 0
    for _, e in ipairs(ns:GetCategoryEntries(cat)) do n = n + #rowsFor(e.id) end
    t[#t + 1] = v .. "=" .. n
  end
  log("SCOPED " .. cat .. " " .. table.concat(t, " "))
end

-- NPC access
check(ns:NpcAccess(340) == "A", "NPC 340 Kendor Kabonka (Stormwind) A")
check(ns:NpcAccess(3007) == "H", "NPC 3007 Una (Thunder Bluff) H")
check(ns:NpcAccess(2836) == "B", "NPC 2836 Brikk Keencraft B")
check(ns:NpcAccess(3) == "U", "NPC 3 Flesh Eater unknown")
check(ns:NpcAccess(999999) == "U", "unknown npc U")
for _, id in ipairs({ 340, 3007, 2836, 3 }) do
  local r = ns.RecipeSourceNpcs.byId[id]
  log(string.format("NPC %d %s m=%s access=%s", id, r and r.n or "?", tostring(r and r.m), ns:NpcAccess(id)))
end

-- recipes: never hidden, NPC pick follows view, faction label only when tagged
local spells, seenS = {}, {}
for _, e in ipairs(ns:GetCategoryEntries("crafting")) do
  for _, r in ipairs(ns:CollectEntryItems(e, nil)) do
    if r.spellId and not seenS[r.spellId] then seenS[r.spellId] = true spells[#spells + 1] = r.spellId end
  end
end
table.sort(spells)
local D = ns.RecipeSourceDetails.bySpell
local texts = {}
local badLabel, neutralWord, lost, maxLen = 0, 0, 0, 0
local labelled = {}
for _, v in ipairs({ "both", "Alliance", "Horde" }) do
  view(v, nil)
  texts[v] = {}
  for _, sid in ipairs(spells) do
    local lines = ns:GetRecipeSourceLines(sid)
    texts[v][sid] = ns:GetRecipeFundortText(sid)
    local ft = texts[v][sid]
    if ft and (ft:find(" · Allianz") or ft:find(" · Horde") or ft:find(" · beide Fraktionen")) then labelled[v] = (labelled[v] or 0) + 1 end
    if texts[v][sid] and #texts[v][sid] > maxLen then maxLen = #texts[v][sid] end
    for _, l in ipairs(lines) do
      if l:lower():find("neutral") then neutralWord = neutralWord + 1 end
      local id = tonumber(l:match("%(#(%d+)"))
      local a = id and ns:NpcAccess(id)
      if l:find(" · Allianz") and a ~= "A" then badLabel = badLabel + 1 log("BADLABEL " .. sid .. " " .. l) end
      if l:find(" · Horde") and a ~= "H" then badLabel = badLabel + 1 log("BADLABEL " .. sid .. " " .. l) end
    end
  end
end
for _, sid in ipairs(spells) do
  if texts.both[sid] and (not texts.Alliance[sid] or not texts.Horde[sid]) then lost = lost + 1 end
end
check(badLabel == 0, "faction label only with NpcFaction entry")
check(neutralWord == 0, "unknown never sold as neutral")
check(lost == 0, "no recipe Fundort lost by faction view")
log(string.format("RECIPE maxLen=%d fundortWithFactionLabel both=%d A=%d H=%d", maxLen, labelled.both or 0, labelled.Alliance or 0, labelled.Horde or 0))

local function firstId(s) return s and tonumber(s:match("%(#(%d+)")) end
local multi, prefA, prefH, wrongA, wrongH = 0, 0, 0, 0, 0
local samples = 0
for _, sid in ipairs(spells) do
  local d = D[sid]
  if d then
    for _, key in ipairs({ "v", "u", "t" }) do
      local ids = d[key]
      if ids and #ids > 1 then
        local hasA, hasH = false, false
        for _, id in ipairs(ids) do
          local a = ns:NpcAccess(id)
          if a == "A" or a == "B" then hasA = true end
          if a == "H" or a == "B" then hasH = true end
        end
        if hasA and hasH then
          multi = multi + 1
          local kindWord = key == "t" and "Lehrer" or "Händler"
          local function lineOf(v)
            view(v, nil)
            for _, l in ipairs(ns:GetRecipeSourceLines(sid)) do if l:find("^" .. kindWord) then return l end end
          end
          local la, lh, lb = lineOf("Alliance"), lineOf("Horde"), lineOf("both")
          local ia, ih = firstId(la), firstId(lh)
          local aa, ah = ia and ns:NpcAccess(ia), ih and ns:NpcAccess(ih)
          if aa == "A" or aa == "B" then prefA = prefA + 1 else wrongA = wrongA + 1 end
          if ah == "H" or ah == "B" then prefH = prefH + 1 else wrongH = wrongH + 1 end
          if samples < 4 then
            samples = samples + 1
            log("MULTI " .. sid .. " " .. ns:ProfessionSpellName(sid) .. " [" .. key .. "]")
            log("  both:     " .. tostring(lb))
            log("  Alliance: " .. tostring(la))
            log("  Horde:    " .. tostring(lh))
          end
          break
        end
      end
    end
  end
end
log(string.format("MULTISRC recipes=%d allianceFirst=%d hordeFirst=%d", multi, prefA, prefH))
check(multi > 0 and wrongA == 0 and wrongH == 0, "matching NPC first for multi-faction sources")

-- single-source Horde vendor in Alliance view stays visible, labelled Horde
local singleH
for _, sid in ipairs(spells) do
  local d = D[sid]
  if d and d.v and #d.v == 1 and ns:NpcAccess(d.v[1]) == "H" then singleH = sid break end
end
if singleH then
  view("Alliance", nil)
  local t = ns:GetRecipeFundortText(singleH)
  log("SINGLE_HORDE_VENDOR " .. singleH .. " Alliance view: " .. tostring(t))
  check(t and t:find("Horde"), "only Horde vendor still shown + labelled in Alliance view")
end
local unknownV
for _, sid in ipairs(spells) do
  local d = D[sid]
  if d and d.v and #d.v == 1 and ns:NpcAccess(d.v[1]) == "U" then unknownV = sid break end
end
if unknownV then
  view("Alliance", nil)
  local t = ns:GetRecipeFundortText(unknownV)
  log("UNKNOWN_VENDOR " .. unknownV .. " Alliance view: " .. tostring(t))
  check(t and not t:find("Allianz") and not t:find("Horde"), "unknown vendor unlabelled")
end

-- UI: toggle button, refresh, mid tree, marker
local UI = ns.UI
view("auto", "Alliance")
local okT = pcall(function() UI:Toggle() end)
check(okT, "UI toggle")
local state = upv(UI.SelectEntry, "state")
local fb = UI.frame and UI.frame.factionBtn
check(fb ~= nil, "faction button exists")
check(fb and fb.text._text == "Auto · A", "button label auto+A (" .. tostring(fb and fb.text._text) .. ")")
local okP = pcall(function()
  UI:SelectCategory("pvp")
  UI:SelectEntry("AlteracValley")
  UI:SelectGroup(nil)
end)
check(okP, "select AV")
local function stateHas(id) for _, r in ipairs(state.rows) do if r.itemId == id then return true end end return false end
check(stateHas(19030) and not stateHas(19029), "UI Alliance AV rows")
local labels = {}
for i = 1, 4 do
  local ok, e = pcall(fb._scripts.OnClick, fb, "LeftButton")
  check(ok, "faction click " .. i .. " " .. tostring(e))
  labels[#labels + 1] = fb.text._text .. "(" .. ns:GetResolvedFaction() .. ":" .. #state.rows .. ")"
  if ns:GetFactionView() == "Horde" then check(stateHas(19029) and not stateHas(19030), "UI Horde AV after click") end
  if ns:GetFactionView() == "both" then check(stateHas(19029) and stateHas(19030), "UI both AV after click") end
end
log("TOGGLE " .. table.concat(labels, " -> "))
view("both", nil) UI:SelectEntry("PvPMounts") UI:SelectGroup(nil)
local itemRows = upv(upv(UI.PaintItems, "paintItemsCore"), "itemRows")
local mk = 0
for _, row in ipairs(itemRows or {}) do
  if row._shown and row.itemId and ns:ItemFactionTag(row.itemId) then
    if row.src._text and row.src._text:find("%[[AH]%]") then mk = mk + 1 end
  end
end
check(mk > 0, "both view marks [A]/[H] in src")
view("Alliance", nil) UI:ApplyFactionView()
local mkA = 0
for _, row in ipairs(itemRows or {}) do
  if row._shown and row.src._text and row.src._text:find("%[[AH]%]") then mkA = mkA + 1 end
end
check(mkA == 0, "Alliance view: own items unmarked")

local okD = pcall(function()
  UI:SelectCategory("dungeons")
  state.expandedEntryId = "TheAlcazPrison"
  UI:SelectEntry("TheAlcazPrison")
end)
check(okD, "select Alcaz")
local midHorde, midAll = 0, 0
for _, r in ipairs(state.mid) do
  if r.kind == "group" and r.entryId == "TheAlcazPrison" then
    midAll = midAll + 1
    if ns:GroupFactionTag(r.entryId, r.groupId) == "H" then midHorde = midHorde + 1 end
  end
end
log(string.format("UI Alcaz mid groups (Alliance)=%d hordeGroups=%d rows=%d", midAll, midHorde, #state.rows))
check(midAll > 0 and midHorde == 0, "mid tree hides horde Alcaz groups")
UI:SelectGroup("a_bit_of_wet_work_alliance_quest")
view("Horde", nil) UI:ApplyFactionView()
check(state.groupId == nil and #state.rows > 0, "hidden selected group falls back to all groups")
view("auto", nil)
check(pcall(function() UI:ApplyFactionView() UI:RelayoutLists() end), "relayout after faction")

log("checks=" .. checks .. " fails=" .. fails)
return table.concat(out, "\n")
'''

harness = prefix + checks
L = lupa_mod.LuaRuntime(unpack_returned_tuples=True)
fn = L.execute("return function(src, root, files) local f = assert(loadstring(src, '@smoke_fr')) return f(root, files) end")
print(fn(harness, str(root).replace("\\", "/"), L.table_from(files)))

# Nav3 navigation smoke again with an active faction view (Auto resolving to Alliance / Horde).
for player in ("Alliance", "Horde"):
    inject = 'rawset(_G, "UnitFactionGroup", function() return "%s" end)\n' % player
    nav = base[:cut] + inject + base[cut:]
    L2 = lupa_mod.LuaRuntime(unpack_returned_tuples=True)
    fn2 = L2.execute("return function(src, root, files) local f = assert(loadstring(src, '@smoke_nav3_fr')) return f(root, files) end")
    res = fn2(nav, str(root).replace("\\", "/"), L2.table_from(files))
    keep = [l for l in str(res).splitlines() if l.startswith(("FAIL", "loadErrors", "checks=", "LOADERR", "RUNERR", "EVTERR"))]
    print(f"NAV3[{player}] " + " | ".join(keep))
