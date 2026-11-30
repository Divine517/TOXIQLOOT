# -*- coding: utf-8 -*-
"""Profession switch smoke tests (static)."""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
CRAFT = ROOT / "Data" / "Crafting"
ORDER = [
    ("Enchanting.lua", "Verzauberkunst", "Enchanting"),
    ("Fishing.lua", "Angeln", "Fishing"),
    ("FirstAid.lua", "Erste Hilfe", "FirstAid"),
    ("Leatherworking.lua", "Lederverarbeitung", "Leatherworking"),
    ("Alchemy.lua", "Alchemie", "Alchemy"),
]


def parse_entry(path: Path):
    text = path.read_text(encoding="utf-8")
    groups = []
    for gm in re.finditer(
        r'\{\s*id\s*=\s*"([^"]+)"\s*,\s*name\s*=\s*"([^"]*)"\s*,\s*status\s*=\s*"[^"]*"\s*,\s*items\s*=\s*\{(.*?)\n\s*\},',
        text,
        re.S,
    ):
        body = gm.group(3)
        spells = [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", body)]
        items = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", body)]
        groups.append({"id": gm.group(1), "name": gm.group(2), "spells": spells, "items": items})
    return groups


def forever_cover(spells: set[int]) -> tuple[int, int]:
    classic = (ROOT / "Data" / "ProfessionDB.lua").read_text(encoding="utf-8")
    forever = (ROOT / "Data" / "ProfessionDB_Forever.lua").read_text(encoding="utf-8")
    c = {int(m.group(1)) for m in re.finditer(r"P\[(\d+)\]\s*=", classic)}
    f = {int(m.group(1)) for m in re.finditer(r"F\[(\d+)\]\s*=", forever)}
    have = spells & (c | f)
    return len(have), len(spells)


def main() -> int:
    fail = 0
    fishing_pole = set()
    enchant_spells = set()

    for fname, label, _eid in ORDER:
        groups = parse_entry(CRAFT / fname)
        total = sum(len(g["spells"]) + len(g["items"]) for g in groups)
        print(f"OK parse {label}: {len(groups)} groups, {total} rows")
        if total == 0:
            print(f"FAIL empty parse {label}")
            fail += 1
        all_spells = set()
        for g in groups:
            all_spells.update(g["spells"])
            if fname == "Fishing.lua" and g["id"] == "fishing_pole":
                fishing_pole = set(g["items"])
            if fname == "Enchanting.lua":
                enchant_spells.update(g["spells"])
            print(f"  BIND {label} › {g['name']}: {len(g['spells'])+len(g['items'])} rows")
        if all_spells:
            have, need = forever_cover(all_spells)
            print(f"  PDB cover {label}: {have}/{need}")
            if have < need:
                print(f"FAIL incomplete profession cover {label}")
                fail += 1

    # Cross-contamination on data level
    for fname, label, _ in ORDER:
        if fname == "Fishing.lua":
            continue
        groups = parse_entry(CRAFT / fname)
        for g in groups:
            leak = set(g["items"]) & fishing_pole
            if leak:
                print(f"FAIL fishing_pole items in {label}/{g['name']}: {sorted(leak)[:5]}")
                fail += 1
            leak_s = set(g["spells"]) & enchant_spells
            if leak_s and fname != "Enchanting.lua":
                # shared IDs would be data bug
                print(f"FAIL enchant spells in {label}/{g['name']}: {sorted(leak_s)[:5]}")
                fail += 1

    ui = (ROOT / "UI" / "Main-nav2.lua").read_text(encoding="utf-8")
    for needle, label in [
        ("function UI:ResetItemListState()", "ResetItemListState"),
        ("Exclusive bind:", "PaintItems exclusive"),
        ("Dock to the right of the content pane", "mats dock"),
        ("ns.ProfessionDB.forever", "Profession forever merge ref"),
    ]:
        # forever merge is in Profession.lua
        if needle.startswith("ns.ProfessionDB.forever"):
            prof = (ROOT / "Services" / "Profession.lua").read_text(encoding="utf-8")
            ok = "forever.spells" in prof
        else:
            ok = needle in ui
        print(("OK" if ok else "FAIL") + f" {label}")
        if not ok:
            fail += 1

    # TOC loads forever overlay
    toc_ok = False
    for toc in ROOT.glob("*.toc"):
        if "ProfessionDB_Forever.lua" in toc.read_text(encoding="utf-8"):
            toc_ok = True
    print(("OK" if toc_ok else "FAIL") + " TOC ProfessionDB_Forever")
    if not toc_ok:
        fail += 1

    print("---")
    print("PASS" if fail == 0 else f"FAIL ({fail})")
    return 0 if fail == 0 else 1


if __name__ == "__main__":
    sys.exit(main())
