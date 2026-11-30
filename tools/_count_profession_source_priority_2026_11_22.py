# -*- coding: utf-8 -*-
"""One-shot: per-profession source priority counts for Abschlussbericht."""
import re
from collections import defaultdict
from pathlib import Path

root = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")

spell_prof = {}
for p in (root / "Data" / "Crafting").glob("*_effects_v1.lua"):
    name = p.name.replace("_effects_v1.lua", "")
    if name.startswith("Profession"):
        continue
    text = p.read_text(encoding="utf-8", errors="replace")
    for m in re.finditer(r"\[(\d+)\]\s*=\s*\{", text):
        spell_prof[int(m.group(1))] = name

det = (root / "Data" / "Crafting" / "RecipeSourceDetails_v1.lua").read_text(
    encoding="utf-8", errors="replace"
)
entries = {}
for m in re.finditer(r"\[(\d+)\]\s*=\s*\{([^{}]*(?:\{[^{}]*\}[^{}]*)*)\}", det):
    sid = int(m.group(1))
    body = m.group(2)
    flags = set(re.findall(r"\b([a-z]{1,3})\s*=", body))
    entries[sid] = flags

stats = defaultdict(lambda: {"recipes": 0, "confirmed": 0, "historical": 0, "unknown": 0})
confirmed = set()
historical = set()
unknown = set()

for sid, prof in spell_prof.items():
    stats[prof]["recipes"] += 1
    flags = entries.get(sid)
    if not flags:
        stats[prof]["unknown"] += 1
        unknown.add(sid)
        continue
    if "v" in flags or "ts" in flags or "fq" in flags:
        stats[prof]["confirmed"] += 1
        confirmed.add(sid)
    elif flags == {"a"} or (flags <= {"a"}):
        stats[prof]["confirmed"] += 1
        confirmed.add(sid)
    elif {"u", "t", "dr", "w", "d", "q"} & flags:
        stats[prof]["historical"] += 1
        historical.add(sid)
    else:
        stats[prof]["unknown"] += 1
        unknown.add(sid)

order = [
    "Alchemy",
    "Blacksmithing",
    "Cooking",
    "Enchanting",
    "Engineering",
    "FirstAid",
    "Fishing",
    "Herbalism",
    "Leatherworking",
    "Mining",
    "RoguePoisons",
    "Skinning",
    "Tailoring",
]

print(
    "Priority: confirmed=v|ts|fq|a; historical=u|t|dr|w|d|q (no confirmed); else unknown"
)
print("Profession|recipes|confirmed|historical|unknown")
tot = [0, 0, 0, 0]
for p in order:
    s = stats[p]
    print(f"{p}|{s['recipes']}|{s['confirmed']}|{s['historical']}|{s['unknown']}")
    tot[0] += s["recipes"]
    tot[1] += s["confirmed"]
    tot[2] += s["historical"]
    tot[3] += s["unknown"]
print("TOTAL|%d|%d|%d|%d" % tuple(tot))
print("unique_spells", len(spell_prof), "with_details", len(entries))
print("sets", len(confirmed), len(historical), len(unknown))
