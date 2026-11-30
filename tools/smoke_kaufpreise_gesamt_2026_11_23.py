"""Offline smoke: complete vendor costs (Data/VendorBuyPrices_v2.lua + Services/BuyPrice_Costs.lua).

Loads the TOC twice with the WoW mocks of tools/smoke_nav3_repair_2026_11_22.lua:
  before = TOC with Data/VendorBuyPrices_v1.lua and without Services/BuyPrice_Costs.lua
  after  = current TOC
Writes docs/_kaufpreise_coverage_2026-11-23.json (category table) and checks samples, faction pick,
trade label, compact length, recipe path and that no client sell price is ever used.
Usage: py tools/smoke_kaufpreise_gesamt_2026_11_23.py [addon_root] [lupa_dir]
"""
import csv
import json
import os
import pathlib
import re
import sys

root = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else pathlib.Path(__file__).resolve().parents[1])
sys.path.insert(0, sys.argv[2] if len(sys.argv) > 2 else os.path.join(os.environ.get("TEMP", ""), "tlq_lupa"))
import lupa.lua51 as lupa_mod  # noqa: E402

tools = pathlib.Path(__file__).resolve().parent
dev = tools.parent
fails = 0
checks = 0


def check(cond, msg):
    global fails, checks
    checks += 1
    if not cond:
        fails += 1
        print("FAIL " + msg)


files_after = []
for line in (root / "TOXIQLOOT.toc").read_text(encoding="utf-8").splitlines():
    s = line.strip()
    if s and not s.startswith("#"):
        files_after.append(s.replace("\\", "/"))
check("Data/VendorBuyPrices_v2.lua" in files_after and "Data/VendorBuyPrices_v1.lua" not in files_after, "toc loads v2 only")
check("Services/BuyPrice_Costs.lua" in files_after, "toc loads BuyPrice_Costs")
files_before = [("Data/VendorBuyPrices_v1.lua" if f == "Data/VendorBuyPrices_v2.lua" else f)
                for f in files_after if f != "Services/BuyPrice_Costs.lua"]

src_json = json.loads((dev / "docs/_kaufpreise_sources_2026-11-23.json").read_text(encoding="utf-8"))
vendor_nocost = src_json.get("att_vendor_listed_without_cost", [])

base = (tools / "smoke_nav3_repair_2026_11_22.lua").read_text(encoding="utf-8")
cut = base.index('log("loadErrors=" .. loadErr)')
prefix = base[:cut] + 'log("loadErrors=" .. loadErr)\n'

coverage_lua = r'''
local VNC = {}
for _, id in ipairs(VENDOR_NOCOST or {}) do VNC[id] = true end
local function kinds(r)
  local k = {}
  local function scan(c)
    if c.copper or c.copperMin then k.copper = true end
    if c.favor or c.favorMin then k.favor = true end
    if c.honor then k.honor = true end
    if c.items then k.items = true end
    if c.cur then k.cur = true end
    if c.trade then k.trade = true end
  end
  scan(r)
  for _, tag in ipairs({ "A", "H", "X" }) do
    local v = r[tag]
    if v then
      if r[tag .. "multi"] then for _, x in ipairs(v) do scan(x) end else scan(v) end
    end
  end
  return k
end
local cov = {}
local seenAllI, seenAllS = {}, {}
for _, cat in ipairs(ns.CATEGORY_ORDER) do
  if cat ~= "favourites" and cat ~= "search" then
    local c = { items = 0, itemsPriced = 0, recipes = 0, recipesPriced = 0, vendorListedNoPrice = 0,
                copper = 0, favor = 0, honor = 0, items_cost = 0, cur = 0, trade = 0, noPriceSample = {} }
    local seenI, seenS = {}, {}
    for _, e in ipairs(ns:GetCategoryEntries(cat) or {}) do
      for _, r in ipairs(ns:CollectEntryItems(e, nil) or {}) do
        if r.spellId and not seenS[r.spellId] then
          seenS[r.spellId] = true c.recipes = c.recipes + 1
          if ns:GetRecipeBuyPriceText(r.spellId) then c.recipesPriced = c.recipesPriced + 1 end
          seenAllS[r.spellId] = true
        elseif r.itemId and not r.spellId and not seenI[r.itemId] then
          seenI[r.itemId] = true c.items = c.items + 1
          seenAllI[r.itemId] = true
          if ns:GetItemBuyPriceText(r.itemId) then
            c.itemsPriced = c.itemsPriced + 1
            local row = ns.VendorBuyPrices.byItem[r.itemId]
            if row and row.src then
              local k = kinds(row)
              if k.copper then c.copper = c.copper + 1 end
              if k.favor then c.favor = c.favor + 1 end
              if k.honor then c.honor = c.honor + 1 end
              if k.items then c.items_cost = c.items_cost + 1 end
              if k.cur then c.cur = c.cur + 1 end
              if k.trade then c.trade = c.trade + 1 end
            end
          elseif VNC[r.itemId] then
            c.vendorListedNoPrice = c.vendorListedNoPrice + 1
            if #c.noPriceSample < 8 then c.noPriceSample[#c.noPriceSample + 1] = r.itemId end
          end
        end
      end
    end
    cov[cat] = c
  end
end
local nI, nS = 0, 0
for _ in pairs(seenAllI) do nI = nI + 1 end
for _ in pairs(seenAllS) do nS = nS + 1 end
local tI, tS = 0, 0
for id in pairs(seenAllI) do if ns:GetItemBuyPriceText(id) then tI = tI + 1 end end
for id in pairs(seenAllS) do if ns:GetRecipeBuyPriceText(id) then tS = tS + 1 end end
cov._total = { items = nI, itemsPriced = tI, recipes = nS, recipesPriced = tS }
COVERAGE = cov
'''

samples_lua = r'''
local fails, checks = 0, 0
local function check(cond, msg) checks = checks + 1 if not cond then fails = fails + 1 log("FAIL " .. msg) end end
check(loadErr == 0, "toc loads")
local sellCalls = 0
_G.GetSellPrice = function() sellCalls = sellCalls + 1 return 1 end
local function plain(t)
  if not t then return nil end
  t = t:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|T[^|]*|t", "<ic>")
  return t
end
local function S(id) return plain(ns:GetItemBuyPriceText(id)) end
local function T(id) return plain(ns:GetItemBuyPriceTooltip(id)) end
local function sample(tag, id) log("SAMPLE " .. tag .. " " .. id .. " = " .. tostring(S(id)) .. " || " .. tostring((T(id) or ""):gsub("\n", " | "))) end

ns:SetFactionView("Alliance")
sample("pvp honor+mark", 272693)
check(S(272693) == "10×Darkspear + 12000 Ehre", "272693 compact")
check(T(272693):find("10× <ic> Darkspear-Abzeichen", 1, true) and T(272693):find("Rang 14", 1, true), "272693 tooltip")
sample("pvp AV+honor", 272840)
check(S(272840) == "20×AV + 22500 Ehre", "272840 compact")
sample("pvp mount gold", 18241)
check(S(18241) == "100g", "18241 = 100g")
sample("pvp copper", 15198)
check(S(15198) == "3g 60s", "15198 = 3g 60s")
sample("pvp unconfirmed", 274445)
check(S(274445) and S(274445):find("?", 1, true) and T(274445):find("unbestätigt", 1, true), "274445 conflict flagged")
sample("tradebook single", 85)
check(S(85) == "62k", "85 = 62k")
check(S(159) == "ab 23k" and T(159):find("23k – 25k", 1, true), "159 range kept")
sample("trade deck", 19228)
check(S(19228) and S(19228):find("^Tausch:") and T(19228):find("^Tausch:"), "19228 trade label")
sample("collections real", 272437)
check(S(272437) == "125×Real", "272437 = 125 Real")
sample("vendor variants", 249486)
check(S(249486) and S(249486):find("…", 1, true) and T(249486):find("je nach Händler", 1, true), "249486 variants")
sample("atlasloot DM", 18487)
check(S(18487) == "4g", "18487 = 4g (AtlasLoot)")
sample("att copper", 22014)
check(S(22014) == "150g", "22014 = 150g")
check(ns:GetItemBuyPriceText(18832) == nil, "MC drop 18832 no price")
check(ns:GetItemBuyPriceText(16800) == nil, "raid drop 16800 no price")
local fv = plain(ns:GetRecipeBuyPriceText(1213622))
log("SAMPLE recipe favor 1213622 = " .. tostring(fv))
check(fv == "240 Gunst", "recipe 1213622 240 Gunst")
check(plain(ns:GetRecipeBuyPriceText(2542)) == "4s", "recipe 2542 4s")
local bark = plain(ns:GetItemBuyPriceText(13517))
log("SAMPLE barkskin recipe item 13517 = " .. tostring(bark))
check(bark and bark:find("^10×"), "13517 Deadwood beads cost")

-- faction pick on a row with A and H variants (if any)
local both
for id, r in pairs(ns.VendorBuyPrices.byItem) do if r.A and r.H then both = id break end end
log("SAMPLE A/H row = " .. tostring(both))
if both then
  ns:SetFactionView("Alliance") local a = S(both)
  ns:SetFactionView("Horde") local h = S(both)
  ns:SetFactionView("both") local b = S(both)
  log("SAMPLE A/H " .. both .. " A=" .. tostring(a) .. " H=" .. tostring(h) .. " both=" .. tostring(b))
  check(b and b:find("…", 1, true), "both view marks more")
end
local P = ns.VendorBuyPrices.byItem
P[999999001] = { A = { honor = 100 }, H = { honor = 200 }, src = "spyglass" }
ns:SetFactionView("Alliance") local sa = S(999999001)
ns:SetFactionView("Horde") local sh = S(999999001)
ns:SetFactionView("both") local sb = S(999999001)
local tip = T(999999001)
log("SAMPLE synthetic A/H A=" .. tostring(sa) .. " H=" .. tostring(sh) .. " both=" .. tostring(sb))
check(sa == "100 Ehre" and sh == "200 Ehre" and sb == "100 Ehre …", "faction pick A/H/both")
check(tip:find("Kaufpreis Allianz: 100 Ehre", 1, true) and tip:find("Kaufpreis Horde: 200 Ehre", 1, true), "tooltip both sides")
P[999999001] = nil
ns:SetFactionView("auto")

-- every priced row: compact text short, tooltip present
local long, n, noTip = 0, 0, 0
for id in pairs(ns.VendorBuyPrices.byItem) do
  local s = S(id)
  if s then
    n = n + 1
    local len = #(s:gsub("<ic>", "XX"):gsub("[\128-\191]", ""))
    if len > 34 then long = long + 1 if long <= 3 then log("LONG " .. id .. " " .. s) end end
    if not ns:GetItemBuyPriceTooltip(id) then noTip = noTip + 1 end
  end
end
log("ROWS priced=" .. n .. " longCompact=" .. long .. " noTooltip=" .. noTip)
check(noTip == 0, "every priced row has a tooltip")
check(long == 0, "compact texts <= 34 chars")
check(sellCalls == 0, "GetSellPrice never called")
log("checks=" .. checks .. " fails=" .. fails)
'''

L = None


def run(files, extra):
    rt = lupa_mod.LuaRuntime(unpack_returned_tuples=True)
    rt.globals().VENDOR_NOCOST = rt.table_from(vendor_nocost)
    fn = rt.execute("return function(src, root, files) local f = assert(loadstring(src, '@smoke_kp')) return f(root, files) end")
    res = fn(prefix + extra + "\nreturn table.concat(out, '\\n')", str(root).replace("\\", "/"), rt.table_from(files))
    return rt, str(res)


def lua_to_py(v):
    if lupa_mod.lua_type(v) == "table":
        keys = list(v.keys())
        if keys and all(isinstance(k, int) for k in keys):
            return [lua_to_py(v[k]) for k in sorted(keys)]
        return {str(k): lua_to_py(v[k]) for k in keys}
    return v


rt_b, out_b = run(files_before, coverage_lua)
check("loadErrors=0" in out_b, "before toc loads")
cov_before = lua_to_py(rt_b.globals().COVERAGE)
rt_a, out_a = run(files_after, coverage_lua + samples_lua)
print("\n".join(ln for ln in out_a.splitlines() if not ln.startswith("PRINT")))
m = re.search(r"checks=(\d+) fails=(\d+)", out_a)
check(m and m.group(2) == "0", "lua smoke has no fails")
cov_after = lua_to_py(rt_a.globals().COVERAGE)

labels = {"pvp": "PvP", "dungeons": "Dungeons", "raids": "Raids", "crafting": "Berufe", "factions": "Fraktionen",
          "collections": "Sammlungen", "world": "Welt"}
table = []
print("\nKATEGORIE              items  vorher  nachher | rezepte vorher nachher | vendorOhnePreis | honor items trade cur copper favor")
for cat in ("pvp", "dungeons", "raids", "crafting", "factions", "collections", "world"):
    b, a = cov_before[cat], cov_after[cat]
    table.append({"category": labels[cat], "key": cat, "items": a["items"], "itemsPricedBefore": b["itemsPriced"],
                  "itemsPricedAfter": a["itemsPriced"], "recipes": a["recipes"], "recipesPricedBefore": b["recipesPriced"],
                  "recipesPricedAfter": a["recipesPriced"], "vendorListedNoPriceAfter": a["vendorListedNoPrice"],
                  "noPriceSample": a["noPriceSample"],
                  "kindsAfter": {k: a[k] for k in ("honor", "items_cost", "trade", "cur", "copper", "favor")}})
    print(f"{labels[cat]:<20} {a['items']:>7} {b['itemsPriced']:>7} {a['itemsPriced']:>8} | {a['recipes']:>7} {b['recipesPriced']:>6} "
          f"{a['recipesPriced']:>7} | {a['vendorListedNoPrice']:>15} | {a['honor']:>5} {a['items_cost']:>5} {a['trade']:>5} "
          f"{a['cur']:>3} {a['copper']:>6} {a['favor']:>5}")
tb, ta = cov_before["_total"], cov_after["_total"]
print(f"GESAMT unique items {ta['items']} priced {tb['itemsPriced']} -> {ta['itemsPriced']} | recipes {ta['recipes']} priced "
      f"{tb['recipesPriced']} -> {ta['recipesPriced']}")
check(ta["itemsPriced"] > tb["itemsPriced"], "item coverage increased")
check(cov_after["pvp"]["itemsPriced"] > cov_before["pvp"]["itemsPriced"], "pvp coverage increased")
check(ta["recipesPriced"] >= tb["recipesPriced"], "recipe coverage not lower")
for cat in labels:
    check(cov_after[cat]["itemsPriced"] >= cov_before[cat]["itemsPriced"], cat + " not lower")

# static: no sell price as source
for rel in ("Services/BuyPrice_Costs.lua", "Data/VendorBuyPrices_v2.lua", "Services/BuyPrice.lua"):
    txt = (root / rel).read_text(encoding="utf-8")
    check(not re.search(r"GetSellPrice|sellPrice|SellPrice", txt), rel + " never uses sell price")
for toc in ("TOXIQLOOT.toc", "TOXIQLOOT_Forever.toc"):
    tt = (root / toc).read_text(encoding="utf-8")
    check("Spyglass MIT" in tt and "AllTheThings MIT" in tt and "VendorBuyPrices_v2" in tt, toc + " attribution")
    check(re.search(r"^Data\\VendorBuyPrices_v2\.lua$", tt, re.M) and not re.search(r"^Data\\VendorBuyPrices_v1\.lua$", tt, re.M),
          toc + " v2 active")

# copper vs ItemSparse: never equal to the client sell price only
lua = (root / "Data/VendorBuyPrices_v2.lua").read_text(encoding="utf-8")
coppers = {}
for iid, body in re.findall(r"^P\[(\d+)\]=\{(.*)\}$", lua, re.M):
    for k, v in re.findall(r"\b(copper|copperMin|copperMax)=(\d+)", body):
        coppers.setdefault(int(iid), set()).add(int(v))
sparse = {}
with open(dev / "tools/cache/wago/ItemSparse_1.60.1.70790.csv", encoding="utf-8", newline="") as fh:
    for row in csv.DictReader(fh):
        iid = int(row["ID"])
        if iid in coppers:
            sparse[iid] = (int(row["BuyPrice"] or 0), int(row["SellPrice"] or 0))
eq_sell = [i for i, (b, s) in sparse.items() if any(c == s and c != b for c in coppers[i])]
eq_buy = sum(1 for i, (b, _) in sparse.items() if b in coppers[i])
print(f"BUYCHECK copperRows={len(coppers)} inSparse={len(sparse)} equalsBuyPrice={eq_buy} equalsSellPrice(only)={len(eq_sell)}")
check(not eq_sell, "no copper equals client sell price only")

report = {"generated": "2026-11-23", "categories": table,
          "total": {"before": tb, "after": ta},
          "buycheck": {"copperRows": len(coppers), "inSparse": len(sparse), "equalsBuyPrice": eq_buy,
                       "equalsSellPriceOnly": len(eq_sell)},
          "smoke": {"checks": checks, "fails": fails}}
out = dev / "docs/_kaufpreise_coverage_2026-11-23.json"
if root.resolve() == dev.resolve():
    out.write_text(json.dumps(report, indent=1, ensure_ascii=False), encoding="utf-8")
print(f"PY checks={checks} fails={fails}")
sys.exit(1 if fails else 0)
