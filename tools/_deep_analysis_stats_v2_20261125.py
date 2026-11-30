# -*- coding: utf-8 -*-
"""One-shot stats for TOXIQLOOT deep analysis v2. Read-only."""
import json
import os
import re
from collections import Counter

root = r"C:\Users\Divin\WoW Addon\TOXIQLOOT"


def read(p):
    with open(p, encoding="utf-8", errors="replace") as f:
        return f.read()


pdb = read(os.path.join(root, "Data", "ProfessionDB.lua"))
forever = read(os.path.join(root, "Data", "ProfessionDB_Forever.lua"))
classic_spells = set(int(m) for m in re.findall(r"P\[(\d+)\]\s*=", pdb))
forever_spells = set(int(m) for m in re.findall(r"F\[(\d+)\]\s*=", forever))
classic_prof = {
    int(m.group(1)): int(m.group(2))
    for m in re.finditer(r"P\[(\d+)\]\s*=\s*\{[^}]*?prof\s*=\s*(\d+)", pdb, re.S)
}
forever_prof = {
    int(m.group(1)): int(m.group(2))
    for m in re.finditer(r"F\[(\d+)\]\s*=\s*\{[^}]*?prof\s*=\s*(\d+)", forever, re.S)
}

craft_dir = os.path.join(root, "Data", "Crafting")
effects = []
by_file = Counter()
catch_spells = 0
catch_by_prof = Counter()
effect_items = set()

for fn in os.listdir(craft_dir):
    if not fn.endswith("_effects_v1.lua"):
        continue
    text = read(os.path.join(craft_dir, fn))
    spells = [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", text)]
    items = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", text)]
    by_file[fn] = len(spells)
    effect_items.update(items)
    for s in spells:
        effects.append((fn, s))
    for gm in re.finditer(
        r'\{\s*id\s*=\s*"[^"]+",\s*name\s*=\s*"([^"]+)"(.*?)(?=\{\s*id\s*=\s*"|\}\s*\}\s*\)|\Z)',
        text,
        re.S,
    ):
        name = gm.group(1)
        body = gm.group(2)
        nl = name.lower()
        if any(k in nl for k in ("unbekannt", "unknown", "weitere", "other recipes", "misc")):
            sc = len(re.findall(r"spellId\s*=\s*\d+", body))
            catch_spells += sc
            catch_by_prof[fn.replace("_effects_v1.lua", "")] += sc

effect_spells = set(s for _, s in effects)
missing_db = effect_spells - classic_spells - forever_spells
conflicts = []
for sid in classic_prof:
    if sid in forever_prof and classic_prof[sid] != forever_prof[sid]:
        conflicts.append((sid, classic_prof[sid], forever_prof[sid]))

# Classic-first wrong badge candidates: in effects under LW file but classic prof != LW(2)
# prof ids: typically 1=alchemy? need map from Profession.lua — use prior audit: LW=2? Check later.
lw_file = "Leatherworking_effects_v1.lua"
bs_file = "Blacksmithing_effects_v1.lua"
lw_spells = {s for f, s in effects if f == lw_file}
bs_spells = {s for f, s in effects if f == bs_file}
lw_classic_mismatch = [
    (s, classic_prof[s]) for s in lw_spells if s in classic_prof and classic_prof[s] != 2
]
# actually unknown mapping — dump distinct classic profs for LW effects
lw_prof_dist = Counter(classic_prof[s] for s in lw_spells if s in classic_prof)
bs_prof_dist = Counter(classic_prof[s] for s in bs_spells if s in classic_prof)

samples = [16728, 19058, 23706, 10656, 10658, 10660, 9788, 9787, 17039, 17040, 17041, 12636]
# 12636 is item — skip if not spell
sample_info = {}
for sid in samples:
    sample_info[str(sid)] = {
        "classic_prof": classic_prof.get(sid),
        "forever_prof": forever_prof.get(sid),
        "in_effects": sid in effect_spells,
        "in_classic_db": sid in classic_spells,
        "in_forever_db": sid in forever_spells,
    }

# mats sample for 16728
m167 = re.search(r"P\[16728\]\s*=\s*\{([^}]*)\}", pdb, re.S)
f167 = re.search(r"F\[16728\]\s*=\s*\{([^}]*)\}", forever, re.S)

cs = read(os.path.join(craft_dir, "CraftableSets_v1.lua"))
sets = len(re.findall(r'id\s*=\s*"craftset_', cs))
pair_count = len(re.findall(r"spellId\s*=\s*\d+", cs))

vp = read(os.path.join(root, "Data", "VendorBuyPrices_v3.lua"))
vendor_n = len(re.findall(r"P\[(\d+)\]\s*=", vp))

el = read(os.path.join(root, "Data", "LootSources_Everloot.lua"))
el_items = len(set(re.findall(r"\[(\d+)\]\s*=\s*\{", el)))

raids = []
for fn in sorted(os.listdir(os.path.join(root, "Data", "Raids"))):
    if not fn.endswith(".lua"):
        continue
    t = read(os.path.join(root, "Data", "Raids", fn))
    st = re.search(r'status\s*=\s*"(\w+)"', t)
    items = len(re.findall(r"itemId\s*=\s*\d+", t))
    raids.append({"file": fn, "status": st.group(1) if st else "?", "itemIds": items})

# Catalog + LIMITATIONS snippets
cat = read(os.path.join(root, "Data", "Catalog.lua"))
cat_ver = re.search(r'version\s*=\s*"([^"]+)"', cat)
lim_path = os.path.join(root, "docs", "LIMITATIONS.md")
lim_drop = None
if os.path.exists(lim_path):
    lim = read(lim_path)
    lim_drop = "No drop rates" in lim or "no drop rates" in lim.lower()

# GetProfessionSpell order note from source
prof_svc = read(os.path.join(root, "Services", "Profession.lua"))
get_fn = re.search(r"function ns:GetProfessionSpell\(spellId\)(.*?)end", prof_svc, re.S)
get_body = get_fn.group(1) if get_fn else ""

out = {
    "classic_spells": len(classic_spells),
    "forever_spells": len(forever_spells),
    "effect_spell_rows": len(effects),
    "effect_unique_spells": len(effect_spells),
    "effect_unique_items": len(effect_items),
    "effects_by_file": dict(by_file),
    "missing_db_spells": len(missing_db),
    "missing_db_sample": sorted(missing_db)[:30],
    "catch_spells": catch_spells,
    "catch_by_prof": dict(catch_by_prof),
    "prof_conflicts_classic_vs_forever": len(conflicts),
    "conflict_sample": conflicts[:25],
    "lw_classic_prof_dist": dict(lw_prof_dist),
    "bs_classic_prof_dist": dict(bs_prof_dist),
    "samples": sample_info,
    "p16728_classic_row": m167.group(0)[:300] if m167 else None,
    "p16728_forever_row": f167.group(0)[:300] if f167 else None,
    "craftable_sets": sets,
    "craftable_set_spell_refs": pair_count,
    "vendor_v3": vendor_n,
    "everloot_top_keys": el_items,
    "raids": raids,
    "catalog_version": cat_ver.group(1) if cat_ver else None,
    "limitations_claims_no_drop_rates": lim_drop,
    "get_profession_spell_classic_first": "ProfessionDB.spells" in get_body
    and get_body.find("ProfessionDB.spells") < get_body.find("forever"),
}

path = os.path.join(root, "docs", "_deep_analysis_stats_20261125_v2.json")
with open(path, "w", encoding="utf-8") as f:
    json.dump(out, f, indent=2, ensure_ascii=False)
print(json.dumps(out, indent=2, ensure_ascii=False)[:7000])
print("WROTE", path)
