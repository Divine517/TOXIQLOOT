# -*- coding: utf-8 -*-
from pathlib import Path
import re
import json

root = Path(r"C:\Users\Divin\WoW Addon\_research\forever-db")

# Prefer forever.json if small enough / has sla
fj = root / "ForeverDB" / "forever.json"
print("forever.json exists", fj.exists(), "size", fj.stat().st_size if fj.exists() else 0)

for name in ["ForeverDB.lua", "ForeverDB_2.lua", "ForeverDB_3.lua", "ForeverDB_4.lua"]:
    p = root / "ForeverDB" / name
    text = p.read_text(encoding="utf-8", errors="replace")
    for needle in ['t["sla"]', "t.sla=", '["sla"]']:
        i = text.find(needle)
        if i >= 0:
            print(f"\n{name} FOUND {needle} at {i}")
            print(text[i : i + 800])
            print("---")

# Also search for SkillLineAbility-like rows near known forever spell
for sid in ("1248500", "1259349", "1263001", "1244436"):
    hits = []
    for name in ["ForeverDB.lua", "ForeverDB_2.lua", "ForeverDB_3.lua", "ForeverDB_4.lua"]:
        p = root / "ForeverDB" / name
        text = p.read_text(encoding="utf-8", errors="replace")
        for m in re.finditer(rf".{{0,80}}{sid}.{{0,120}}", text):
            hits.append((name, m.group(0)))
            if len(hits) >= 3:
                break
        if len(hits) >= 3:
            break
    print(f"\nspell {sid} hits: {len(hits)}")
    for h in hits[:3]:
        print(" ", h[0], ":", h[1][:200])
