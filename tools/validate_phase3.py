#!/usr/bin/env python3
"""Phase-3 static checks: Forever remapped, shared sets, DE chrome, nav intact."""
from __future__ import annotations

import json
import re
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "Data"
NAV = ROOT / "Services" / "Nav.lua"
BASELINE = {
    "entries": 106,
    "groups": 789,
    "itemLinks": 6853,
    "uniqueItems": 5880,
}


def load_entries():
    entries = []
    for f in DATA.rglob("*.lua"):
        if f.name == "Catalog.lua":
            continue
        text = f.read_text(encoding="utf-8", errors="replace")
        if "R:Add({" not in text:
            continue
        eid = re.search(r'id\s*=\s*"([^"]+)"', text)
        cat = re.search(r'category\s*=\s*"([^"]+)"', text)
        name = re.search(r'name\s*=\s*"([^"]+)"', text)
        groups = re.findall(r'id\s*=\s*"([^"]+)"', text)
        items = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", text)]
        level = re.search(r"level\s*=\s*\{(\d+)\s*,\s*(\d+)\}", text)
        entries.append(
            {
                "file": str(f.relative_to(ROOT)),
                "id": eid.group(1) if eid else None,
                "category": cat.group(1) if cat else None,
                "name": name.group(1) if name else None,
                "groupCount": max(0, len(groups) - 1),  # first id is entry
                "items": items,
                "level": (int(level.group(1)), int(level.group(2))) if level else None,
            }
        )
    return entries


def main() -> int:
    errors = []
    warns = []
    entries = load_entries()
    by_cat = defaultdict(list)
    for e in entries:
        by_cat[e["category"]].append(e)

    # 1) No forever category
    if by_cat.get("forever"):
        errors.append(f"forever category still present: {len(by_cat['forever'])}")
    forever_dir = DATA / "Forever"
    if forever_dir.exists() and any(forever_dir.glob("*.lua")):
        errors.append("Data/Forever still contains lua modules")

    # 2) Forever content remapped
    expect_dungeons = {
        "TheHallOfThanes",
        "TheAlcazPrison",
        "TheBlackmawHold",
        "ShapersTerrace",
        "TheRuinsOfLordaeron",
        "ExcavationSiteWetlands",
        "TheCityOfDalaran",
        "TheDrownedCity",
        "TheKrolDokStronghold",
    }
    expect_raids = {"MountHyjal", "BarrowDeepsRaid", "OnyxiasLairNew"}
    expect_pvp = {"ForeverArmor", "ForeverWeapons", "ForeverMounts", "Forever_Theramore", "Forever_Darkspear"}
    dun_ids = {e["id"] for e in by_cat.get("dungeons", [])}
    raid_ids = {e["id"] for e in by_cat.get("raids", [])}
    pvp_ids = {e["id"] for e in by_cat.get("pvp", [])}
    col_ids = {e["id"] for e in by_cat.get("collections", [])}
    world_ids = {e["id"] for e in by_cat.get("world", [])}
    for x in expect_dungeons:
        if x not in dun_ids:
            errors.append(f"missing forever dungeon remap: {x}")
    for x in expect_raids:
        if x not in raid_ids:
            errors.append(f"missing forever raid remap: {x}")
    for x in expect_pvp:
        if x not in pvp_ids:
            errors.append(f"missing forever pvp remap: {x}")
    if "TarnishedUndermineReal" not in col_ids:
        errors.append("TarnishedUndermineReal not in collections")
    if "Keys" not in col_ids:
        errors.append("Keys collection missing")
    if "WorldBosses" not in world_ids:
        errors.append("WorldBosses not in world")

    # 3) Shared sets expanded (TierSets must not use setIDs as itemIds)
    tier = next((e for e in entries if e["id"] == "TierSets"), None)
    if not tier or not tier["items"]:
        errors.append("TierSets missing/empty")
    elif max(tier["items"]) < 1000:
        errors.append("TierSets still looks like set IDs, not item IDs")
    mc = next((e for e in entries if e["id"] == "MoltenCore"), None)
    if not mc or not any(i in mc["items"] for i in (16808, 16800, 16813)):
        errors.append("MoltenCore missing expanded T1 pieces")

    # 4) Nav: no forever tab
    nav = NAV.read_text(encoding="utf-8")
    if '"forever"' in nav or "forever =" in nav:
        errors.append("Nav.lua still references forever category")
    for req in ("dungeons", "raids", "crafting", "factions", "pvp", "collections", "world"):
        if f'"{req}"' not in nav:
            errors.append(f"Nav missing category {req}")

    # 5) Level sort keys present for classic + forever dungeons
    for eid in ("Ragefire", "TheHallOfThanes", "TheAlcazPrison"):
        e = next((x for x in entries if x["id"] == eid), None)
        if not e or not e["level"]:
            warns.append(f"no level range on {eid}")

    # 6) No duplicate entry ids
    ids = [e["id"] for e in entries]
    dup = {i for i in ids if ids.count(i) > 1}
    if dup:
        errors.append(f"duplicate entry ids: {sorted(dup)}")

    # 7) Counts vs baseline
    links = sum(len(e["items"]) for e in entries)
    unique = set()
    for e in entries:
        unique.update(e["items"])
    report = {
        "entries": len(entries),
        "groupsApprox": sum(e["groupCount"] for e in entries),
        "itemLinks": links,
        "uniqueItems": len(unique),
        "byCategory": {k: len(v) for k, v in sorted(by_cat.items())},
        "deltaVsBaseline": {
            "entries": len(entries) - BASELINE["entries"],
            "itemLinks": links - BASELINE["itemLinks"],
            "uniqueItems": len(unique) - BASELINE["uniqueItems"],
        },
        "errors": errors,
        "warns": warns,
    }
    out = ROOT / "tools" / "phase3_validation.json"
    out.write_text(json.dumps(report, indent=2), encoding="utf-8")
    print(json.dumps(report, indent=2))
    if errors:
        print("FAIL", len(errors), "errors")
        return 1
    print("PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
