import json
import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT\Data\Crafting")
rows = []
for eff in sorted(ROOT.glob("*_effects_v1.lua")):
    stem = eff.name.replace("_effects_v1.lua", "")
    prev = ROOT / f"{stem}_complete_v3.lua"
    et = eff.read_text(encoding="utf-8")
    se = set(map(int, re.findall(r"spellId\s*=\s*(\d+)", et)))
    sp = (
        set(map(int, re.findall(r"spellId\s*=\s*(\d+)", prev.read_text(encoding="utf-8"))))
        if prev.exists()
        else set()
    )
    groups = len(re.findall(r'^\s*id = "', et, re.M)) - 1  # minus profession id
    rows.append(
        {
            "id": stem,
            "before": len(sp),
            "after": len(se),
            "lost": len(sp - se),
            "groups": max(groups, 0),
        }
    )
print(json.dumps(rows, indent=2))
(Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT\docs\_qa_profession_effects_counts_2026-11-22.json").write_text(
    json.dumps(rows, indent=2), encoding="utf-8"
))
