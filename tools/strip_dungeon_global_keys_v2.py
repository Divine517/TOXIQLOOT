#!/usr/bin/env python3
"""Remove AtlasLoot shared KEYS dumps – v2 (handles status field)."""
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DUNGEONS = ROOT / "Data" / "Dungeons"

GROUP_RE = re.compile(
    r"\n    \{\n"
    r"      id = \"schl_ssel\",\n"
    r"      name = \"Schlüssel\",\n"
    r"(?:      status = \"[^\"]+\",\n)?"
    r"      items = \{.*?\n      \},\n"
    r"    \},?",
    re.DOTALL,
)


def strip_file(src: Path) -> Path | None:
    text = src.read_text(encoding="utf-8")
    if 'id = "schl_ssel"' not in text:
        return None
    if src.name.endswith(("_complete.lua", "_nokeys.lua", "_v2.lua")):
        # Only process base modules; prefer writing *_complete from base
        if src.name.endswith("_complete.lua"):
            return None
    new_text, n = GROUP_RE.subn("\n", text)
    if n == 0:
        raise SystemExit(f"Found schl_ssel but regex failed: {src.name}")
    out = src.with_name(src.stem + "_complete.lua")
    header = (
        "--[[\n"
        "  TOXIQLOOT – cleaned dungeon module.\n"
        f"  Derived from {src.name}: removed global AtlasLoot KEYS group (schl_ssel).\n"
        "  Instance-specific keys remain only if listed under a real boss/group.\n"
        "]]\n\n"
    )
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
        if src.name.endswith(("_v2.lua", "_ALfull.lua", "_nokeys.lua", "_complete.lua")):
            continue
        out = strip_file(src)
        if out:
            written.append(out.name)
            print(f"{src.name} -> {out.name}")
    print(f"Wrote {len(written)} cleaned modules")


if __name__ == "__main__":
    main()
