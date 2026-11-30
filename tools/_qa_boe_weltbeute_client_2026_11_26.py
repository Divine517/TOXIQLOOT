# -*- coding: utf-8 -*-
import csv
import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
boe = (ROOT / "Data" / "World" / "BoEWeltbeute.lua").read_text(encoding="utf-8")
epic, rare, unc = set(), set(), set()
cur = None
for line in boe.splitlines():
    m = re.search(r'id = "(epic|rare|uncommon)_', line)
    if m:
        cur = m.group(1)
    m = re.search(r"itemId = (\d+)", line)
    if m and cur:
        iid = int(m.group(1))
        if cur == "epic":
            epic.add(iid)
        elif cur == "rare":
            rare.add(iid)
        else:
            unc.add(iid)
allids = epic | rare | unc
print("counts", len(epic), len(rare), len(unc), "total", len(allids))

item = set()
with (ROOT / "tools" / "cache" / "wago" / "Item_1.60.1.71037.csv").open(encoding="utf-8") as f:
    for row in csv.DictReader(f):
        item.add(int(row["ID"]))
print("missing client", len(allids - item))

sparse = {}
with (ROOT / "tools" / "cache" / "wago" / "ItemSparse_1.60.1.71037.csv").open(encoding="utf-8") as f:
    for row in csv.DictReader(f):
        sparse[int(row["ID"])] = int(row["Bonding"] or 0)

in_sparse = [i for i in allids if i in sparse]
bop = [i for i in in_sparse if sparse[i] == 1]
boe_bond = [i for i in in_sparse if sparse[i] == 2]
print("sparse coverage", len(in_sparse), "explicit_bop", bop, "explicit_boe", len(boe_bond))
