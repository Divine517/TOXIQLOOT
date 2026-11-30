# -*- coding: utf-8 -*-
"""Reclassify Alchemy Sonstiges into existing fach groups (v3b)."""
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
SRC = ROOT / "Data/Crafting/Alchemy_complete_v3.lua"
OUT = ROOT / "Data/Crafting/Alchemy_complete_v3.lua"

text = SRC.read_text(encoding="utf-8")
# load names
import csv
names = {}
with open(ROOT / "tools/cache/wago/SpellName_1.60.1.71037.csv", encoding="utf-8", newline="") as f:
    for r in csv.DictReader(f):
        try:
            names[int(r["ID"])] = (r.get("Name_lang") or "").lower()
        except Exception:
            pass

parts = list(re.finditer(r'\{\s*\n\s*id\s*=\s*"([^"]+)"\s*,\s*name\s*=\s*"([^"]*)"', text))
groups = []
for i, m in enumerate(parts):
    gid, gname = m.group(1), m.group(2)
    if gid == "Alchemy":
        continue
    chunk = text[m.start() : parts[i + 1].start() if i + 1 < len(parts) else len(text)]
    spells = [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", chunk)]
    groups.append([gid, gname, spells])

sonst = []
kept = []
for g in groups:
    if g[0] == "sonstiges":
        sonst = g[2]
    else:
        kept.append(g)

def classify(sid: int) -> str:
    n = names.get(sid, "")
    if any(k in n for k in ("flask", "fläsch", "flaesch", "destillat")):
        return "flaeschchen"
    if any(k in n for k in ("transmute", "transmut")):
        return "transmutationen"
    if "mana" in n and any(k in n for k in ("potion", "trank", "draught")):
        return "heil_und_manatraenke"
    if any(k in n for k in ("heal", "heil", "rejuven", "renewal", "living action", "free action", "freiheit")):
        return "heil_und_manatraenke"
    if any(k in n for k in ("resist", "protection", "schutz", "absorption", "steinschutz")):
        return "schutztraenke"
    if any(k in n for k in ("agility", "strength", "intellect", "spirit", "stamina", "defense", "fortitude", "mongoose", "giants", "troll", "wisdom", "greater armor")):
        return "attributelixiere"
    if "elixir" in n or "elixier" in n:
        return "elixiere"
    if any(k in n for k in ("oil", "öl", "oel")):
        return "oele_und_sonstiges"
    if any(k in n for k in ("potion", "trank", "draught", "serum", "antidote", "shadow oil", "frost oil")):
        return "nutztraenke"
    return "sonstiges"

buckets = {g[0]: list(g[2]) for g in kept}
leftover = []
for sid in sonst:
    gid = classify(sid)
    if gid in buckets:
        buckets[gid].append(sid)
    else:
        leftover.append(sid)

# rebuild lua from original header
header = text.split("groups = {", 1)[0] + "groups = {\n"
body = []
for gid, gname, _ in kept:
    spells = sorted(set(buckets[gid]))
    body.append("    {")
    body.append(f'      id = "{gid}",')
    body.append(f'      name = "{gname}",')
    body.append('      status = "confirmed",')
    body.append("      items = {")
    for sid in spells:
        body.append(f'        {{ spellId = {sid}, status = "confirmed" }},')
    body.append("      },")
    body.append("    },")
if leftover:
    body.append("    {")
    body.append('      id = "sonstiges",')
    body.append('      name = "Sonstiges",')
    body.append('      status = "confirmed",')
    body.append("      items = {")
    for sid in sorted(set(leftover)):
        body.append(f'        {{ spellId = {sid}, status = "confirmed" }},')
    body.append("      },")
    body.append("    },")
OUT.write_text(header + "\n".join(body) + "\n  },\n})\n", encoding="utf-8")
print("alchemy sonstiges", len(sonst), "->", len(leftover))
