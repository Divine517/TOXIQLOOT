#!/usr/bin/env python3
from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "docs" / "_analyse_berufe_dump_v2_2026_11_22.json"
SPELL_DE = ROOT / "Data" / "SpellNames_deDE.lua"


def load_spell_names() -> dict[int, str]:
    if not SPELL_DE.exists():
        return {}
    t = SPELL_DE.read_text(encoding="utf-8", errors="replace")
    return {int(a): b for a, b in re.findall(r"N\[(\d+)\]\s*=\s*\"([^\"]*)\"", t)}


def parse_groups(text: str) -> list[dict]:
    groups = []
    for m in re.finditer(
        r'id = "([^"]+)",\s*\n\s*name = "([^"]+)",(?:\s*\n\s*status = "[^"]+",)?\s*\n\s*items = \{(.*?)\n\s*\},',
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
                "spellIds": spells,
            }
        )
    return groups


def main() -> None:
    names = load_spell_names()
    report: dict = {"crafting": {}}
    for f in sorted((ROOT / "Data" / "Crafting").glob("*_complete.lua")):
        text = f.read_text(encoding="utf-8", errors="replace")
        groups = parse_groups(text)
        sonst = next((g for g in groups if g["id"] == "sonstiges"), None)
        sample = []
        if sonst:
            for sid in sonst["spellIds"][:25]:
                sample.append({"spellId": sid, "name": names.get(sid, "?")})
        report["crafting"][f.stem] = {
            "file": f.name,
            "groups": len(groups),
            "totalSpells": sum(g["spells"] for g in groups),
            "sonstiges": (sonst["spells"] if sonst else 0),
            "emptyGroups": [g["name"] for g in groups if g["spells"] == 0 and g["items"] == 0],
            "groupSummary": [{"id": g["id"], "name": g["name"], "n": g["spells"] or g["items"]} for g in groups],
            "sonstigesSample": sample,
        }
    OUT.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")
    for k, v in report["crafting"].items():
        print(f"{k}: spells={v['totalSpells']} sonstiges={v['sonstiges']} groups={v['groups']}")
    bs = report["crafting"].get("Blacksmithing_complete")
    if bs:
        print("--- BS Sonstiges sample ---")
        for s in bs["sonstigesSample"]:
            print(s["spellId"], s["name"])


if __name__ == "__main__":
    main()
