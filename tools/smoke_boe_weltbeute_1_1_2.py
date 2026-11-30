# -*- coding: utf-8 -*-
"""Offline smoke: BoE-Weltbeute wiring + WorldBosses integrity (TOXIQLOOT 1.1.2)."""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
PASS = 0
FAIL = 0


def check(name: str, ok: bool, detail: str = "") -> None:
    global PASS, FAIL
    if ok:
        PASS += 1
        print(f"PASS  {name}" + (f" — {detail}" if detail else ""))
    else:
        FAIL += 1
        print(f"FAIL  {name}" + (f" — {detail}" if detail else ""))


def ids_in(path: Path) -> list[int]:
    return [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", path.read_text(encoding="utf-8"))]


def main() -> int:
    boe = ROOT / "Data" / "World" / "BoEWeltbeute.lua"
    wb = ROOT / "Data" / "World" / "WorldBosses.lua"
    we = ROOT / "Data" / "Collections" / "WorldEpics.lua"
    toc = ROOT / "TOXIQLOOT.toc"
    toc_f = ROOT / "TOXIQLOOT_Forever.toc"
    nav = ROOT / "UI" / "Main-nav3-dyn.lua"
    nav_e = ROOT / "UI" / "Main-nav3-expand.lua"

    check("BoEWeltbeute.lua exists", boe.exists())
    check("WorldBosses.lua exists", wb.exists())
    check("WorldEpics.lua kept on disk", we.exists())

    boe_ids = ids_in(boe)
    wb_ids = ids_in(wb)
    we_ids = set(ids_in(we))
    boe_set = set(boe_ids)
    wb_set = set(wb_ids)

    check("BoE unique count", len(boe_set) == 2584, f"{len(boe_set)}")
    check("BoE no internal dupes", len(boe_ids) == len(boe_set), f"occ={len(boe_ids)} uniq={len(boe_set)}")
    check("WorldBosses unique 62", len(wb_set) == 62, f"{len(wb_set)}")
    check("No BoE∩WorldBosses", len(boe_set & wb_set) == 0)
    check("All AtlasLoot WorldEpics in BoE", we_ids <= boe_set, f"missing={sorted(we_ids - boe_set)[:10]}")

    text = boe.read_text(encoding="utf-8")
    check("BoE category world", 'category = "world"' in text)
    check("BoE name", 'name = "BoE-Weltbeute"' in text)
    check("BoE level table", "level = { 2 }" in text)
    check("WB level table", "level = { 1 }" in wb.read_text(encoding="utf-8"))

    for qname in ("Episch ·", "Selten ·", "Ungewöhnlich ·"):
        check(f"Group prefix {qname.strip()}", qname in text)

    epic_n = len(re.findall(r'id = "epic_', text))
    rare_n = len(re.findall(r'id = "rare_', text))
    unc_n = len(re.findall(r'id = "uncommon_', text))
    check("Epic subgroups", epic_n == 12, str(epic_n))
    check("Rare subgroups", rare_n == 13, str(rare_n))
    check("Uncommon subgroups", unc_n == 34, str(unc_n))

    for tpath in (toc, toc_f):
        t = tpath.read_text(encoding="utf-8")
        check(f"{tpath.name} loads BoE", "Data\\World\\BoEWeltbeute.lua" in t)
        check(f"{tpath.name} loads WB", "Data\\World\\WorldBosses.lua" in t)
        check(
            f"{tpath.name} WorldEpics inactive",
            "# Data\\Collections\\WorldEpics.lua" in t,
        )
        # active (uncommented) WorldEpics line must not exist
        active_we = [
            ln for ln in t.splitlines()
            if "Data\\Collections\\WorldEpics.lua" in ln and not ln.strip().startswith("#")
        ]
        check(f"{tpath.name} no active WorldEpics", active_we == [], str(active_we))

    nav_t = nav.read_text(encoding="utf-8")
    check("Nav3-dyn world tree", 'e.category == "world"' in nav_t)
    nav_e_t = nav_e.read_text(encoding="utf-8")
    check("Nav3-expand world tree", 'entry.category == "world"' in nav_e_t)

    # craftable sets untouched marker
    cs = ROOT / "Data" / "Crafting" / "CraftableSets_v1.lua"
    if cs.exists():
        check("CraftableSets file present", True)
    else:
        # alternate path
        alts = list((ROOT / "Data").rglob("*CraftableSets*"))
        check("CraftableSets present somewhere", bool(alts), str(alts[:3]))

    print()
    print(f"RESULT  pass={PASS} fail={FAIL}")
    return 1 if FAIL else 0


if __name__ == "__main__":
    sys.exit(main())
