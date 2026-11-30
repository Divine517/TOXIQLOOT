#!/usr/bin/env python3
"""Analyse crafting modules for feedback report (no data changes)."""
from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "docs" / "_analyse_berufe_dump_2026_11_22.json"


def parse_groups(text: str) -> list[dict]:
    # crude group blocks
    groups = []
    for m in re.finditer(
        r'id = "([^"]+)",\s*\n\s*name = "([^"]+)",\s*\n\s*items = \{(.*?)\n\s*\},',
        text,
        re.S,
    ):
        body = m.group(3)
        spells = [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", body)]
        items = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", body)]
        groups.append(
            {
                "id": m.group(1),
                "name": m.group(2),
                "spells": len(spells),
                "items": len(items),
                "spellIds": spells[:5],
            }
        )
    return groups


def main() -> None:
    report = {"crafting": {}, "everloot": {}, "tocHas": {}}
    craft = ROOT / "Data" / "Crafting"
    for f in sorted(craft.glob("*_complete.lua")):
        text = f.read_text(encoding="utf-8", errors="replace")
        groups = parse_groups(text)
        sonst = next((g for g in groups if g["id"] == "sonstiges" or g["name"] == "Sonstiges"), None)
        report["crafting"][f.name] = {
            "groups": len(groups),
            "totalSpells": sum(g["spells"] for g in groups),
            "totalItems": sum(g["items"] for g in groups),
            "emptyGroups": [g["name"] for g in groups if g["spells"] == 0 and g["items"] == 0],
            "sonstigesSpells": (sonst or {}).get("spells", 0),
            "groupSummary": [{"name": g["name"], "spells": g["spells"], "items": g["items"]} for g in groups],
        }

    el = ROOT / "Data" / "LootSources_Everloot.lua"
    if el.exists():
        t = el.read_text(encoding="utf-8", errors="replace")
        report["everloot"] = {
            "bytes": el.stat().st_size,
            "items": len(re.findall(r"^\s*\[\d+\]\s*=", t, re.M)),
            "rows": t.count("sourceId"),
        }

    toc = (ROOT / "TOXIQLOOT.toc").read_text(encoding="utf-8")
    for name in [
        "Blacksmithing_complete.lua",
        "Main-nav2-dyn-pct.lua",
        "LootSources_Everloot.lua",
        "TheDeadmines_complete.lua",
        "ProfessionSort.lua",
    ]:
        report["tocHas"][name] = name.replace("/", "\\") in toc or name in toc

    OUT.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")
    bs = report["crafting"].get("Blacksmithing_complete.lua", {})
    print("BS groups", bs.get("groups"), "spells", bs.get("totalSpells"), "sonstiges", bs.get("sonstigesSpells"))
    print("empty", bs.get("emptyGroups"))
    for g in bs.get("groupSummary", []):
        print(f"  {g['name']}: {g['spells']}")
    print("Wrote", OUT)


if __name__ == "__main__":
    main()
