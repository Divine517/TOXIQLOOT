"""Build Data/VendorBuyPrices_v1.lua – scanned vendor BUY prices (never client sell prices).

Source: Tradebook (MIT, Decoupled Lane Studio) Data/CommunityVendors.lua, local copy under
tools/_external_data_2026-11-22/Tradebook-Data/. Item cost fields there:
  p = buy price in COPPER (the header comment "gold" is wrong: p=536 is 5s 36c),
  c = "currency:3402:N" = N Merchant's Favor (same values as fv= in RecipeSourceDetails_v1).
Entries without p and without c (e.g. {s=-1}) carry no price and are skipped.
Kept: item ids referenced anywhere in TOXIQLOOT Data/ + DB/ (Registry, loot, ProfessionDB,
FactionTags, ...) or recipe items from Tradebook RecipeItems.lua.
Usage: py tools/build_vendor_buy_prices_2026_11_22.py
"""
import collections
import json
import pathlib
import re

root = pathlib.Path(__file__).resolve().parents[1]
tb = root / "tools/_external_data_2026-11-22/Tradebook-Data"
out_lua = root / "Data/VendorBuyPrices_v1.lua"
out_json = root / "tools/vendor_buy_prices_2026_11_22.json"
FAVOR_CURRENCY = 3402

vendors_src = (tb / "CommunityVendors.lua").read_text(encoding="utf-8")
recipe_src = (tb / "RecipeItems.lua").read_text(encoding="utf-8")

recipe_items = {int(a): int(b) for a, b in re.findall(r"^\[(\d+)\]=(\d+),", recipe_src, re.M)}

copper = collections.defaultdict(list)  # itemId -> [copper per vendor]
favor = collections.defaultdict(list)
npcs = collections.defaultdict(set)
price_lines = 0
for line in vendors_src.splitlines():
    m = re.match(r"^\[(\d+)\]=\{", line)
    if not m:
        continue
    npc = int(m.group(1))
    items = line[line.find("items={") + 7:]
    for iid, body in re.findall(r"\[(\d+)\]=\{([^{}]*)\}", items):
        iid = int(iid)
        pm = re.search(r"(?:^|,)p=(\d+)", body)
        cm = re.search(r'c="currency:(\d+):(\d+)"', body)
        if pm:
            copper[iid].append(int(pm.group(1)))
            npcs[iid].add(npc)
            price_lines += 1
        if cm and int(cm.group(1)) == FAVOR_CURRENCY:
            favor[iid].append(int(cm.group(2)))
            npcs[iid].add(npc)

skip = {out_lua.resolve()}
ref = set()
for f in list((root / "Data").rglob("*.lua")) + list((root / "DB").rglob("*.lua")):
    if f.resolve() in skip:
        continue
    ref.update(int(t) for t in re.findall(r"(?<![\w.])(\d{2,7})(?![\w.])", f.read_text(encoding="utf-8", errors="ignore")))


def keep(iid):
    return iid in ref or iid in recipe_items


rows = {}
for iid in sorted(set(copper) | set(favor)):
    if not keep(iid):
        continue
    r = {}
    if copper.get(iid):
        lo, hi = min(copper[iid]), max(copper[iid])
        if lo == hi:
            r["copper"] = lo
        else:
            r["copperMin"], r["copperMax"] = lo, hi
    if favor.get(iid):
        lo, hi = min(favor[iid]), max(favor[iid])
        if lo == hi:
            r["favor"] = lo
        else:
            r["favorMin"], r["favorMax"] = lo, hi
    r["n"] = len(npcs[iid])
    rows[iid] = r

recipe_by_spell = {}
for ri, sid in recipe_items.items():
    if ri in rows:
        recipe_by_spell.setdefault(sid, ri)


def lua_row(r):
    keys = ("copper", "copperMin", "copperMax", "favor", "favorMin", "favorMax", "n")
    return "{" + ",".join(f"{k}={r[k]}" for k in keys if k in r) + "}"


lines = [
    "--[[ TOXIQLOOT – Kaufpreise von Händlern (offline, gescannt).",
    "  Quelle: Tradebook (MIT, Decoupled Lane Studio) – CommunityVendors (Forever-Händlerfenster-Scans),",
    "  RecipeItems (Rezeptgegenstand -> Rezept-Zauber). KEINE Client-Verkaufspreise.",
    "  copper=einheitlicher Kaufpreis in Kupfer; copperMin/copperMax=Händler uneinig (z. B. Ruf-Rabatt);",
    "  favor/favorMin/favorMax=Kosten in Händlergunst (Merchant's Favor, currency 3402); n=Anzahl Händler.",
    "  tools/build_vendor_buy_prices_2026_11_22.py",
    "]]",
    "local _, ns = ...",
    "local P = {}",
    "ns.VendorBuyPrices = {",
    "  byItem = P,",
    "  recipeItemBySpell = {},",
    '  attribution = { credit = "Tradebook (Decoupled Lane Studio) CommunityVendors", licence = "MIT" },',
    "}",
    "local R = ns.VendorBuyPrices.recipeItemBySpell",
]
for iid, r in rows.items():
    lines.append(f"P[{iid}]={lua_row(r)}")
for sid in sorted(recipe_by_spell):
    lines.append(f"R[{sid}]={recipe_by_spell[sid]}")
out_lua.write_text("\n".join(lines) + "\n", encoding="utf-8")

stats = {
    "price_lines_copper": price_lines,
    "unique_items_copper": len(copper),
    "unique_items_favor": len(favor),
    "items_differing_copper": sum(1 for v in copper.values() if min(v) != max(v)),
    "kept_items": len(rows),
    "kept_copper_single": sum(1 for r in rows.values() if "copper" in r),
    "kept_copper_range": sum(1 for r in rows.values() if "copperMin" in r),
    "kept_favor": sum(1 for r in rows.values() if "favor" in r or "favorMin" in r),
    "dropped_not_referenced": len(set(copper) | set(favor)) - len(rows),
    "recipe_spells_with_priced_item": len(recipe_by_spell),
}
out_json.write_text(json.dumps(stats, indent=2), encoding="utf-8")
print(json.dumps(stats, indent=2))
