"""Emit ForeverArmor_complete_algap_2026_11_30.lua = complete + AL Misc gap IDs."""
from pathlib import Path
import re

src = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT\Data\PvP\ForeverArmor_complete.lua")
out = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT\Data\PvP\ForeverArmor_complete_algap_2026_11_30.lua")
t = src.read_text(encoding="utf-8")
# Replace header/source and append misc group before closing })
t2 = t.replace(
    "tools/extract_al_forever_pvp_v2.py — no invented IDs.",
    "prior complete + AL data.lua ForeverArmor Misc gapfill 2026-11-30 — no invented IDs.",
).replace(
    'source = "AtlasLoot Classic Forever PvP CreatePVPPage (GPLv2)",',
    'source = "AtlasLoot Classic Forever PvP CreatePVPPage + data.lua Misc gapfill (GPLv2)",',
)
# IDs to ensure present
need = [272698, 274445, 274444]
have = set(int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", t2))
add = [i for i in need if i not in have]
if not add:
    print("nothing to add")
else:
    misc_items = "\n".join(f"        {{ itemId = {i}, status = \"confirmed\" }}," for i in add)
    misc = f"""
    {{
      id = \"misc_al_gap\",
      name = \"Sonstiges (AL)\",
      status = \"confirmed\",
      items = {{
{misc_items}
      }},
    }},
"""
    # insert before final `  },\n})` of groups
    idx = t2.rfind("  },\n})")
    if idx < 0:
        raise SystemExit("cannot find groups end")
    t2 = t2[:idx] + misc + t2[idx:]

out.write_text(t2, encoding="utf-8", newline="\n")
print("wrote", out, "added", add, "total_ids", len(set(re.findall(r"itemId\\s*=\\s*(\\d+)", t2))))
