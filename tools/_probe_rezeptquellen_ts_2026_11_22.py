"""Probe: how many community trainers list a given recipe name (debug for ts counts)."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import build_recipe_source_details_2026_11_22 as b  # noqa: E402

ct = b.lua_assign(b.ext("CommunityTrainers.lua"), "ns.CommunityTrainers")
print("trainers parsed:", len(ct))
lw = [k for k, r in ct.items() if r.get("skill") == 165]
print("LW trainers:", len(lw), sorted(lw))
for k in sorted(lw):
    names = [str(s).split("|", 1)[0] for s in ct[k].get("services") or []]
    print(k, ct[k].get("name"), len(names), "Handstitched Leather Boots" in names)
