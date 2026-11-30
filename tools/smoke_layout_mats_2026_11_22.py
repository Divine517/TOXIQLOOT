# -*- coding: utf-8 -*-
import re
import sys
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
fail = 0

ui = (ROOT / "UI" / "Main-nav2-dyn.lua").read_text(encoding="utf-8")
for needle, label in [
    ("function UI:RelayoutLists()", "RelayoutLists"),
    ("OnSizeChanged", "OnSizeChanged"),
    ("function UI:PaintRowMats", "PaintRowMats"),
    ("ROWS_MAX", "ROWS_MAX"),
    ("SetClipsChildren", "clipsChildren"),
]:
    ok = needle in ui
    print(("OK" if ok else "FAIL") + f" UI {label}")
    fail += 0 if ok else 1

# no bare ROWS/GROUPS identifiers left
bare = re.findall(r"(?<![A-Z_])ROWS(?!_MAX)|(?<![A-Z_])GROUPS(?!_MAX)", ui)
# filter comment seed lines? 
if bare:
    print("FAIL bare ROWS/GROUPS", bare[:5])
    fail += 1
else:
    print("OK no bare ROWS/GROUPS")

toc = (ROOT / "TOXIQLOOT.toc").read_text(encoding="utf-8")
for needle in ["Main-nav2-dyn.lua", "Enchanting_complete.lua", "Items_RequestGuard.lua", "ProfessionDB_Forever.lua"]:
    ok = needle in toc
    print(("OK" if ok else "FAIL") + f" toc {needle}")
    fail += 0 if ok else 1
if "Data\\Crafting\\Enchanting.lua\n" in toc.replace("/", "\\") and "Enchanting_complete" in toc:
    # old Enchanting.lua should be skipped
    if re.search(r"Crafting\\Enchanting\.lua\s*$", toc, re.M):
        print("FAIL old Enchanting.lua still in TOC")
        fail += 1
    else:
        print("OK old Enchanting.lua not loaded")

enc = (ROOT / "Data" / "Crafting" / "Enchanting_complete.lua").read_text(encoding="utf-8")
spells = set(map(int, re.findall(r"spellId\s*=\s*(\d+)", enc)))
print(f"OK Enchanting_complete spells={len(spells)}")
if "forever_enchanting" in enc.lower():
    print("FAIL forever band groups still present")
    fail += 1
else:
    print("OK forever bands folded into slots")

# Profession cover for new spells
classic = {int(m.group(1)) for m in re.finditer(r"P\[(\d+)\]\s*=", (ROOT / "Data" / "ProfessionDB.lua").read_text(encoding="utf-8"))}
forever = {int(m.group(1)) for m in re.finditer(r"F\[(\d+)\]\s*=", (ROOT / "Data" / "ProfessionDB_Forever.lua").read_text(encoding="utf-8"))}
miss = sorted(spells - classic - forever)
print(f"PDB cover enchant {len(spells - set(miss))}/{len(spells)} missing={len(miss)}")
if miss:
    print("FAIL", miss[:15])
    fail += 1
else:
    print("OK all Enchanting_complete spells resolve")

print("---")
print("PASS" if fail == 0 else f"FAIL ({fail})")
sys.exit(0 if fail == 0 else 1)
