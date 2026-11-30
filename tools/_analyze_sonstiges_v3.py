# -*- coding: utf-8 -*-
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")

for prof in ("Engineering", "Tailoring", "Leatherworking"):
    text = (ROOT / "Data" / "Crafting" / f"{prof}_complete.lua").read_text(encoding="utf-8")
    m = re.search(r'id\s*=\s*"sonstiges"', text)
    if not m:
        print(prof, "no sonstiges")
        continue
    # stop at next top-level group OR end of groups
    rest = text[m.start() :]
    # Find closing of this group: after items = { ... }, },
    # Simpler: all spellIds until we hit a new id = " that isn't inside comments
    nxt = re.search(r'\n\s*\{\s*\n\s*id\s*=\s*"', rest[20:])
    chunk = rest if not nxt else rest[: 20 + nxt.start()]
    ids = [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", chunk)]
    print(prof, "sonstiges spells", len(ids), "min", min(ids) if ids else None, "has3920", 3920 in ids)
    # also count via groups dict style: all groups
    groups = re.findall(r'id\s*=\s*"([^"]+)"\s*,\s*\n\s*name\s*=\s*"([^"]*)"', text)
    print("  groups", groups)
