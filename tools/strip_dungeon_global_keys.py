#!/usr/bin/env python3
"""Remove AtlasLoot shared KEYS dumps from dungeon modules.

Creates new *_complete.lua files (never overwrites originals).
The global 'Schlüssel' group is not instance-specific loot.
"""
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DUNGEONS = ROOT / "Data" / "Dungeons"

# Match a group table whose id is schl_ssel ( Schlüssel )
GROUP_RE = re.compile(
    r"\n    \{\s*\n"
    r"      id = \"schl_ssel\",\s*\n"
    r"      name = \"Schlüssel\",\s*\n"
    r"      items = \{.*?\n      \},\s*\n"
    r"    \},?",
    re.DOTALL,
)


def strip_file(src: Path) -> Path | None:
    text = src.read_text(encoding="utf-8")
    if 'id = "schl_ssel"' not in text:
        return None
    new_text, n = GROUP_RE.subn("\n", text)
    if n == 0:
        raise SystemExit(f"Found schl_ssel but regex failed: {src}")
    # Prefer writing sibling *_complete.lua; if already complete, use _nokeys.lua
    if src.name.endswith("_complete.lua"):
        out = src.with_name(src.name.replace("_complete.lua", "_nokeys.lua"))
    else:
        out = src.with_name(src.stem + "_complete.lua")
    header = (
        "--[[\n"
        "  TOXIQLOOT – cleaned dungeon module.\n"
        f"  Derived from {src.name}: removed global AtlasLoot KEYS group (schl_ssel).\n"
        "  Instance-specific key items remain in other groups if listed there.\n"
        "]]\n\n"
    )
    # Drop original header comment if present to avoid double headers
    body = new_text
    if body.lstrip().startswith("--[["):
        end = body.find("]]")
        if end != -1:
            body = body[end + 2 :].lstrip("\n")
    out.write_text(header + body, encoding="utf-8")
    return out


def main() -> None:
    written = []
    for src in sorted(DUNGEONS.glob("*.lua")):
        if src.name.endswith(("_v2.lua", "_ALfull.lua", "_nokeys.lua")):
            continue
        # Prefer cleaning non-complete first; if only complete has keys, clean that
        out = strip_file(src)
        if out:
            written.append((src.name, out.name))
            print(f"{src.name} -> {out.name}")
    print(f"Wrote {len(written)} cleaned modules")


if __name__ == "__main__":
    main()
