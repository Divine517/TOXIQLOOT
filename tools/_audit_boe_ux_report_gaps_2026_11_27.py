# -*- coding: utf-8 -*-
"""Offline numbers for UX-report completeness audit (no product change)."""
import re
import csv
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
boe = (ROOT / "Data" / "World" / "BoEWeltbeute.lua").read_text(encoding="utf-8")

ids = []
cur = None
for line in boe.splitlines():
    m = re.search(r'id = "(epic|rare|uncommon)_', line)
    if m:
        cur = m.group(1)
    m = re.search(r"itemId = (\d+)", line)
    if m and cur in ("epic", "rare"):
        ids.append((int(m.group(1)), cur))

item = {}
with (ROOT / "tools" / "cache" / "wago" / "Item_1.60.1.71037.csv").open(encoding="utf-8") as f:
    for row in csv.DictReader(f):
        item[int(row["ID"])] = (
            int(row["ClassID"]),
            int(row["SubclassID"]),
            int(row["InventoryType"]),
        )

sparse = {}
with (ROOT / "tools" / "cache" / "wago" / "ItemSparse_1.60.1.71037.csv").open(encoding="utf-8") as f:
    for row in csv.DictReader(f):
        sparse[int(row["ID"])] = int(row["RequiredLevel"] or 0)

INV_NECK, INV_FINGER, INV_TRINKET, INV_SHIELD = 2, 11, 12, 14
W1 = {0, 4, 7, 13, 15}
W2 = {1, 5, 6, 8, 10}
WR = {2, 3, 16, 18, 19}


def bucket(cls, sub, inv):
    if inv in (INV_NECK, INV_FINGER, INV_TRINKET):
        return "schmuck"
    if inv == INV_SHIELD or (cls == 4 and sub == 6):
        return "distanz_schild"
    if cls == 2 and (sub in WR or inv in (15, 25, 26)):
        return "distanz_schild"
    if cls == 2 and (sub in W2 or inv == 17):
        return "zweihand"
    if cls == 2 and (sub in W1 or inv in (13, 21)):
        return "einhand"
    if cls == 2:
        return "sonst_waffe"
    return "ausruestung"


b = Counter()
bq = defaultdict(Counter)
bands = Counter()
armor_sub = Counter()
missing_sparse = 0
req0 = 0

for iid, q in ids:
    cls, sub, inv = item[iid]
    bu = bucket(cls, sub, inv)
    b[bu] += 1
    bq[bu][q] += 1
    if bu == "ausruestung" and cls == 4:
        armor_sub[{1: "stoff", 2: "leder", 3: "kette", 4: "platte"}.get(sub, f"sub{sub}")] += 1
        if inv == 16:
            armor_sub["umhang"] += 1
    if iid not in sparse:
        missing_sparse += 1
        bands["req_unknown_no_sparse"] += 1
    else:
        req = sparse[iid]
        if req == 0:
            req0 += 1
        if req <= 15:
            bands["1-15"] += 1
        elif req <= 30:
            bands["16-30"] += 1
        elif req <= 45:
            bands["31-45"] += 1
        else:
            bands["46-60"] += 1

print("epic_rare_n", len(ids))
print("buckets", dict(b))
print("bucket_by_q", {k: dict(v) for k, v in bq.items()})
print("ausruestung_armorish", dict(armor_sub))
print("bands_among_sparse", dict(bands))
print("missing_sparse", missing_sparse, "req0_in_sparse", req0)
print("current_group_headers", len(re.findall(r'id = "(?:epic|rare|uncommon)_', boe)))
