# -*- coding: utf-8 -*-
"""Smoke: all profession *_complete modules loaded in TOC, no EN leftovers, no dups."""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
CRAFT = ROOT / "Data" / "Crafting"
TOC = (ROOT / "TOXIQLOOT.toc").read_text(encoding="utf-8")

EXPECTED = [
    "Alchemy", "Blacksmithing", "Cooking", "Enchanting", "Engineering",
    "FirstAid", "Fishing", "Herbalism", "Leatherworking", "Mining",
    "RoguePoisons", "Skinning", "Tailoring",
]

EN_FORBIDDEN = re.compile(
    r'name\s*=\s*"(Oil|Bag|Shields|Smelting|Poisons|Special|Stamina|Intellect|'
    r'Agility|Strength|Spirit|2H Weapon|Enchant Weapon|Forever [A-Za-z]+ \d)',
    re.I,
)

ok = True


def fail(msg: str) -> None:
    global ok
    ok = False
    print("FAIL", msg)


for key in EXPECTED:
    fname = f"{key}_complete.lua"
    path = CRAFT / fname
    if not path.exists():
        fail(f"missing {fname}")
        continue
    if f"Data\\Crafting\\{fname}" not in TOC and f"Data/Crafting/{fname}" not in TOC:
        fail(f"TOC missing {fname}")
    text = path.read_text(encoding="utf-8")
    spells = [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", text)]
    if len(spells) != len(set(spells)):
        fail(f"{key}: duplicate spellIds")
    # EN leftovers in group names
    for m in EN_FORBIDDEN.finditer(text):
        fail(f"{key}: English group leftover {m.group(0)}")
    print(f"OK {key}: spells={len(set(spells))} items={len(set(re.findall(r'itemId\\s*=\\s*(\\d+)', text)))}")

# Enchanting specifics
enc = (CRAFT / "Enchanting_complete.lua").read_text(encoding="utf-8")
parts = list(re.finditer(r'id\s*=\s*"([^"]+)"\s*,\s*name\s*=\s*"([^"]*)"', enc))
buckets = {}
for i, m in enumerate(parts):
    chunk = enc[m.start() : parts[i + 1].start() if i + 1 < len(parts) else len(enc)]
    buckets[m.group(1)] = {
        "name": m.group(2),
        "ids": [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", chunk)],
    }
w = buckets.get("waffenverzauberungen", {})
z = buckets.get("zweihandwaffenverzauberungen", {})
print(f"Enchant Waffen={len(w.get('ids',[]))} Zweihand={len(z.get('ids',[]))} Sonstiges={len(buckets.get('sonstiges',{}).get('ids',[]))} Ruten={len(buckets.get('verzauberungsruten',{}).get('ids',[]))}")
if buckets.get("sonstiges", {}).get("ids"):
    print("WARN Enchanting Sonstiges not empty:", len(buckets["sonstiges"]["ids"]))
if "ProfessionSort.lua" not in TOC:
    fail("ProfessionSort not in TOC")

print("---")
print("PASS" if ok else "FAIL")
sys.exit(0 if ok else 1)
