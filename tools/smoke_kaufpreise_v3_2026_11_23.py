"""Offline smoke: vendor costs v3 (Data/VendorBuyPrices_v3.lua + Services/BuyPrice_Costs_v3.lua).

Loads the TOC twice with the WoW mocks of tools/smoke_nav3_repair_2026_11_22.lua:
  before = TOC with Data/VendorBuyPrices_v2.lua and without Services/BuyPrice_Costs_v3.lua
  after  = current TOC
Checks: AV/AB reference items, tooltip notes, every v2 row renders identically, every new row equals the
ItemSparse BuyPrice (never the sell price), Forever-custom-vendor rows stay excluded, coverage per category.
Writes docs/_kaufpreise_v3_coverage_2026-11-23.json.
Usage: py tools/smoke_kaufpreise_v3_2026_11_23.py [addon_root] [lupa_dir]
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
fails = checks = 0


def check(cond, msg):
    global fails, checks
    checks += 1
    if not cond:
        fails += 1
        print("FAIL " + msg)


files_after = [ln.strip().replace("\\", "/") for ln in (root / "TOXIQLOOT.toc").read_text(encoding="utf-8").splitlines()
               if ln.strip() and not ln.strip().startswith("#")]
check("Data/VendorBuyPrices_v3.lua" in files_after, "toc loads v3")
check("Data/VendorBuyPrices_v2.lua" not in files_after and "Data/VendorBuyPrices_v1.lua" not in files_after, "v1/v2 not loaded")
check("Services/BuyPrice_Costs_v3.lua" in files_after and
      files_after.index("Services/BuyPrice_Costs_v3.lua") == files_after.index("Services/BuyPrice_Costs.lua") + 1,
      "BuyPrice_Costs_v3 right after BuyPrice_Costs")
files_before = [("Data/VendorBuyPrices_v2.lua" if f == "Data/VendorBuyPrices_v3.lua" else f)
                for f in files_after if f != "Services/BuyPrice_Costs_v3.lua"]

base = (tools / "smoke_nav3_repair_2026_11_22.lua").read_text(encoding="utf-8")
prefix = base[:base.index('log("loadErrors=" .. loadErr)')] + 'log("loadErrors=" .. loadErr)\n'

common_lua = r'''
local function plain(t)
  if not t then return nil end
  return (t:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|T[^|]*|t", "<ic>"))
end
ns:SetFactionView("Alliance")
TEXTS = {}
for id in pairs(ns.VendorBuyPrices.byItem) do
  TEXTS[id] = { plain(ns:GetItemBuyPriceText(id)) or "", plain(ns:GetItemBuyPriceTooltip(id)) or "" }
end
local cov = {}
local seen = {}
for _, cat in ipairs(ns.CATEGORY_ORDER) do
  if cat ~= "favourites" and cat ~= "search" then
    local c = { items = 0, itemsPriced = 0 }
    local s = {}
    for _, e in ipairs(ns:GetCategoryEntries(cat) or {}) do
      for _, r in ipairs(ns:CollectEntryItems(e, nil) or {}) do
        if r.itemId and not r.spellId and not s[r.itemId] then
          s[r.itemId] = true seen[r.itemId] = true c.items = c.items + 1
          if ns:GetItemBuyPriceText(r.itemId) then c.itemsPriced = c.itemsPriced + 1 end
        end
      end
    end
    cov[cat] = c
  end
end
local n, p = 0, 0
for id in pairs(seen) do n = n + 1 if ns:GetItemBuyPriceText(id) then p = p + 1 end end
cov._total = { items = n, itemsPriced = p }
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
  return (t:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|T[^|]*|t", "<ic>"))
end
local function S(id) return plain(ns:GetItemBuyPriceText(id)) end
local function T(id) return plain(ns:GetItemBuyPriceTooltip(id)) end
local function sample(tag, id) log("SAMPLE " .. tag .. " " .. id .. " = " .. tostring(S(id)) .. " || " .. tostring((T(id) or ""):gsub("\n", " | "))) end
ns:SetFactionView("Alliance")

for _, id in ipairs({ 19312, 19315, 19308, 19309, 19310, 19311 }) do
  sample("AV exalted", id)
  check(S(id) == "50g", id .. " = 50g")
  local t = T(id) or ""
  check(t:find("Benötigt Ruf: Ehrfürchtig", 1, true), id .. " rep line")
  check(t:find("Mit Rufrabatt (−10 %): 45g (rechnerisch)", 1, true), id .. " discount 45g")
  check(t:find("Quelle: Forever-Client (ItemSparse), AllTheThings-Händlerliste, Spyglass Alteractal", 1, true), id .. " source line")
  check(t:find("nicht ingame gescannt", 1, true), id .. " not-scanned note")
end
sample("AV exalted", 19325)
check(S(19325) == "75g 55s 55k", "19325 = 75g 55s 55k")
check((T(19325) or ""):find("68g", 1, true), "19325 discount 68g")
sample("AV mount", 19030)
check(S(19030) == "200g" and (T(19030) or ""):find("nur Allianz", 1, true), "19030 200g Alliance")
sample("AV stack", 19316)
check((T(19316) or ""):find("Preis gilt für 200 Stück", 1, true), "19316 stack 200")
sample("AV friendly", 19032)
check(S(19032) == "1g" and not (T(19032) or ""):find("Rufrabatt", 1, true), "19032 friendly, no discount line")
for id, want in pairs({ [20061] = "12g 85s 5k", [20073] = "12g 13s 95k", [20070] = "44g 23s 62k", [20069] = "55g 9s 95k", [20132] = "5g" }) do
  sample("AB", id)
  check(S(id) == want, id .. " = " .. want)
  check((T(id) or ""):find("Spyglass Arathibecken", 1, true) and (T(id) or ""):find("nur Allianz", 1, true), id .. " AB source + side")
end
sample("WSG", 19505)
check(S(19505) == "5g" and (T(19505) or ""):find("nur Horde", 1, true), "19505 Horde tabard")
sample("faction AD", 18182)
check(S(18182) == "40g", "18182 = 40g")
check(S(271908) == nil and S(272059) == nil, "Darkspear (Forever-custom quartermaster) stays without price")
-- v2 counter-proof rows unchanged
check(S(272693) == "10×Darkspear + 12000 Ehre", "272693 unchanged")
check(S(272840) == "20×AV + 22500 Ehre", "272840 unchanged")
check(S(18241) == "100g", "18241 unchanged")
check(not (T(272693) or ""):find("Forever-Clientdaten", 1, true), "v2 rows get no client note")
check(ns:GetItemBuyPriceText(18832) == nil and ns:GetItemBuyPriceText(16800) == nil, "raid drops stay without price")
local fv = plain(ns:GetRecipeBuyPriceText(1213622))
check(fv == "240 Gunst", "recipe favor unchanged")
local long, n, noTip = 0, 0, 0
for id in pairs(ns.VendorBuyPrices.byItem) do
  local s = S(id)
  if s then
    n = n + 1
    if #(s:gsub("<ic>", "XX"):gsub("[\128-\191]", "")) > 34 then long = long + 1 end
    if not T(id) then noTip = noTip + 1 end
  end
end
log("ROWS priced=" .. n .. " longCompact=" .. long .. " noTooltip=" .. noTip)
check(noTip == 0, "every priced row has a tooltip")
check(long == 0, "compact texts <= 34 chars")
check(sellCalls == 0, "GetSellPrice never called")
log("checks=" .. checks .. " fails=" .. fails)
'''


def run(files, extra):
    rt = lupa_mod.LuaRuntime(unpack_returned_tuples=True)
    fn = rt.execute("return function(src, root, files) local f = assert(loadstring(src, '@smoke_v3')) return f(root, files) end")
    res = fn(prefix + extra + "\nreturn table.concat(out, '\\n')", str(root).replace("\\", "/"), rt.table_from(files))
    return rt, str(res)


def to_py(v):
    if lupa_mod.lua_type(v) == "table":
        return {(int(k) if isinstance(k, (int, float)) else str(k)): to_py(v[k]) for k in list(v.keys())}
    return v


rt_b, out_b = run(files_before, common_lua)
check("loadErrors=0" in out_b, "before toc loads")
rt_a, out_a = run(files_after, common_lua + samples_lua)
print("\n".join(ln for ln in out_a.splitlines() if not ln.startswith("PRINT")))
m = re.search(r"checks=(\d+) fails=(\d+)", out_a)
check(m and m.group(2) == "0", "lua smoke has no fails")
tx_b, tx_a = to_py(rt_b.globals().TEXTS), to_py(rt_a.globals().TEXTS)
changed = [i for i in tx_b if tx_a.get(i) != tx_b[i]]
check(not changed, f"all {len(tx_b)} v2 rows render identically (changed={changed[:5]})")
new_ids = sorted(set(tx_a) - set(tx_b))
cov_b, cov_a = to_py(rt_b.globals().COVERAGE), to_py(rt_a.globals().COVERAGE)

v3 = (root / "Data/VendorBuyPrices_v3.lua").read_text(encoding="utf-8")
new_rows = {int(i): b for i, b in re.findall(r"^P\[(\d+)\]=\{(.*forever_itemsparse_buyprice.*)\}$", v3, re.M)}
check(sorted(new_rows) == new_ids, "new rendered rows == ev rows")
sparse = {}
with open(dev / "tools/cache/wago/ItemSparse_1.60.1.70790.csv", encoding="utf-8", newline="") as fh:
    for r in csv.DictReader(fh):
        if int(r["ID"]) in new_rows:
            sparse[int(r["ID"])] = (int(r["BuyPrice"] or 0), int(r["SellPrice"] or 0))
bad = [i for i, b in new_rows.items() if int(re.search(r"copper=(\d+)", b).group(1)) != sparse[i][0]]
sell_eq = [i for i, (b, s) in sparse.items() if b == s]
check(not bad, f"every new copper == ItemSparse BuyPrice (bad={bad[:5]})")
check(not sell_eq, "no new row where BuyPrice == SellPrice")
check(all(re.search(r'src="itemsparse\+(att_vendor|spyglass_(av|ab|wsg))', b) for b in new_rows.values()), "every new row has vendor proof src")
check(not any("spyglass_di" in b for b in new_rows.values()), "no Darkspear-only rows")
v2 = (root / "Data/VendorBuyPrices_v2.lua").read_text(encoding="utf-8")
v2_rows = re.findall(r"^P\[\d+\]=\{.*\}$", v2, re.M)
check(all(r in v3 for r in v2_rows), f"all {len(v2_rows)} v2 rows byte-identical in v3")
for rel in ("Services/BuyPrice_Costs_v3.lua", "Data/VendorBuyPrices_v3.lua"):
    check(not re.search(r"GetSellPrice|sellPrice|SellPrice", (root / rel).read_text(encoding="utf-8")), rel + " never uses sell price")
for toc in ("TOXIQLOOT.toc", "TOXIQLOOT_Forever.toc"):
    tt = (root / toc).read_text(encoding="utf-8")
    check("VendorBuyPrices_v3.lua = v2 + Forever client ItemSparse BuyPrice" in tt, toc + " attribution v3")

labels = {"pvp": "PvP", "dungeons": "Dungeons", "raids": "Raids", "crafting": "Berufe", "factions": "Fraktionen",
          "collections": "Sammlungen", "world": "Welt"}
table = []
print("\nKATEGORIE       items  v2  v3")
for k, lab in labels.items():
    b, a = cov_b.get(k, {}), cov_a.get(k, {})
    table.append({"category": lab, "key": k, "items": a.get("items"), "pricedV2": b.get("itemsPriced"), "pricedV3": a.get("itemsPriced")})
    print(f"{lab:<14} {a.get('items', 0):>6} {b.get('itemsPriced', 0):>4} {a.get('itemsPriced', 0):>4}")
    check(a.get("itemsPriced", 0) >= b.get("itemsPriced", 0), k + " not lower")
tb, ta = cov_b["_total"], cov_a["_total"]
print(f"GESAMT unique items {ta['items']} priced {tb['itemsPriced']} -> {ta['itemsPriced']}  newRows={len(new_rows)}")
check(ta["itemsPriced"] > tb["itemsPriced"], "coverage increased")
if root.resolve() == dev.resolve():
    (dev / "docs/_kaufpreise_v3_coverage_2026-11-23.json").write_text(json.dumps(
        {"generated": "2026-11-23", "categories": table, "total": {"v2": tb, "v3": ta}, "newRows": len(new_rows),
         "smoke": {"checks": checks, "fails": fails}}, indent=1, ensure_ascii=False), encoding="utf-8")
print(f"PY checks={checks} fails={fails}")
sys.exit(1 if fails else 0)
