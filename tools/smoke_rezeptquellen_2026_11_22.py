"""Offline smoke for the concrete recipe Fundort (Services/RecipeSource_Details.lua).

Reuses the WoW mocks + TOC loader of tools/smoke_nav3_repair_2026_11_22.lua (up to the
`loadErrors=` line) and appends Fundort checks. Not loaded by the addon.
Usage: py tools/smoke_rezeptquellen_2026_11_22.py [addon_root] [lupa_dir]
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
_G.C_Map = { GetMapInfo = function(id) return { name = "Zonenname" .. string.rep("x", 7) } end }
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
local prev = upv(ns.GetRecipeSourceLines, "_prev")
check(type(prev) == "function", "previous bridge captured")
check(ns.RecipeSourceDetails and ns.RecipeSourceDetails.count and ns.RecipeSourceDetails.count > 0, "details loaded")
check(ns.RecipeSourceNpcs and ns.RecipeSourceNpcs.byId, "npc names loaded")

local spells, seen = {}, {}
for _, e in ipairs(ns:GetCategoryEntries("crafting")) do
  for _, r in ipairs(ns:CollectEntryItems(e, nil)) do
    if r.spellId and not seen[r.spellId] then seen[r.spellId] = true spells[#spells + 1] = r.spellId end
  end
end
table.sort(spells)
log("uniqueCraftSpells=" .. #spells)

local cats, oldN, newN, lost, generic, named, maxLen, over = {}, 0, 0, 0, 0, 0, 0, 0
local vendorRows, vendorFirst, pctNew, zoned = 0, 0, 0, 0
local samples = {}
local P = ns.ProfessionRecipeSources and ns.ProfessionRecipeSources.bySpell or {}
for _, sid in ipairs(spells) do
  local okOld, old = pcall(prev, ns, sid)
  if not okOld then old = nil end
  if old == "" then old = nil end
  local ok, txt = pcall(ns.GetRecipeFundortText, ns, sid)
  check(ok, "GetRecipeFundortText raised for " .. sid .. ": " .. tostring(txt))
  if not ok then txt = nil end
  if txt == "" then txt = nil end
  if old then oldN = oldN + 1 end
  if txt then newN = newN + 1 end
  if old and not txt then lost = lost + 1 log("LOST " .. sid .. " old=" .. old) end
  if txt then
    local c = txt:match("^([^:%(]+)[:%(]") or txt
    c = c:gsub("%s+$", "")
    if #c > 24 then c = "(sonstiges/loot)" end
    cats[c] = (cats[c] or 0) + 1
    if P[sid] and txt == P[sid].text then
      generic = generic + 1
      if generic <= 40 then log("GENERIC " .. sid .. " " .. txt .. " details=" .. tostring(ns.RecipeSourceDetails.bySpell[sid] ~= nil)) end
    end
    if txt:find(", ") and txt:find("%(#") then zoned = zoned + 1 end
    if txt:find("%(#%d+") then named = named + 1 end
    if #txt > maxLen then maxLen = #txt end
    if #txt > 100 then over = over + 1 end
    if txt:find("%%") and not (old and old:find("%%")) then pctNew = pctNew + 1 log("PCTNEW " .. sid .. " " .. txt) end
  end
  local d = ns.RecipeSourceDetails.bySpell[sid]
  if d and d.v then
    vendorRows = vendorRows + 1
    if txt and txt:find("^Händler: ") and txt:find("Forever%-geprüft") then vendorFirst = vendorFirst + 1 end
  end
  if txt and #samples < 400 then samples[#samples + 1] = sid .. " | " .. txt end
end
check(lost == 0, "no Fundort lost vs previous bridge")
check(pctNew == 0, "no new percent values introduced")
check(vendorFirst == vendorRows, "Forever vendor first for all v rows (" .. vendorFirst .. "/" .. vendorRows .. ")")
log(string.format("fundortOld=%d fundortNew=%d genericLabelsLeft=%d withNpcId=%d withZone=%d maxLen=%d over100=%d", oldN, newN, generic, named, zoned, maxLen, over))
local keys = {}
for k in pairs(cats) do keys[#keys + 1] = k end
table.sort(keys, function(a, b) return cats[a] > cats[b] end)
for _, k in ipairs(keys) do log("cat " .. k .. "=" .. cats[k]) end
for i = 1, #samples, 25 do log("SAMPLE " .. samples[i]) end
log("checks=" .. checks .. " fails=" .. fails)
return table.concat(out, "\n")
'''

harness = prefix + checks
L = lupa_mod.LuaRuntime(unpack_returned_tuples=True)
fn = L.execute("return function(src, root, files) local f = assert(loadstring(src, '@smoke_rq')) return f(root, files) end")
print(fn(harness, str(root).replace("\\", "/"), L.table_from(files)))
