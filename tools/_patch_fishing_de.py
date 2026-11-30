# -*- coding: utf-8 -*-
"""German labels for Fishing groups (in-place; TOC already loads Fishing.lua)."""
from pathlib import Path

p = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT\Data\Crafting\Fishing.lua")
t = p.read_text(encoding="utf-8")
repls = [
    ('name = "Fishing Pole"', 'name = "Angeln"'),  # wait - group name
]
# More precise:
t2 = t
t2 = t2.replace('id = "fishing_pole",\n      name = "Fishing Pole"', 'id = "fishing_pole",\n      name = "Angelruten"')
t2 = t2.replace('id = "fishes",\n      name = "Fishes"', 'id = "fishes",\n      name = "Fische"')
if t2 == t:
    raise SystemExit("no changes")
p.write_text(t2, encoding="utf-8")
print("OK Fishing DE labels")
