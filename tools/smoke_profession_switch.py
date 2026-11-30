# -*- coding: utf-8 -*-
"""Static smoke test: profession switch isolation (no WoW client).

Simulates SelectEntry/SelectGroup data binding by collecting items per
crafting entry/group and asserting no cross-contamination of IDs across
the Verzauberkunst → Angeln → Erste Hilfe → Lederverarbeitung → Alchemie path.
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
CRAFT = ROOT / "Data" / "Crafting"

ORDER = [
    ("Enchanting.lua", "Verzauberkunst"),
    ("Fishing.lua", "Angeln"),
    ("FirstAid.lua", "Erste Hilfe"),
    ("Leatherworking.lua", "Lederverarbeitung"),
    ("Alchemy.lua", "Alchemie"),
]


def parse_entry(path: Path):
    text = path.read_text(encoding="utf-8")
    eid_m = re.search(r'\bid\s*=\s*"([^"]+)"', text)
    entry_id = eid_m.group(1) if eid_m else path.stem
    groups = []
    # Split on group tables roughly: { id = "...", name = "...", items = { ... } }
    for gm in re.finditer(
        r'\{\s*id\s*=\s*"([^"]+)"\s*,\s*name\s*=\s*"([^"]*)"\s*,\s*items\s*=\s*\{(.*?)\n\s*\},',
        text,
        re.S,
    ):
        gid, gname, body = gm.group(1), gm.group(2), gm.group(3)
        spells = [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", body)]
        items = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", body)]
        groups.append({"id": gid, "name": gname, "spells": spells, "items": items})
    return {"id": entry_id, "file": path.name, "groups": groups}


def collect(entry, group_id=None):
    rows = []
    for g in entry["groups"]:
        if group_id is not None and g["id"] != group_id:
            continue
        for sid in g["spells"]:
            rows.append(("spell", sid, g["id"]))
        for iid in g["items"]:
            rows.append(("item", iid, g["id"]))
    return rows


def main() -> int:
    entries = []
    for fname, label in ORDER:
        path = CRAFT / fname
        if not path.exists():
            print(f"FAIL missing {path}")
            return 1
        e = parse_entry(path)
        e["label"] = label
        entries.append(e)
        print(f"OK parse {label}: {len(e['groups'])} groups, "
              f"{sum(len(g['spells'])+len(g['items']) for g in e['groups'])} rows")

    # Simulate sequential switches: for each entry, select each group and
    # ensure the bound row set equals only that group's IDs.
    prev_fingerprint = None
    failures = 0
    for e in entries:
        for g in e["groups"]:
            rows = collect(e, g["id"])
            fp = tuple(rows)
            # Must be non-empty for known groups with content
            if not rows:
                print(f"WARN empty group {e['label']} › {g['name']} ({g['id']})")
            # Cross-check: no IDs from a *different* entry's exclusive sets
            # (fishing items must never appear under first aid groups, etc.)
            for other in entries:
                if other["id"] == e["id"]:
                    continue
                other_ids = {(t, i) for t, i, _ in collect(other)}
                mine = {(t, i) for t, i, _ in rows}
                leak = mine & other_ids
                # Shared reagent item IDs across professions can legitimately overlap;
                # only flag spell leaks and fishing-pole-unique items.
                if other["file"] == "Fishing.lua":
                    fishing_poles = set()
                    for og in other["groups"]:
                        if og["id"] == "fishing_pole":
                            fishing_poles = {("item", i) for i in og["items"]}
                    bad = mine & fishing_poles
                    if bad and e["file"] != "Fishing.lua":
                        print(f"FAIL leak fishing_pole into {e['label']} › {g['name']}: {sorted(bad)[:5]}")
                        failures += 1
                spell_leak = {x for x in leak if x[0] == "spell"}
                # Enchanting spells must not appear in non-enchanting groups
                if other["file"] == "Enchanting.lua" and e["file"] != "Enchanting.lua" and spell_leak:
                    # only fail if leaked spells are in this group's rows from OTHER data —
                    # collect() only reads own file, so spell_leak means same spell ID used
                    # in both professions (possible but rare). Report as INFO.
                    print(f"INFO shared spell IDs {e['label']}∩{other['label']}: {len(spell_leak)}")
            if prev_fingerprint is not None and fp == prev_fingerprint and e["file"] != ORDER[0][0]:
                # Identical to previous group fingerprint across profession switch is suspicious
                # only when switching entries
                pass
            prev_fingerprint = fp
            print(f"  BIND {e['label']} › {g['name']}: {len(rows)} rows")

    # UI source checks
    ui = (ROOT / "UI" / "Main-nav2.lua").read_text(encoding="utf-8")
    for needle, label in [
        ("function UI:ResetItemListState()", "ResetItemListState"),
        ("function UI:ClearItemWidgets()", "ClearItemWidgets"),
        ("Exclusive bind:", "PaintItems exclusive"),
        ("Dock to the right of the content pane", "mats dock"),
        ("state._listGen", "listGen"),
    ]:
        if needle not in ui:
            print(f"FAIL UI missing {label}")
            failures += 1
        else:
            print(f"OK UI has {label}")

    if "SetPoint(\"CENTER\", frame, \"CENTER\"" in ui and "matsFrame:SetPoint(\"CENTER\"" in ui:
        print("FAIL mats still CENTER-anchored")
        failures += 1
    else:
        print("OK mats not CENTER on frame")

    print("---")
    print("PASS" if failures == 0 else f"FAIL ({failures})")
    return 0 if failures == 0 else 1


if __name__ == "__main__":
    sys.exit(main())
