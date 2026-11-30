#!/usr/bin/env python3
"""Fresh inventory of active TOXIQLOOT modules (master Auftrag)."""
from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
TOC = (ROOT / "TOXIQLOOT.toc").read_text(encoding="utf-8")
ACTIVE = {line.strip().replace("\\", "/") for line in TOC.splitlines() if line.strip().endswith(".lua")}


def parse_module(path: Path) -> dict:
    text = path.read_text(encoding="utf-8", errors="replace")
    item_ids = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", text)]
    groups = len(re.findall(r"id\s*=\s*\"[^\"]+\"\s*,\s*\n\s*name\s*=", text))
    empty_groups = len(re.findall(r"items\s*=\s*\{\s*\}", text))
    return {
        "file": str(path.relative_to(ROOT)).replace("\\", "/"),
        "itemRows": len(item_ids),
        "uniqueItems": len(set(item_ids)),
        "groupsApprox": groups,
        "emptyGroups": empty_groups,
    }


def area(folder: str) -> dict:
    path = ROOT / "Data" / folder
    files = []
    if path.exists():
        for f in sorted(path.glob("*.lua")):
            rel = f"Data/{folder}/{f.name}"
            # active if listed in TOC
            toc_rel = rel.replace("/", "\\")
            if toc_rel not in {a.replace("/", "\\") for a in ACTIVE} and rel not in ACTIVE:
                # also match with backslash from TOC
                if f"Data\\{folder}\\{f.name}" not in TOC:
                    continue
            files.append(parse_module(f))
    return {
        "modules": len(files),
        "itemRows": sum(x["itemRows"] for x in files),
        "uniqueItems": len({i for x in files for i in range(x["uniqueItems"])}),  # placeholder fixed below
        "emptyGroups": sum(x["emptyGroups"] for x in files),
        "files": files,
    }


def area_fixed(folder: str) -> dict:
    path = ROOT / "Data" / folder
    files = []
    all_ids: set[int] = set()
    if not path.exists():
        return {"modules": 0, "itemRows": 0, "uniqueItems": 0, "emptyGroups": 0, "files": []}
    for f in sorted(path.glob("*.lua")):
        if f"Data\\{folder}\\{f.name}" not in TOC:
            continue
        m = parse_module(f)
        text = f.read_text(encoding="utf-8", errors="replace")
        ids = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", text)]
        all_ids.update(ids)
        files.append(m)
    return {
        "modules": len(files),
        "itemRows": sum(x["itemRows"] for x in files),
        "uniqueItems": len(all_ids),
        "emptyGroups": sum(x["emptyGroups"] for x in files),
        "files": files,
    }


def everloot_stats() -> dict:
    p = ROOT / "Data" / "LootSources_Everloot.lua"
    if not p.exists():
        return {"present": False}
    text = p.read_text(encoding="utf-8", errors="replace")
    items = len(re.findall(r"^\s*\[\d+\]\s*=\s*\{", text, re.M))
    rows = len(re.findall(r"sourceId\s*=", text))
    return {"present": True, "itemsWithRates": items, "sourceRows": rows}


def main() -> None:
    out = {
        "tocModules": len([l for l in TOC.splitlines() if l.strip().endswith(".lua")]),
        "areas": {
            "Dungeons": area_fixed("Dungeons"),
            "Raids": area_fixed("Raids"),
            "Crafting": area_fixed("Crafting"),
            "PvP": area_fixed("PvP"),
            "Factions": area_fixed("Factions"),
            "Collections": area_fixed("Collections"),
            "World": area_fixed("World"),
        },
        "everloot": everloot_stats(),
        "emptyRaids": [],
    }
    for f in out["areas"]["Raids"]["files"]:
        if f["itemRows"] == 0:
            out["emptyRaids"].append(f["file"])
    path = ROOT / "docs" / "INVENTUR-MASTER-2026-11-22.json"
    path.write_text(json.dumps(out, indent=2), encoding="utf-8")
    print(json.dumps({k: v if k != "areas" else {a: {kk: vv for kk, vv in b.items() if kk != "files"} for a, b in v.items()} for k, v in out.items()}, indent=2))
    print("Wrote", path)


if __name__ == "__main__":
    main()
