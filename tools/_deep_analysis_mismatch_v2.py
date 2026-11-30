# -*- coding: utf-8 -*-
import json
import re

root = r"C:\Users\Divin\WoW Addon\TOXIQLOOT"
pdb = open(root + "/Data/ProfessionDB.lua", encoding="utf-8").read()
classic_prof = {
    int(m.group(1)): int(m.group(2))
    for m in re.finditer(r"P\[(\d+)\]\s*=\s*\{[^}]*?prof\s*=\s*(\d+)", pdb, re.S)
}
text = open(root + "/Data/Crafting/Leatherworking_effects_v1.lua", encoding="utf-8").read()
lw = set(int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", text))
mismatch = []
for s in sorted(lw):
    if s in classic_prof and classic_prof[s] != 3:
        m = re.search(rf"P\[{s}\]\s*=\s*\{{([^}}]*)\}}", pdb)
        mismatch.append({"spellId": s, "classic_prof": classic_prof[s], "row": m.group(0) if m else None})

cs = open(root + "/Data/Crafting/CraftableSets_v1.lua", encoding="utf-8").read()
# count set tables by id = without craftset prefix
set_ids = re.findall(r'^\s*id\s*=\s*"([^"]+)"', cs, re.M)
# exclude piece-level if any
print("set_ids", len(set_ids), set_ids[:5], "...", set_ids[-3:])
print("spell refs", len(re.findall(r"spellId\s*=\s*\d+", cs)))

# LW group names
names = re.findall(r'name\s*=\s*"([^"]+)"', text)
print("LW names count", len(names))
for n in names:
    if any(k in n.lower() for k in ("unbekannt", "weitere", "dragon", "element", "tribal", "leder", "spec", "wirkung")):
        print(" ", n)

out = {"lw_vs_classic_mismatch": mismatch, "set_ids": len(set_ids)}
path = root + "/docs/_deep_analysis_lw_mismatch_20261125_v2.json"
with open(path, "w", encoding="utf-8") as f:
    json.dump(out, f, indent=2)
print(json.dumps(out, indent=2))
print("WROTE", path)
