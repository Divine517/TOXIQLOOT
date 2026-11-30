"""Originaldatenabgleich 2026-11-23: source inventory, per-ID evidence and Data/VendorBuyPrices_v3.lua.

Reads offline only (nothing is fetched, nothing invented):
  * Data/VendorBuyPrices_v2.lua                       current shipped costs (kept unchanged)
  * Tradebook-Data/CommunityVendors.lua (MIT)          Forever vendor scans, p = price before reputation discount
  * WoW-Spyglass db/generated/** (MIT)                 pvp vendor lists (standing rows), boss loot (encounter keys!)
  * AllTheThings Forever db probe (MIT)                i(...) under n(VENDORS) -> vendor relation (with/without cost)
  * AtlasLootClassic_PvP data.lua (GPLv2)              presence + PRICE_EXTRA count only
  * Data/LootSources_Everloot.lua (CC BY-SA 4.0)       drop relation (item -> npc)
  * tools/cache/wago/ItemSparse_1.60.1.70790.csv       Forever client BuyPrice/SellPrice/VendorStackCount/MinFaction

v3 rule (Phase C.1): an item without a v2 row gets copper = ItemSparse.BuyPrice only if
  (a) ATT lists it under a vendor NPC, or a Spyglass PvP vendor list (AV/AB/WSG/Darkspear) carries it without costs,
  (b) BuyPrice > 0 and BuyPrice != SellPrice,
  (c) no Tradebook scan lists it with a token cost, and
  (d) it is shown by the TOXIQLOOT registry.
Usage: py tools/datenabgleich_2026_11_23.py [lupa_dir]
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
TB = EXT / "Tradebook-Data/CommunityVendors.lua"
AL_PVP = pathlib.Path(r"E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\AtlasLootClassic_PvP\data.lua")
SPARSE = TOOLS / "cache/wago/ItemSparse_1.60.1.70790.csv"
V2 = ROOT / "Data/VendorBuyPrices_v2.lua"
OUT_V3 = ROOT / "Data/VendorBuyPrices_v3.lua"
OUT_IDS = ROOT / "docs/_datenabgleich_ids_2026-11-23.json"
OUT_SRC = ROOT / "docs/_datenabgleich_quellen_2026-11-23.json"

lupa_dir = sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.environ.get("TEMP", ""), "tlq_lupa")
sys.path.insert(0, lupa_dir)
import lupa.lua51 as lupa_mod  # noqa: E402

AV_REF = [19312, 19315, 19325, 19308, 19309, 19310, 19311]
AB_REF = [20061, 20073, 20070, 20069, 20132]
COUNTER_REF = [272693, 272840, 18241, 15198, 274445]
STANDING_DE = {"Friendly": "Freundlich", "Honored": "Wohlwollend", "Revered": "Respektvoll", "Exalted": "Ehrfürchtig"}
REP_IDX = {4: "Friendly", 5: "Honored", 6: "Revered", 7: "Exalted"}
SPY_VENDOR_LISTS = {"pvp/alterac_valley": "spyglass_av", "pvp/arathi_basin": "spyglass_ab",
                    "pvp/warsong_gulch": "spyglass_wsg", "pvp/darkspear_islands": "spyglass_di"}
DROP_CATS = {"raids", "dungeons", "world"}

L = lupa_mod.LuaRuntime(unpack_returned_tuples=True)


def lt(v):
    return lupa_mod.lua_type(v)


# ---------------------------------------------------------------- ItemSparse
sparse = {}
with open(SPARSE, encoding="utf-8", newline="") as fh:
    for r in csv.DictReader(fh):
        sparse[int(r["ID"])] = {
            "name": r.get("Display_lang") or "", "buy": int(r["BuyPrice"] or 0), "sell": int(r["SellPrice"] or 0),
            "stack": int(r["VendorStackCount"] or 1), "minFac": int(r["MinFactionID"] or 0),
            "minRep": int(r["MinReputation"] or 0), "pvpRank": int(r["RequiredPVPRank"] or 0)}

# ---------------------------------------------------------------- v2 (shipped)
v2_text = V2.read_text(encoding="utf-8")
v2 = {int(i): b for i, b in re.findall(r"^P\[(\d+)\]=\{(.*)\}$", v2_text, re.M)}

# ---------------------------------------------------------------- Tradebook raw scans
L.execute("TB_NS = {}")
tb_fn = L.eval("function(src) local f = assert(loadstring(src, '@CommunityVendors')) f('Tradebook', TB_NS) end")
tb_fn(TB.read_text(encoding="utf-8"))
tb_scan = defaultdict(list)  # item -> [(npc, p, c)]
for npc, v in L.globals().TB_NS.CommunityVendors.items():
    for iid, it in (v["items"] or {}).items():
        tb_scan[int(iid)].append((int(npc), it["p"], it["c"]))
tb_vs_sparse = Counter()
tb_ratios = Counter()
FOREVER_NPC_MIN = 250000  # Forever-added creatures; Tradebook shows custom prices there
tb_by_npc = defaultdict(Counter)
tb_mismatch, tb_over = [], []
tb_vendor_count = sum(1 for _ in L.globals().TB_NS.CommunityVendors.keys())
for iid, rows in tb_scan.items():
    sp = sparse.get(iid)
    for npc, p, c in rows:
        if c is not None or p is None or not sp:
            continue
        npc_kind = "forever_custom_npc" if npc >= FOREVER_NPC_MIN else "classic_npc"
        if sp["buy"] == 0:
            tb_vs_sparse["sparse_buy_0"] += 1
            tb_by_npc[npc_kind]["sparse_buy_0"] += 1
        elif int(p) == sp["buy"]:
            tb_vs_sparse["equal"] += 1
            tb_by_npc[npc_kind]["equal"] += 1
        else:
            tb_vs_sparse["differs"] += 1
            r = int(p) / sp["buy"]
            tb_by_npc[npc_kind]["discount_0.90" if 0.89 <= r <= 0.925 else "higher" if r > 1 else "other"] += 1
            tb_ratios[round(int(p) / sp["buy"], 2)] += 1
            if int(p) > sp["buy"]:
                tb_over.append({"itemId": iid, "name": sp["name"], "npc": npc, "tradebook_p": int(p),
                                "sparse_buy": sp["buy"], "stack": sp["stack"]})
            elif len(tb_mismatch) < 15:
                tb_mismatch.append({"itemId": iid, "npc": npc, "tradebook_p": int(p), "sparse_buy": sp["buy"]})
        if int(p) == sp["sell"] and sp["sell"] != sp["buy"]:
            tb_vs_sparse["equals_sell_only"] += 1
tb_token_items = {i for i, rows in tb_scan.items() if any(c is not None for _, _, c in rows)}

# ---------------------------------------------------------------- Spyglass (all generated files)
L.execute(r'''
SPY_LIST, SPY_BOSS = {}, {}
local function noop() end
Spyglass = { Data = setmetatable({
  AddListLoot = function(self, cat, key, list)
    for _, r in ipairs(list) do
      if type(r) == "table" then SPY_LIST[#SPY_LIST + 1] = { file = cat .. "/" .. key, row = r } end
    end
  end,
  AddBossLoot = function(self, key, list)
    for _, r in ipairs(list) do
      if type(r) == "table" then SPY_BOSS[#SPY_BOSS + 1] = { key = key, row = r } end
    end
  end,
}, { __index = function() return noop end }) }
''')
spy_files = sorted(p for p in SPY.rglob("*.lua") if "locales" not in p.parts)
spy_file_errors = {}
for p in spy_files:
    try:
        L.execute(p.read_text(encoding="utf-8"))
    except Exception as e:  # noqa: BLE001
        spy_file_errors[str(p.relative_to(SPY))] = str(e)[:160]
spy_list = defaultdict(list)
spy_stats = defaultdict(Counter)
for _, rec in L.globals().SPY_LIST.items():
    r = rec["row"]
    f = rec["file"]
    if not isinstance(r[1], (int, float)):
        spy_stats[f]["rows_without_item_id"] += 1
        continue
    iid = int(r[1])
    has_cost = r["costs"] is not None
    spy_stats[f]["rows"] += 1
    spy_stats[f]["with_costs"] += 1 if has_cost else 0
    spy_stats[f]["with_standing"] += 1 if r["standing"] is not None else 0
    spy_list[iid].append({"file": f, "standing": r["standing"], "side": r["side"], "costs": has_cost,
                          "rank": r["rank"], "group": r["group"]})
spy_boss = defaultdict(list)
for _, rec in L.globals().SPY_BOSS.items():
    if not isinstance(rec["row"][1], (int, float)):
        continue
    spy_boss[int(rec["row"][1])].append(int(rec["key"]))

# ---------------------------------------------------------------- AllTheThings Forever (vendor relation)
ATT_SKIP_PREFIX = (".config__", ".nyi__", ".hqt__", "crafted items__", "profession db__", "professions__")


def att_preprocess(src):
    out, stack = [], []
    for line in src.splitlines():
        m = re.match(r"\s*--\s*#(\w+)\s*(.*)", line)
        if m:
            d, arg = m.group(1).upper(), m.group(2).strip().upper()
            if d == "IF":
                stack.append({"ANYCLASSIC": True, "NOT OBJECTIVES": False}.get(arg, False))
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
      local nctx = { fac = fac, quest = ctx.quest or fn == "q", npc = ctx.npc, vend = ctx.vend or a1n == "VENDORS" }
      if fn == "n" and type(a1) == "number" then nctx.npc = a1 end
      if fn == "i" and type(a1) == "number" and not nctx.quest then
        out[#out + 1] = { id = a1, cost = t and rawget(t, "cost") ~= nil or false, fac = nctx.fac,
                          npc = nctx.npc, vend = nctx.vend or false }
      end
      for _, x in pairs(args) do walk(x, nctx) end
    else
      for _, x in pairs(v) do walk(x, ctx) end
    end
  end
  for _, r in ipairs(all.roots) do walk(r, {}) end
  for _, r in ipairs(all.env) do walk(r, {}) end
  return out
end
''')
att_vendor = defaultdict(list)   # item -> [{npc, fac, file, cost}]
att_any = set()
att_errors = {}
att_files = 0
for p in sorted(ATT.glob("*.lua")):
    if p.name.startswith(ATT_SKIP_PREFIX):
        continue
    att_files += 1
    res, err = L.globals().ATT_RUN(att_preprocess(p.read_text(encoding="utf-8-sig", errors="replace")), p.name)
    if err:
        att_errors[p.name] = err[:160]
    if res is None:
        continue
    for _, h in L.globals().ATT_WALK(res).items():
        iid = int(h["id"])
        att_any.add(iid)
        if h["vend"] and h["npc"] is not None:
            att_vendor[iid].append({"npc": int(h["npc"]), "fac": h["fac"], "file": p.name, "cost": bool(h["cost"])})

# ---------------------------------------------------------------- AtlasLoot PvP / Everloot
al_pvp_ids, al_pvp_money = set(), 0
if AL_PVP.exists():
    t = AL_PVP.read_text(encoding="utf-8", errors="replace")
    al_pvp_ids = {int(x) for x in re.findall(r"\{\s*\d+\s*,\s*(\d+)\s*[,}]", t)}
    al_pvp_money = len(re.findall(r"money:", t))
ev_text = (ROOT / "Data/LootSources_Everloot.lua").read_text(encoding="utf-8")
everloot = defaultdict(list)
cur = None
for line in ev_text.splitlines():
    m = re.match(r"\s{4}\[(\d+)\] = \{\s*$", line)
    if m:
        cur = int(m.group(1))
        continue
    m = re.search(r'sourceId = (\d+), sourceKind = "(\w+)", chance = ([\d.]+)', line)
    if m and cur is not None:
        everloot[cur].append({"sourceId": int(m.group(1)), "kind": m.group(2), "chance": float(m.group(3))})

# ---------------------------------------------------------------- TOXIQLOOT registry (UI item rows)
toc_files = [ln.strip().replace("\\", "/") for ln in (ROOT / "TOXIQLOOT.toc").read_text(encoding="utf-8").splitlines()
             if ln.strip() and not ln.strip().startswith("#")]
base = (TOOLS / "smoke_nav3_repair_2026_11_22.lua").read_text(encoding="utf-8")
prefix = base[:base.index('log("loadErrors=" .. loadErr)')] + 'log("loadErrors=" .. loadErr)\n'
reg_lua = r'''
REG = {}
for _, cat in ipairs(ns.CATEGORY_ORDER) do
  if cat ~= "favourites" and cat ~= "search" then
    for _, e in ipairs(ns:GetCategoryEntries(cat) or {}) do
      for _, r in ipairs(ns:CollectEntryItems(e, nil) or {}) do
        if r.itemId and not r.spellId then
          local t = REG[r.itemId] or {}
          REG[r.itemId] = t
          t[#t + 1] = cat .. "|" .. tostring(e.id) .. "|" .. tostring(r.groupId) .. "|" .. tostring(r.status)
        end
      end
    end
  end
end
'''
RT = lupa_mod.LuaRuntime(unpack_returned_tuples=True)
run = RT.execute("return function(src, root, files) local f = assert(loadstring(src, '@reg')) return f(root, files) end")
reg_out = str(run(prefix + reg_lua + "\nreturn table.concat(out, '\\n')", str(ROOT).replace("\\", "/"),
                  RT.table_from(toc_files)))
assert "loadErrors=0" in reg_out, reg_out[:400]
registry = {}
for iid, lst in RT.globals().REG.items():
    registry[int(iid)] = [str(x) for _, x in lst.items()]


def cats(iid):
    return sorted({x.split("|")[0] for x in registry.get(iid, [])})


# ---------------------------------------------------------------- vendor evidence + v3 candidates
def vendor_evidence(iid):
    ev = []
    for a in att_vendor.get(iid, []):
        ev.append({"src": "att_vendor", "npc": a["npc"], "fac": a["fac"], "file": a["file"], "cost": a["cost"]})
    for s in spy_list.get(iid, []):
        if s["file"] in SPY_VENDOR_LISTS:
            ev.append({"src": SPY_VENDOR_LISTS[s["file"]], "file": s["file"], "standing": s["standing"],
                       "side": s["side"], "cost": s["costs"]})
    return ev


v3_new = {}
skip = Counter()
skip_ids = defaultdict(list)
vendor_proven = set(att_vendor) | {i for i, ss in spy_list.items() if any(s["file"] in SPY_VENDOR_LISTS for s in ss)}
for iid in sorted(vendor_proven):
    if iid in v2:
        skip["already_in_v2"] += 1
        continue
    sp = sparse.get(iid)
    reason = None
    if not sp:
        reason = "not_in_itemsparse"
    elif sp["buy"] <= 0:
        reason = "buyprice_0"
    elif sp["buy"] == sp["sell"]:
        reason = "buy_equals_sell"
    elif iid in tb_token_items:
        reason = "tradebook_token_cost"
    elif iid not in registry:
        reason = "not_in_registry"
    ev = vendor_evidence(iid)
    classic_vendor = any(e.get("npc") and e["npc"] < FOREVER_NPC_MIN for e in ev) or \
        any(e["src"] in ("spyglass_av", "spyglass_ab", "spyglass_wsg") for e in ev)
    if not reason and not classic_vendor:
        reason = "forever_custom_vendor_only"
    if reason:
        skip[reason] += 1
        skip_ids[reason].append(iid)
        continue
    srcs = ["itemsparse"]
    for e in ev:
        if e["src"] not in srcs:
            srcs.append(e["src"])
    facs = {e.get("fac") or {"Alliance": "A", "Horde": "H"}.get(e.get("side")) for e in ev}
    side = next(iter(facs)) if len(facs) == 1 and None not in facs else None
    standings = {e["standing"] for e in ev if e.get("standing")}
    rep = next(iter(standings)) if len(standings) == 1 else REP_IDX.get(sp["minRep"]) if sp["minFac"] else None
    v3_new[iid] = {"copper": sp["buy"], "stack": sp["stack"], "side": side, "rep": rep, "src": "+".join(srcs),
                   "npcs": sorted({e["npc"] for e in ev if e.get("npc")})}

# ---------------------------------------------------------------- emit v3 (v2 rows unchanged + new rows)
new_lines = []
for iid in sorted(v3_new):
    n = v3_new[iid]
    f = [f"copper={n['copper']}", 'ev="forever_itemsparse_buyprice"']
    if n["stack"] > 1:
        f.append(f"stack={n['stack']}")
    if n["rep"]:
        f.append(f'rep="{n["rep"]}"')
    if n["side"]:
        f.append(f'side="{n["side"]}"')
    if n["npcs"]:
        f.append("npc={" + ",".join(str(x) for x in n["npcs"][:6]) + "}")
    f.append(f'src="{n["src"]}"')
    new_lines.append(f"P[{iid}]={{{','.join(f)}}}")

v2_body = v2_text[v2_text.index("local _, ns = ..."):]
v2_body = v2_body.replace('{ credit = "AtlasLootClassic (Dire Maul PRICE_EXTRA)", licence = "GPL-2.0" },',
                          '{ credit = "AtlasLootClassic (Dire Maul PRICE_EXTRA)", licence = "GPL-2.0" },\n'
                          '    { credit = "Forever client ItemSparse BuyPrice (Build 1.60.1.70790), only with vendor proof", '
                          'licence = "client data" },')
header = f'''--[[ TOXIQLOOT – Kaufkosten von Händlern v3 (offline, generiert – nicht von Hand bearbeiten).
  = v2 (unverändert: Tradebook, Spyglass, AllTheThings, AtlasLoot-Düsterbruch) + {len(new_lines)} neue Zeilen
  mit ev="forever_itemsparse_buyprice": Grundpreis aus den Forever-Clientdaten (ItemSparse Build 1.60.1.70790,
  Feld BuyPrice) – nur wenn AllTheThings das Item unter einem klassischen Händler-NPC führt oder eine Spyglass-
  PvP-Händlerliste (AV/AB/WSG) es ohne costs enthält, BuyPrice > 0 und ungleich dem Client-Verkaufserlös ist und
  kein Tradebook-Scan eine Token-Währung meldet. Nur Forever-eigene Händler (NPC >= 250000) zählen nicht.
  Kein Community-Scan, kein Classic-Wowhead-Wert.
  Felder neu: ev, stack (Preis gilt für so viele Stück), rep (benötigter Ruf), npc (ATT-Händler-NPC-IDs).
  Rufrabatt ist nicht eingerechnet (Grundpreis). tools/datenabgleich_2026_11_23.py
]]
'''
OUT_V3.write_text(header + v2_body.rstrip("\n").replace(
    "\nCI[", "\n" + "\n".join(new_lines) + "\nCI[", 1) + "\n", encoding="utf-8")
assert OUT_V3.read_text(encoding="utf-8").count("\nP[") == len(v2) + len(new_lines)

# ---------------------------------------------------------------- per-ID records + cause classification
CAUSE_DE = {
    "A": "Händlerbeziehung belegt, Quelle ohne strukturiertes Preisfeld (costs=/cost=) – Importer v2 konnte nichts übernehmen",
    "B": "Preis in strukturierter Quelle vorhanden und korrekt importiert (v2)",
    "C": "Kein Kaufweg belegt – Drop/Quest/Belohnung, ohne Preis korrekt",
    "D": "Nicht in der TOXIQLOOT-Registry (in der UI nicht sichtbar)",
    "E": "Nur Client-Metadaten (ItemSparse BuyPrice>0) ohne Händlerbeleg – nicht übernehmbar",
    "F": "Quellenkonflikt (Spyglass↔ATT bzw. Classic-Kommentar↔Forever-Client)",
    "G": "Händler belegt, aber ItemSparse unbrauchbar (BuyPrice 0, nicht im Client, =SellPrice, Token laut Tradebook) "
         "oder nur Forever-eigener Händler (NPC >= 250000; Tradebook: 20 von 740 Scans dort über ItemSparse)",
    "H": "Weder Händlerbeleg noch Client-Grundpreis; externe Prüfung blockiert (Wowhead 403/500), Ingame unbekannt",
}


def classify(iid):
    causes = []
    row = v2.get(iid)
    if row is not None:
        causes.append("B")
        if "unc=true" in row:
            causes.append("F")
    elif iid in v3_new:
        causes.append("A")
    elif iid in vendor_proven:
        causes.append("G" if iid in registry else "D")
    else:
        c = cats(iid)
        sp = sparse.get(iid) or {}
        if any(x in DROP_CATS for x in c) or everloot.get(iid) or spy_boss.get(iid):
            causes.append("C")
        elif sp.get("buy", 0) > 0:
            causes.append("E")
        else:
            causes.append("H")
    if iid not in registry and "D" not in causes:
        causes.append("D")
    if iid in (19312, 19315, 19325, 19308, 19309, 19310, 19311):
        causes.append("H")  # Wowhead Forever 500 / Classic 403 for the reference set (documented)
    return causes


def record(iid, why):
    sp = sparse.get(iid)
    c = classify(iid)
    v3row = None
    if iid in v3_new:
        v3row = next(x for x in new_lines if x.startswith(f"P[{iid}]="))
    elif iid in v2:
        v3row = f"P[{iid}]={{{v2[iid]}}}"
    status = ("korrigiert_forever_itemsparse_buyprice_mit_haendlerbeleg" if iid in v3_new else
              "bereits_belegt_v2" if iid in v2 else "kein_preis_belegt")
    return {
        "itemId": iid, "why_sampled": why, "name_enUS_itemsparse": sp["name"] if sp else None,
        "toxiqloot": {"in_registry": iid in registry, "categories": cats(iid), "entries": registry.get(iid, [])[:6]},
        "v2_row": v2.get(iid), "v3_row": v3row,
        "spyglass": spy_list.get(iid, []), "spyglass_bossloot_encounter_keys": spy_boss.get(iid, []),
        "att_vendor": att_vendor.get(iid, [])[:8], "att_listed_anywhere": iid in att_any,
        "tradebook_scans": [{"npc": n, "p": (int(p) if p is not None else None), "tokenCost": c is not None}
                            for n, p, c in tb_scan.get(iid, [])][:8],
        "atlasloot_pvp_listed": iid in al_pvp_ids, "everloot_drops": everloot.get(iid, [])[:5],
        "itemsparse": sp,
        "wowhead": ({"classic": "WebFetch 403", "forever": "WebFetch 500", "classic_comment": "45 gold (WebSearch-Kommentar)"}
                    if iid in AV_REF else {"status": "nicht abgefragt (kein Massen-Scraping)"}),
        "cause_primary": c[0], "causes": c, "evidence_status": status,
    }


samples = [(i, "AV-Referenz") for i in AV_REF] + [(i, "AB-Referenz") for i in AB_REF] + \
          [(i, "Gegenbeweis v2 mit Preis") for i in COUNTER_REF]
seen = {i for i, _ in samples}
by_cat = defaultdict(list)
for iid in sorted(registry):
    for c in cats(iid):
        by_cat[c].append(iid)
for c in sorted(by_cat):
    picks = {"v2": [], "v3": [], "none": []}
    for iid in by_cat[c]:
        k = "v2" if iid in v2 else "v3" if iid in v3_new else "none"
        if len(picks[k]) < 3 and iid not in seen:
            picks[k].append(iid)
            seen.add(iid)
    for k, lst in picks.items():
        samples += [(i, f"Stichprobe {c} ({k})") for i in lst]

records = [record(i, w) for i, w in samples]

cause_counts = Counter()
cause_by_cat = defaultdict(Counter)
for iid in registry:
    p = classify(iid)[0]
    cause_counts[p] += 1
    for c in cats(iid):
        cause_by_cat[c][p] += 1
not_in_reg_vendor = sorted(i for i in vendor_proven if i not in registry and i not in v2)

ids_doc = {
    "generated": "2026-11-23", "ingame": "UNKNOWN",
    "fields": {
        "itemId": "Item-ID", "why_sampled": "Grund der Auswahl", "name_enUS_itemsparse": "Name laut Forever-ItemSparse",
        "toxiqloot": "Registry-Zugehörigkeit (Kategorie|Eintrag|Gruppe|Status)", "v2_row": "Zeile in VendorBuyPrices_v2",
        "v3_row": "Zeile in VendorBuyPrices_v3", "spyglass": "Spyglass AddListLoot-Zeilen (file, standing, side, costs)",
        "spyglass_bossloot_encounter_keys": "Spyglass AddBossLoot-Schlüssel = Encounter-/Journal-ID, KEINE NPC-ID",
        "att_vendor": "ATT i() unter n(VENDORS)>n(NPC) (npc, fac, file, cost vorhanden?)",
        "tradebook_scans": "Tradebook CommunityVendors (npc, p=Grundpreis vor Rufrabatt, tokenCost)",
        "atlasloot_pvp_listed": "AtlasLootClassic_PvP data.lua enthält die ID", "everloot_drops": "Everloot Drop-Beziehungen",
        "itemsparse": "Forever-Client buy/sell/stack/minFac/minRep", "wowhead": "Zugriffsstatus",
        "cause_primary": "Hauptursache A–H", "causes": "alle zutreffenden Ursachen", "evidence_status": "Nachweisstatus",
    },
    "causes": CAUSE_DE,
    "cause_counts_registry_items_primary": dict(sorted(cause_counts.items())),
    "cause_counts_by_category": {c: dict(sorted(v.items())) for c, v in sorted(cause_by_cat.items())},
    "vendor_proven_not_in_registry_not_in_v2": {"count": len(not_in_reg_vendor), "sample": not_in_reg_vendor[:30]},
    "records": records,
}
OUT_IDS.write_text(json.dumps(ids_doc, indent=1, ensure_ascii=False, default=str), encoding="utf-8")

new_by_cat = Counter()
for iid in v3_new:
    for c in cats(iid):
        new_by_cat[c] += 1
src_doc = {
    "generated": "2026-11-23",
    "itemsparse": {"path": str(SPARSE.relative_to(ROOT)), "rows": len(sparse)},
    "tradebook": {"path": str(TB.relative_to(ROOT)), "vendors": tb_vendor_count,
                  "items": len(tb_scan), "vs_itemsparse_buyprice": dict(tb_vs_sparse),
                  "vs_itemsparse_by_npc_kind": {k: dict(v) for k, v in tb_by_npc.items()},
                  "ratio_tradebook_div_sparse_when_differs": {str(k): v for k, v in tb_ratios.most_common(25)},
                  "mismatch_sample_below": tb_mismatch, "over_sparse_all": tb_over,
                  "items_with_token_cost": len(tb_token_items)},
    "spyglass": {"files": len(spy_files), "file_errors": spy_file_errors,
                 "list_stats": {k: dict(v) for k, v in sorted(spy_stats.items())},
                 "bossloot_items": len(spy_boss), "list_items": len(spy_list)},
    "att": {"files_parsed": att_files, "errors": att_errors, "items_seen": len(att_any),
            "vendor_items": len(att_vendor),
            "vendor_items_with_cost": sum(1 for v in att_vendor.values() if any(x["cost"] for x in v)),
            "vendor_items_without_any_cost": sum(1 for v in att_vendor.values() if not any(x["cost"] for x in v))},
    "atlasloot_pvp": {"path": str(AL_PVP), "exists": AL_PVP.exists(), "item_ids": len(al_pvp_ids),
                      "price_extra_money": al_pvp_money},
    "everloot": {"items": len(everloot)},
    "registry": {"items": len(registry)},
    "v2": {"rows": len(v2)},
    "v3": {"new_rows": len(v3_new), "rows_total": len(v2) + len(v3_new), "skipped": dict(skip),
           "skipped_sample": {k: v[:20] for k, v in skip_ids.items()}, "new_by_category": dict(new_by_cat),
           "new_src_counts": dict(Counter(n["src"] for n in v3_new.values())),
           "new_with_stack": sum(1 for n in v3_new.values() if n["stack"] > 1),
           "new_with_rep": dict(Counter(n["rep"] for n in v3_new.values() if n["rep"]))},
}
OUT_SRC.write_text(json.dumps(src_doc, indent=1, ensure_ascii=False, default=str), encoding="utf-8")
print(json.dumps({k: src_doc[k] for k in ("tradebook", "att", "v3")}, indent=1, ensure_ascii=False, default=str)[:6000])
print("CAUSES", dict(sorted(cause_counts.items())))
print("CAUSES_BY_CAT", {c: dict(v) for c, v in cause_by_cat.items()})
