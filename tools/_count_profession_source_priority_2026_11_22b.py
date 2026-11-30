# -*- coding: utf-8 -*-
"""Per-profession source priority counts for Abschlussbericht (final)."""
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
    for m in re.finditer(r"spellId\s*=\s*(\d+)", text):
        spell_prof[int(m.group(1))] = name

det = (root / "Data" / "Crafting" / "RecipeSourceDetails_v1.lua").read_text(
    encoding="utf-8", errors="replace"
)
entries = {}
for m in re.finditer(r"^D\[(\d+)\]=\{(.+)\}$", det, re.M):
    sid = int(m.group(1))
    body = m.group(2)
    flags = set(re.findall(r"\b([a-z]{1,3})\s*=", body))
    entries[sid] = flags

stats = defaultdict(lambda: {"recipes": 0, "confirmed": 0, "historical": 0, "unknown": 0})

for sid, prof in spell_prof.items():
    stats[prof]["recipes"] += 1
    flags = entries.get(sid)
    if not flags:
        stats[prof]["unknown"] += 1
        continue
    # confirmed: Forever-checked vendor/drop/quest, trainer seen in Forever window, or auto-learned
    if {"v", "ts", "fq", "fd"} & flags or flags <= {"a"} or flags == {"a"}:
        stats[prof]["confirmed"] += 1
    elif {"u", "t", "dr", "w", "d", "q", "c"} & flags:
        stats[prof]["historical"] += 1
    else:
        # x=not in forever alone, or unknown markers
        stats[prof]["unknown"] += 1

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
labels = {
    "Alchemy": "Alchemie",
    "Blacksmithing": "Schmiedekunst",
    "Cooking": "Kochkunst",
    "Enchanting": "Verzauberkunst",
    "Engineering": "Ingenieurskunst",
    "FirstAid": "Erste Hilfe",
    "Fishing": "Angeln",
    "Herbalism": "Kraeuterkunde",
    "Leatherworking": "Lederverarbeitung",
    "Mining": "Bergbau",
    "RoguePoisons": "Schurkengifte",
    "Skinning": "Kuerschnererei",
    "Tailoring": "Schneiderei",
}

print(
    "Priority: confirmed=v|ts|fq|fd|a; historical=u|t|dr|w|d|q|c without confirmed; else unknown/no details"
)
print("Beruf|Rezepte|Konkret bestaetigt|Historisch/abgeleitet|Unbekannt")
tot = [0, 0, 0, 0]
for p in order:
    s = stats[p]
    print(
        "%s|%d|%d|%d|%d"
        % (labels[p], s["recipes"], s["confirmed"], s["historical"], s["unknown"])
    )
    tot[0] += s["recipes"]
    tot[1] += s["confirmed"]
    tot[2] += s["historical"]
    tot[3] += s["unknown"]
print("Summe|%d|%d|%d|%d" % tuple(tot))
print("unique_spells", len(spell_prof), "with_details", len(entries))
