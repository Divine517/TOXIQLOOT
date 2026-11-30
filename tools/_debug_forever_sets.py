# -*- coding: utf-8 -*-
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
text = (ROOT / "Data/Crafting/Blacksmithing.lua").read_text(encoding="utf-8")
m = re.search(
    r'id\s*=\s*"(forever_acolyte_s_set)"\s*,\s*name\s*=\s*"([^"]+)"\s*,\s*status\s*=\s*"[^"]+"\s*,\s*items\s*=\s*\{([^}]+)\}',
    text,
    re.S,
)
print("match", bool(m))
spells = []
if m:
    spells = [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", m.group(3))]
    print("spells", spells)

by = {}
for path in (ROOT / "Data/ProfessionDB.lua", ROOT / "Data/ProfessionDB_Forever.lua"):
    t = path.read_text(encoding="utf-8", errors="replace")
    n = 0
    for mm in re.finditer(
        r"[PF]\[(\d+)\]\s*=\s*\{\s*itemId\s*=\s*(\d+)\s*,\s*prof\s*=\s*(\d+)",
        t,
    ):
        by[int(mm.group(1))] = (int(mm.group(2)), int(mm.group(3)))
        n += 1
    print(path.name, "matches", n, "total by", len(by))

print("spell hits:")
for s in spells:
    print(" ", s, by.get(s))
