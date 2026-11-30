"""Build Data/VendorBuyPrices_v2.lua: merged vendor buy costs for TOXIQLOOT.

Sources (all read offline, nothing invented):
  * Data/VendorBuyPrices_v1.lua           Tradebook CommunityVendors copper/favor (MIT) - kept as-is
  * Spyglass db/generated/**/*.lua        `costs = {...}` on AddListLoot rows (MIT)
  * AllTheThings Forever db probe         `cost = {...}` on i(...) item nodes (MIT); quest costs,
                                          crafted-item reagents (ClassicCost) and .nyi/.config files skipped
  * AtlasLootClassic_DungeonsAndRaids     PRICE_EXTRA "money:N" rows of the Forever-loaded data.lua (GPLv2)

Never uses ItemSparse BuyPrice/SellPrice as a source (only for the cross-check in the report).
Usage: py tools/build_vendor_costs_2026_11_23.py [lupa_dir]
"""
import csv
import json
import os
import pathlib
import re
import sys
from collections import Counter, defaultdict

ROOT = pathlib.Path(__file__).resolve().parents[1]
TOOLS = ROOT / "tools"
EXT = TOOLS / "_external_data_2026-11-22"
SPY = EXT / "WoW-Spyglass/Spyglass/db/generated"
ATT = EXT / "AllTheThings_Forever_db_probe"
AL_FOREVER = pathlib.Path(r"E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\AtlasLootClassic_DungeonsAndRaids")
V1 = ROOT / "Data/VendorBuyPrices_v1.lua"
OUT_LUA = ROOT / "Data/VendorBuyPrices_v2.lua"
OUT_JSON = ROOT / "docs/_kaufpreise_sources_2026-11-23.json"

lupa_dir = sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.environ.get("TEMP", ""), "tlq_lupa")
sys.path.insert(0, lupa_dir)
import lupa.lua51 as lupa_mod  # noqa: E402

HONOR, FAVOR = 1792, 3402

# ---------------------------------------------------------------- v1 (Tradebook)
v1_rows, v1_recipe = {}, {}
v1_text = V1.read_text(encoding="utf-8")
for iid, body in re.findall(r"^P\[(\d+)\]=\{([^}]*)\}", v1_text, re.M):
    v1_rows[int(iid)] = {k: int(v) for k, v in re.findall(r"(\w+)=(\d+)", body)}
for sid, ri in re.findall(r"^R\[(\d+)\]=(\d+)", v1_text, re.M):
    v1_recipe[int(sid)] = int(ri)

L = lupa_mod.LuaRuntime(unpack_returned_tuples=True)

# ---------------------------------------------------------------- Spyglass
L.execute(r'''
SPY_ROWS = {}
local function noop() end
Spyglass = { Data = setmetatable({
  AddListLoot = function(self, cat, key, list)
    for _, r in ipairs(list) do
      if type(r) == "table" and r.costs then
        SPY_ROWS[#SPY_ROWS + 1] = { file = cat .. "/" .. key, row = r }
      end
    end
  end,
}, { __index = function() return noop end }) }
''')
spy_files = sorted(SPY.rglob("*.lua"))
spy_cost_files = []
for p in spy_files:
    src = p.read_text(encoding="utf-8")
    if "costs =" not in src and "costs=" not in src:
        continue
    spy_cost_files.append(str(p.relative_to(SPY)).replace("\\", "/"))
    L.execute(src)

spy = defaultdict(list)  # itemId -> [ {costset, side, rank, file} ]
cost_item_meta = {}       # itemId -> {icon, name}
spy_unparsed = []
for _, rec in L.globals().SPY_ROWS.items():
    r = rec["row"]
    iid = int(r[1])
    cs = {"copper": 0, "honor": 0, "favor": 0, "items": [], "cur": []}
    ok = True
    for _, c in r["costs"].items():
        amt = c["amount"]
        if c["copper"] is not None:
            cs["copper"] += int(c["copper"])
        elif c["currency"] is not None:
            cid = int(c["currency"])
            if cid == HONOR:
                cs["honor"] += int(amt)
            elif cid == FAVOR:
                cs["favor"] += int(amt)
            else:
                cs["cur"].append((cid, int(amt)))
        elif c["item"] is not None:
            cid = int(c["item"])
            cs["items"].append((cid, int(amt)))
            meta = cost_item_meta.setdefault(cid, {})
            if c["icon"] is not None:
                meta["icon"] = int(c["icon"])
        else:
            ok = False
    if not ok:
        spy_unparsed.append(iid)
        continue
    side = r["side"]
    spy[iid].append({"cs": cs, "side": {"Alliance": "A", "Horde": "H"}.get(side), "rank": r["rank"],
                     "file": rec["file"]})

# ---------------------------------------------------------------- AllTheThings
ATT_SKIP_PREFIX = (".config__", ".nyi__", ".hqt__", "crafted items__", "profession db__", "professions__")


def att_preprocess(src):
    out, stack = [], []
    for line in src.splitlines():
        m = re.match(r"\s*--\s*#(\w+)\s*(.*)", line)
        if m:
            d, arg = m.group(1).upper(), m.group(2).strip().upper()
            if d == "IF":
                val = {"ANYCLASSIC": True, "NOT OBJECTIVES": False}.get(arg, False)
                stack.append(val)
            elif d == "ELSE" and stack:
                stack[-1] = not stack[-1]
            elif d == "ENDIF" and stack:
                stack.pop()
            out.append(line)
            continue
        out.append(line if all(stack) else "-- [pp] " + line)
    return "\n".join(out)


L.execute(r'''
local PROXY_MT, NODE_MT
local NODES
local function proxy(name) return setmetatable({ __proxy = name }, PROXY_MT) end
local function pp() return proxy("expr") end
PROXY_MT = {
  __index = function(t, k) return proxy(rawget(t, "__proxy") .. "." .. tostring(k)) end,
  __newindex = function() end,
  __call = function(t, ...)
    local n = setmetatable({ __fn = rawget(t, "__proxy"), __args = { ... } }, NODE_MT)
    NODES[#NODES + 1] = n
    return n
  end,
  __add = pp, __sub = pp, __mul = pp, __div = pp, __unm = pp, __concat = pp, __mod = pp, __pow = pp,
  __lt = function() return false end, __le = function() return false end,
}
NODE_MT = { __concat = pp, __add = pp, __sub = pp, __mul = pp, __div = pp, __unm = pp }
local KNOWN = { MERCHANTS_FAVOR = 3402 }
function ATT_RUN(src, fname)
  local env = setmetatable({}, { __index = function(_, k)
    if KNOWN[k] ~= nil then return KNOWN[k] end
    local g = _G[k]
    if g ~= nil and k ~= "_" then return g end
    return proxy(k)
  end })
  local f, err = loadstring(src, "@" .. fname)
  if not f then return nil, (tostring(err):gsub("[\128-\255]", "?")) end
  setfenv(f, env)
  NODES = {}
  local ok, e = pcall(f)
  -- args are built before their call node, so reverse creation order visits outer nodes first
  local roots = {}
  for i = #NODES, 1, -1 do roots[#roots + 1] = NODES[i] end
  local all = { roots = roots, env = {} }
  for k, v in pairs(env) do if type(v) == "table" then all.env[#all.env + 1] = v end end
  return all, (not ok) and (tostring(e):gsub("[\128-\255]", "?")) or nil
end

local function pname(v) if type(v) == "table" then return rawget(v, "__proxy") end end
function ATT_WALK(all)
  local out, seen = {}, {}
  local function walk(v, ctx)
    if type(v) ~= "table" or seen[v] or rawget(v, "__proxy") then return end
    seen[v] = true
    local fn = rawget(v, "__fn")
    if fn then
      local args = v.__args or {}
      local a1, a2 = args[1], args[2]
      local t = (type(a2) == "table" and not rawget(a2, "__fn") and not rawget(a2, "__proxy")) and a2 or nil
      local fac = ctx.fac
      local a1n = pname(a1)
      if a1n == "FACTION_HEADER_ALLIANCE" then fac = "A" elseif a1n == "FACTION_HEADER_HORDE" then fac = "H" end
      if t then
        local r = pname(rawget(t, "races"))
        if r == "ALLIANCE_ONLY" then fac = "A" elseif r == "HORDE_ONLY" then fac = "H" end
      end
      local nctx = { fac = fac, quest = ctx.quest or fn == "q", npc = ctx.npc, hdr = ctx.hdr, fns = ctx.fns, vend = ctx.vend or a1n == "VENDORS" }
      if fn == "n" and type(a1) == "number" then nctx.npc = a1 end
      if a1n then nctx.hdr = a1n end
      if fn ~= "i" then nctx.fns = (ctx.fns ~= "" and ctx.fns .. ">" or "") .. fn end
      if fn == "i" and type(a1) == "number" and t and rawget(t, "cost") ~= nil then
        out[#out + 1] = { id = a1, cost = rawget(t, "cost"), fac = nctx.fac, quest = nctx.quest,
                          npc = nctx.npc, hdr = nctx.hdr, fns = nctx.fns, vend = nctx.vend }
      elseif fn == "i" and type(a1) == "number" and not nctx.quest and nctx.vend then
        out[#out + 1] = { id = a1, nocost = true, npc = nctx.npc, hdr = nctx.hdr }
      end
      for _, x in pairs(args) do walk(x, nctx) end
    else
      for _, x in pairs(v) do walk(x, ctx) end
    end
  end
  for _, r in ipairs(all.roots) do walk(r, { fns = "" }) end
  for _, r in ipairs(all.env) do walk(r, { fns = "" }) end
  return out
end
''')

att = defaultdict(list)
att_stats = Counter()
att_errors = {}
att_skipped_quest, att_unparsed = [], []
att_vendor_nocost = set()  # listed under an ATT vendor without a cost field (sold, price unknown here)
for p in sorted(ATT.glob("*.lua")):
    name = p.name
    if name.startswith(ATT_SKIP_PREFIX):
        if "cost" in p.read_text(encoding="utf-8", errors="replace"):
            att_stats["skipped_file_with_cost"] += 1
        continue
    src = att_preprocess(p.read_text(encoding="utf-8-sig", errors="replace"))
    if "cost" not in src:
        continue
    res, err = L.globals().ATT_RUN(src, name)
    if err:
        att_errors[name] = err[:200]
    if res is None:
        continue
    hits = L.globals().ATT_WALK(res)
    for _, h in hits.items():
        iid = int(h["id"])
        if h["nocost"]:
            att_vendor_nocost.add(iid)
            continue
        cost = h["cost"]
        cs = {"copper": 0, "honor": 0, "favor": 0, "items": [], "cur": []}
        ok = True
        if isinstance(cost, (int, float)):
            cs["copper"] = int(cost)
        elif lupa_mod.lua_type(cost) == "table" and cost["__fn"] is None and cost["__proxy"] is None:
            for _, c in cost.items():
                if lupa_mod.lua_type(c) != "table":
                    ok = False
                    break
                kind = c[1]
                if kind == "g" and isinstance(c[2], (int, float)):
                    cs["copper"] += int(c[2])
                elif kind == "i" and isinstance(c[2], (int, float)):
                    cs["items"].append((int(c[2]), int(c[3] or 1)))
                    cost_item_meta.setdefault(int(c[2]), {})
                elif kind == "c" and isinstance(c[2], (int, float)):
                    cid, amt = int(c[2]), int(c[3] or 1)
                    if cid == HONOR:
                        cs["honor"] += amt
                    elif cid == FAVOR:
                        cs["favor"] += amt
                    else:
                        cs["cur"].append((cid, amt))
                else:
                    ok = False
                    break
        else:
            ok = False
        if not ok:
            att_unparsed.append((iid, name))
            continue
        rec = {"cs": cs, "side": h["fac"], "file": name, "npc": h["npc"], "hdr": h["hdr"], "vend": bool(h["vend"]),
               "quest": bool(h["quest"]), "fns": h["fns"]}
        if rec["quest"]:
            att_skipped_quest.append((iid, name))
            continue
        att[iid].append(rec)
        att_stats["item_cost_nodes"] += 1

# ---------------------------------------------------------------- AtlasLoot Forever PRICE_EXTRA
al_rows = {}
al_toc = AL_FOREVER / "AtlasLootClassic_DungeonsAndRaids_Forever.toc"
al_loaded = []
if al_toc.exists():
    al_loaded = [ln.strip() for ln in al_toc.read_text(encoding="utf-8").splitlines()
                 if ln.strip().endswith(".lua")]
    # data-tbc.lua is listed in the Forever TOC but carries BCC prices; only the classic data.lua counts
    for fn in [f for f in al_loaded if f == "data.lua"]:
        txt = (AL_FOREVER / fn).read_text(encoding="utf-8", errors="replace")
        for iid, money in re.findall(r"\{\s*\d+\s*,\s*(\d+)\s*,\s*\[PRICE_EXTRA_ITTYPE\]\s*=\s*\"money:(\d+)\"", txt):
            al_rows[int(iid)] = int(money)

# ---------------------------------------------------------------- names (English, ItemSparse) for cost items
sparse_name, sparse_buy, sparse_sell = {}, {}, {}
with open(TOOLS / "cache/wago/ItemSparse_1.60.1.70790.csv", encoding="utf-8", newline="") as fh:
    for row in csv.DictReader(fh):
        iid = int(row["ID"])
        sparse_name[iid] = row.get("Display_lang") or ""
        sparse_buy[iid] = int(row["BuyPrice"] or 0)
        sparse_sell[iid] = int(row["SellPrice"] or 0)
item_icon = {}
with open(TOOLS / "cache/wago/Item_1.60.1.70790.csv", encoding="utf-8", newline="") as fh:
    for row in csv.DictReader(fh):
        if row.get("IconFileDataID"):
            item_icon[int(row["ID"])] = int(row["IconFileDataID"] or 0)


# ---------------------------------------------------------------- merge
def key(cs):
    return (cs["copper"], cs["honor"], cs["favor"], tuple(sorted(cs["items"])), tuple(sorted(cs["cur"])))


def variants(recs):
    """side -> set(costkey). side None = unspecified."""
    by = defaultdict(set)
    for r in recs:
        by[r["side"]].add(key(r["cs"]))
    return by


conflicts, merged = [], {}
all_ids = set(v1_rows) | set(spy) | set(att) | set(al_rows)
for iid in sorted(all_ids):
    sv, av = variants(spy.get(iid, [])), variants(att.get(iid, []))
    entry = {"src": []}
    if iid in v1_rows:
        entry["src"].append("tradebook")
    # side resolution per source: if a source has exactly one side-less variant use it for both
    final = {}
    note = None
    for side in ("A", "H", None):
        s, a = sv.get(side, set()), av.get(side, set())
        if not s and not a:
            continue
        if s and a:
            if s == a:
                final[side] = (sorted(s), "spyglass+att")
            elif len(s) == 1 and len(a) == 1:
                conflicts.append({"itemId": iid, "side": side, "spyglass": list(s), "att": list(a)})
                final[side] = (sorted(s | a), "conflict")
            else:
                inter = s & a
                if inter:
                    final[side] = (sorted(inter), "spyglass+att")
                else:
                    conflicts.append({"itemId": iid, "side": side, "spyglass": list(s), "att": list(a)})
                    final[side] = (sorted(s | a), "conflict")
        else:
            final[side] = (sorted(s or a), "spyglass" if s else "att")
    # cross-source side mismatch: spyglass side-specific vs ATT unspecified (or reverse) -> compare
    if None in final and ("A" in final or "H" in final):
        none_set = set(final[None][0])
        for side in ("A", "H"):
            if side in final and set(final[side][0]) == none_set:
                final[side] = (final[side][0], final[side][1] if final[side][1] == final[None][1] else "spyglass+att")
        if all(set(final[s][0]) == none_set for s in ("A", "H") if s in final):
            srcs = {final[s][1] for s in final}
            final = {None: (sorted(none_set), "spyglass+att" if len(srcs) > 1 or "spyglass+att" in srcs else final[None][1])}
        else:
            # side-less variant differs from a side-specific one: keep side-specific only, report
            conflicts.append({"itemId": iid, "side": "mixed", "detail": {str(k): v[0] for k, v in final.items()}})
            final.pop(None)
    entry["final"] = final
    for _, (_, s) in final.items():
        for part in s.split("+"):
            if part != "conflict" and part not in entry["src"]:
                entry["src"].append(part)
        if s == "conflict":
            for part in ("spyglass", "att"):
                if part not in entry["src"]:
                    entry["src"].append(part)
    if iid in al_rows:
        entry["src"].append("atlasloot")
    merged[iid] = entry

# ---------------------------------------------------------------- classify cost items (token vs. trade)
cost_item_use = Counter()
for iid, e in merged.items():
    for _, (ks, _) in e["final"].items():
        for k in ks:
            for cid, _ in k[3]:
                cost_item_use[cid] += 1

# Currency-like tokens that are spent at a vendor (displayed as cost, not as exchange).
TOKENS = {
    20558: "WSG", 20559: "AB", 20560: "AV", 274895: "DI",
    226404: "Real", 263439: None, 19182: "Ticket",
}
CURRENCY_DE = {1792: "Ehre", 3402: "Gunst", 515: "Ticket"}

# ---------------------------------------------------------------- emit Lua
def lua_cost(k, vendor=False):
    copper, honor, favor, items, cur = k
    parts = []
    if copper:
        parts.append(f"copper={copper}")
    if honor:
        parts.append(f"honor={honor}")
    if favor:
        parts.append(f"favor={favor}")
    if items:
        parts.append("items={" + ",".join(f"{{{i},{n}}}" for i, n in items) + "}")
    if cur:
        parts.append("cur={" + ",".join(f"{{{i},{n}}}" for i, n in cur) + "}")
    if items and not vendor and not copper and not honor and not favor and not cur and all(i not in TOKENS for i, _ in items):
        parts.append("trade=true")
    return ",".join(parts)


def tradebook_fields(r):
    out = []
    for f in ("copper", "copperMin", "copperMax", "favor", "favorMin", "favorMax", "n"):
        if f in r:
            out.append(f"{f}={r[f]}")
    return out


report_tb_vs_new = []
lines = []
counts = Counter()
for iid in sorted(merged):
    e = merged[iid]
    fields = []
    tb = v1_rows.get(iid)
    if tb:
        fields += tradebook_fields(tb)
    # sold by a vendor in any source -> item costs are a vendor currency, not an exchange
    vendor = bool(tb) or bool(spy.get(iid)) or any(r["vend"] for r in att.get(iid, []))
    final = e["final"]
    unc = any(s == "conflict" for _, (_, s) in final.items())
    sides = {}
    for side, (ks, s) in final.items():
        out_ks = []
        for k in ks:
            if tb:
                # Tradebook (in-game scan) keeps copper/favor; other sources only add what it does not carry.
                tb_c = {tb.get("copper"), tb.get("copperMin"), tb.get("copperMax")} - {None}
                tb_f = {tb.get("favor"), tb.get("favorMin"), tb.get("favorMax")} - {None}
                if (k[0] and tb_c and k[0] not in tb_c) or (k[2] and tb_f and k[2] not in tb_f):
                    report_tb_vs_new.append({"itemId": iid, "tradebook": tb, "other": list(k), "src": s})
                k = (0 if tb_c else k[0], k[1], 0 if tb_f else k[2], k[3], k[4])
            if any(k) and k not in out_ks:
                out_ks.append(k)
        sides[side] = (out_ks, s)
    side_tags = [s for s in final if s]
    sides = {k: v for k, v in sides.items() if v[0]}

    if sides or side_tags:
        variants_all = {k for ks, _ in sides.values() for k in ks}
        same = len(variants_all) <= 1 and all(len(ks) == 1 for ks, _ in sides.values())
        if same and not unc:
            if variants_all:
                fields.append(lua_cost(next(iter(variants_all)), vendor))
            if len(side_tags) == 1 and len(final) == 1:
                fields.append(f'side="{side_tags[0]}"')
        else:
            for side in ("A", "H", None):
                if side not in sides:
                    continue
                ks, s = sides[side]
                tag = side or "X"
                if len(ks) == 1:
                    fields.append(f"{tag}={{{lua_cost(ks[0], vendor)}}}")
                else:
                    fields.append(f"{tag}={{" + ",".join("{" + lua_cost(k, vendor) + "}" for k in ks) + "}")
                    fields.append(f"{tag}multi=true")
            if unc:
                fields.append("unc=true")
        ranks = sorted({r["rank"] for r in spy.get(iid, []) if r["rank"]})
        if len(ranks) == 1:
            fields.append(f"rank={ranks[0]}")
    if iid in al_rows and not tb and not sides:
        fields.append(f"copper={al_rows[iid]}")
    if iid in al_rows and (tb or sides):
        have = (tb or {}).get("copper")
        if have is not None and have != al_rows[iid]:
            report_tb_vs_new.append({"itemId": iid, "tradebook": tb, "atlasloot": al_rows[iid]})
    src = "+".join(e["src"])
    fields.append(f'src="{src}"')
    counts[src] += 1
    lines.append(f"P[{iid}]={{{','.join(fields)}}}")

ci_lines = []
for cid in sorted(cost_item_use):
    meta = cost_item_meta.get(cid, {})
    icon = meta.get("icon") or item_icon.get(cid)
    nm = sparse_name.get(cid, "")
    parts = [f'n="{nm}"'] if nm else []
    if icon:
        parts.append(f"ic={icon}")
    if cid in TOKENS:
        parts.append("token=true")
        if TOKENS[cid]:
            parts.append(f'short="{TOKENS[cid]}"')
    ci_lines.append(f"CI[{cid}]={{{','.join(parts)}}}")

header = f'''--[[ TOXIQLOOT – Kaufkosten von Händlern v2 (offline, generiert – nicht von Hand bearbeiten).
  Merge aus:
    Tradebook CommunityVendors (MIT, Decoupled Lane Studio) – copper/copperMin/copperMax/favor/n (aus v1 übernommen)
    Spyglass (MIT, Karl-Heinz Schneider) – db/generated/**/costs (Ehre, Marken, Kupfer)
    AllTheThings (MIT) – Forever-DB cost= an Item-Knoten (Quest-Abgaben/Herstellungsreagenzien ausgeschlossen)
    AtlasLootClassic Forever DungeonsAndRaids (GPLv2) – PRICE_EXTRA money: (Düsterbruch)
  Felder: copper*, favor*, honor (Währung 1792), items={{{{itemId,anzahl}}}}, cur={{{{currencyId,anzahl}}}},
    trade=true (Tausch gegen Gegenstände, kein Goldkauf), A/H/X = fraktionsspezifische bzw. mehrdeutige Kosten,
    Xmulti/Amulti/Hmulti = mehrere Varianten, unc=true = Quellen widersprechen sich, rank = PvP-Rang, src = Quellen.
  KEINE Client-Verkaufspreise, keine ItemSparse-Preise.
  tools/build_vendor_costs_2026_11_23.py
]]
local _, ns = ...
local P, CI = {{}}, {{}}
ns.VendorBuyPrices = {{
  byItem = P,
  costItems = CI,
  currencies = {{ [1792] = "Ehre", [3402] = "Gunst", [515] = "Ticket" }},
  recipeItemBySpell = {{}},
  attribution = {{
    {{ credit = "Tradebook (Decoupled Lane Studio) CommunityVendors", licence = "MIT" }},
    {{ credit = "Spyglass (Karl-Heinz Schneider)", licence = "MIT" }},
    {{ credit = "AllTheThings", licence = "MIT" }},
    {{ credit = "AtlasLootClassic (Dire Maul PRICE_EXTRA)", licence = "GPL-2.0" }},
  }},
}}
local R = ns.VendorBuyPrices.recipeItemBySpell
'''
body = header + "\n".join(lines) + "\n" + "\n".join(ci_lines) + "\n" + \
    "\n".join(f"R[{s}]={r}" for s, r in sorted(v1_recipe.items())) + "\n"
if OUT_LUA.exists():
    print("NOTE overwriting generated", OUT_LUA.name)
OUT_LUA.write_text(body, encoding="utf-8")

# ---------------------------------------------------------------- sell-price check on copper
copper_new = {}
for iid in merged:
    for _, (ks, _) in merged[iid]["final"].items():
        for k in ks:
            if k[0]:
                copper_new.setdefault(iid, set()).add(k[0])
for iid, c in al_rows.items():
    copper_new.setdefault(iid, set()).add(c)
eq_sell_only = [i for i, cs in copper_new.items()
                if any(c == sparse_sell.get(i) and c != sparse_buy.get(i) for c in cs)]
eq_buy = [i for i, cs in copper_new.items() if any(c == sparse_buy.get(i) for c in cs)]

report = {
    "spyglass_cost_files": spy_cost_files,
    "spyglass_items": len(spy),
    "spyglass_rows": sum(len(v) for v in spy.values()),
    "spyglass_unparsed": spy_unparsed,
    "att_items": len(att),
    "att_stats": dict(att_stats),
    "att_quest_costs_skipped": len(att_skipped_quest),
    "att_unparsed": att_unparsed[:50],
    "att_unparsed_count": len(att_unparsed),
    "att_errors": att_errors,
    "atlasloot_forever_files": al_loaded,
    "atlasloot_rows": al_rows,
    "v1_rows": len(v1_rows),
    "merged_rows": len(merged),
    "src_counts": dict(counts),
    "conflicts": conflicts,
    "tradebook_vs_other_copper_or_favor": report_tb_vs_new,
    "cost_items": {str(k): {"uses": v, "name": sparse_name.get(k, ""), "token": k in TOKENS}
                   for k, v in cost_item_use.most_common()},
    "copper_from_new_sources": len(copper_new),
    "copper_new_equalsSellPriceOnly": eq_sell_only,
    "copper_new_equalsItemSparseBuy": len(eq_buy),
}
report["att_vendor_listed_without_cost"] = sorted(att_vendor_nocost - set(merged))
report["att_hits"] = {str(i): [{k: r[k] for k in ("side", "file", "npc", "hdr", "fns", "vend")} | {"cost": key(r["cs"])}
                               for r in rs] for i, rs in sorted(att.items())}
OUT_JSON.write_text(json.dumps(report, indent=1, ensure_ascii=False, default=str), encoding="utf-8")
print(json.dumps({k: (v if not isinstance(v, (list, dict)) or len(str(v)) < 400 else f"<{len(v)} entries>")
                  for k, v in report.items()}, indent=1, ensure_ascii=False, default=str))
