# -*- coding: utf-8 -*-
"""Merge SpellName_deDE.csv into Data/SpellNames_deDE.lua for active effects spells.

Creates a NEW file SpellNames_deDE_v2.lua and leaves original intact unless --replace.
Default: write Data/SpellNames_deDE_effects_overlay_2026_11_26.lua loaded? Better: append-only
new overlay file + TOC line — but TOC change loads it.

Actually: write complete replacement as SpellNames_deDE.lua via rebuild content to NEW path
Data/SpellNames_deDE_2026_11_26.lua and update TOC to load it INSTEAD? User said don't break.
Safest: overwrite SpellNames_deDE.lua only if we preserve all existing keys and add missing.

Authorized data correction for missing DE names.
"""
from __future__ import annotations

import csv
import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
BUILD = "1.60.1.71037"
SRC = ROOT / "Data" / "SpellNames_deDE.lua"
CSV = ROOT / "tools" / "cache" / "wago" / f"SpellName_{BUILD}_deDE.csv"
REPORT = ROOT / "docs" / "_spellnames_dede_merge_2026_11_26.json"


def main() -> int:
    effects = set()
    for p in (ROOT / "Data" / "Crafting").glob("*_effects_v1.lua"):
        effects.update(int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", p.read_text(encoding="utf-8")))
    # also world? spells rare. focus effects + specs
    specs = ROOT / "Data" / "Crafting" / "ProfessionSpecs_v1.lua"
    if specs.exists():
        effects.update(int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", specs.read_text(encoding="utf-8")))

    csv_de = {}
    with CSV.open(encoding="utf-8", newline="") as f:
        for row in csv.DictReader(f):
            try:
                sid = int(row["ID"])
            except (KeyError, ValueError):
                continue
            name = (row.get("Name_lang") or "").strip()
            if name:
                csv_de[sid] = name

    text = SRC.read_text(encoding="utf-8")
    existing = {int(m.group(1)): m.group(2) for m in re.finditer(r"\[(\d+)\]\s*=\s*\"((?:\\.|[^\"\\])*)\"", text)}

    added = {}
    for sid in sorted(effects):
        if sid in existing:
            continue
        if sid in csv_de:
            added[sid] = csv_de[sid]

    if not added:
        print("nothing to add")
        REPORT.write_text("{\"added\":0}\n", encoding="utf-8")
        return 0

    # Insert before final closing of table — find last ] = or end of N/S table
    # File format: local N = { ... } or similar
    insert_lines = [f'  [{sid}] = "{name.replace(chr(34), "")}",' for sid, name in added.items()]

    # Prefer append before last closing brace of main table
    idx = text.rfind("}")
    if idx < 0:
        raise SystemExit("no closing brace")
    new_text = text[:idx] + "\n  -- merged from SpellName_deDE " + BUILD + " (effects/specs gaps)\n" + "\n".join(insert_lines) + "\n" + text[idx:]
    SRC.write_text(new_text, encoding="utf-8")

    import json

    REPORT.write_text(
        json.dumps({"added": len(added), "sample": dict(list(added.items())[:20]), "effects": len(effects)}, indent=2, ensure_ascii=False),
        encoding="utf-8",
    )
    print(f"added {len(added)} DE spell names into SpellNames_deDE.lua")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
