# -*- coding: utf-8 -*-
"""Phase 4 validators for Forever profession overlay + PvP complete modules."""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")


def main() -> int:
    fail = 0
    classic = (ROOT / "Data" / "ProfessionDB.lua").read_text(encoding="utf-8")
    forever = (ROOT / "Data" / "ProfessionDB_Forever.lua").read_text(encoding="utf-8")
    c = {int(m.group(1)) for m in re.finditer(r"P\[(\d+)\]\s*=", classic)}
    f = {int(m.group(1)) for m in re.finditer(r"F\[(\d+)\]\s*=", forever)}
    print(f"ProfessionDB classic={len(c)} forever_overlay={len(f)} union={len(c|f)}")

    craft_spells = set()
    for p in (ROOT / "Data" / "Crafting").glob("*.lua"):
        craft_spells.update(int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", p.read_text(encoding="utf-8")))
    missing = sorted(craft_spells - c - f)
    print(f"crafting spells={len(craft_spells)} unresolved={len(missing)}")
    if missing:
        print("FAIL unresolved", missing[:30])
        fail += 1
    else:
        print("OK all crafting spellIds resolve via classic|forever")

    # Forever high IDs should come from forever overlay
    high = {s for s in craft_spells if s >= 1_000_000}
    high_miss = sorted(high - f - c)
    print(f"forever-range spells in crafting={len(high)} unresolved={len(high_miss)}")
    if high_miss:
        print("FAIL high", high_miss[:20])
        fail += 1

    armor = ROOT / "Data" / "PvP" / "ForeverArmor_complete.lua"
    weapons = ROOT / "Data" / "PvP" / "ForeverWeapons_complete.lua"
    a = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", armor.read_text(encoding="utf-8"))]
    w = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", weapons.read_text(encoding="utf-8"))]
    print(f"PvP ForeverArmor_complete rows={len(a)} unique={len(set(a))}")
    print(f"PvP ForeverWeapons_complete rows={len(w)} unique={len(set(w))}")
    if len(set(a)) < 100:
        print("FAIL armor unique too low")
        fail += 1
    else:
        print("OK armor coverage expanded")

    toc = (ROOT / "TOXIQLOOT.toc").read_text(encoding="utf-8")
    for needle in [
        "ProfessionDB_Forever.lua",
        "ForeverArmor_complete.lua",
        "ForeverWeapons_complete.lua",
        "Main-nav2.lua",
    ]:
        ok = needle.replace("\\", "/") in toc.replace("\\", "/") or needle in toc
        print(("OK" if ok else "FAIL") + f" toc {needle}")
        if not ok:
            fail += 1

    ui = (ROOT / "UI" / "Main-nav2.lua").read_text(encoding="utf-8")
    for needle in ["ResetItemListState", "Exclusive bind", "Dock to the right"]:
        ok = needle in ui
        print(("OK" if ok else "FAIL") + f" ui {needle}")
        if not ok:
            fail += 1

    print("---")
    print("PASS" if fail == 0 else f"FAIL ({fail})")
    return 0 if fail == 0 else 1


if __name__ == "__main__":
    sys.exit(main())
