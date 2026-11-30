# -*- coding: utf-8 -*-
"""Offline smoke: Herstellbare Sets V1 (Katalog + TOC + ProfessionDB-Belege)."""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ok = True


def fail(msg: str) -> None:
    global ok
    ok = False
    print("FAIL", msg)


def read(rel: str) -> str:
    return (ROOT / rel).read_text(encoding="utf-8", errors="replace")


# --- TOC wiring ---
for toc in ("TOXIQLOOT.toc", "TOXIQLOOT_Forever.toc"):
    t = read(toc)
    if "Services\\CraftableSets.lua" not in t and "Services/CraftableSets.lua" not in t:
        fail(f"{toc}: missing Services\\CraftableSets.lua")
    if "CraftableSets_v1.lua" not in t:
        fail(f"{toc}: missing CraftableSets_v1.lua")

# --- Service API ---
svc = read("Services/CraftableSets.lua")
for needle in (
    "RegisterCraftableSets",
    'CRAFTABLE_SETS_CATEGORY = "craftablesets"',
    '"CraftableSets_Blacksmithing"',
    "craftset_",
    "BuildIndexes",
):
    if needle not in svc:
        fail(f"CraftableSets.lua missing {needle}")
# UX Variante A: no collections entry, no injection into profession entries
for needle in ('category = "collections"', "injectProfessionSets()"):
    if needle in svc:
        fail(f"CraftableSets.lua still contains {needle}")
nav = read("Services/Nav.lua")
if '"craftablesets"' not in nav or 'craftablesets = "Herstellbare Sets"' not in nav:
    fail("Nav.lua missing craftablesets category / label")

# --- Catalog parse ---
cat = read("Data/Crafting/CraftableSets_v1.lua")
m = re.search(r"ns\.CraftableSets\.count\s*=\s*(\d+)", cat)
if not m:
    fail("catalog missing count")
    count = 0
else:
    count = int(m.group(1))
    print(f"OK catalog count={count}")
    if count < 10:
        fail("catalog unexpectedly small")

set_ids = re.findall(r'^\s*id = "([^"]+)"', cat, re.M)
if len(set_ids) != count:
    fail(f"set id count {len(set_ids)} != declared {count}")
if len(set_ids) != len(set(set_ids)):
    fail("duplicate set ids in catalog")

spells = [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", cat)]
items = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", cat)]
print(f"OK pieces spells={len(spells)} items={len(items)}")
if not spells:
    fail("no spells in catalog")

# --- Every spell must exist in ProfessionDB or Forever ---
db_spells: set[int] = set()
for path in ("Data/ProfessionDB.lua", "Data/ProfessionDB_Forever.lua"):
    text = read(path)
    for mm in re.finditer(r"[PF]\[(\d+)\]\s*=\s*\{", text):
        db_spells.add(int(mm.group(1)))

missing = sorted({s for s in spells if s not in db_spells})
if missing:
    fail(f"{len(missing)} spells not in ProfessionDB*: {missing[:12]}")
else:
    print(f"OK all {len(set(spells))} unique spells in ProfessionDB*")

# Classic names present
for name in ("Teufelssaurier", "Imperiale Platte", "Blutreben", "Forever-Akolyten-Set"):
    if name not in cat:
        fail(f"expected set name missing: {name}")

# MiscSets / TierSets untouched (no CraftableSets bleed)
misc = read("Data/Collections/MiscSets.lua")
if "CraftableSets" in misc or "Herstellbare" in misc:
    fail("MiscSets should stay drop-set only")

print("PASS" if ok else "FAIL")
sys.exit(0 if ok else 1)
