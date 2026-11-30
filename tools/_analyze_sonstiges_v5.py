# -*- coding: utf-8 -*-
"""Remaining Sonstiges + Tailoring feet/stoffe sanity."""
from __future__ import annotations

import csv
import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
BUILD = "1.60.1.71037"


def load_names(path: Path) -> dict[int, str]:
    with path.open(encoding="utf-8", newline="") as f:
        return {int(r["ID"]): (r.get("Name_lang") or "") for r in csv.DictReader(f) if r.get("ID")}


def extract_group(path: Path, gid: str) -> list[int]:
    text = path.read_text(encoding="utf-8")
    m = re.search(rf'id\s*=\s*"{re.escape(gid)}"', text)
    if not m:
        return []
    rest = text[m.start() :]
    nxt = re.search(r'\n\s*\{\s*\n\s*id\s*=\s*"', rest[20:])
    chunk = rest if not nxt else rest[: 20 + nxt.start()]
    return [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", chunk)]


def main() -> None:
    en = load_names(ROOT / "tools" / "cache" / "wago" / f"SpellName_{BUILD}.csv")
    de = load_names(ROOT / "tools" / "cache" / "wago" / f"SpellName_{BUILD}_deDE.csv")
    for prof in ("Engineering", "Tailoring", "Leatherworking"):
        ids = extract_group(ROOT / "Data" / "Crafting" / f"{prof}_complete.lua", "sonstiges")
        print(f"=== {prof} Sonstiges={len(ids)} ===")
        for sid in ids:
            print(f"  {sid}: {en.get(sid, '')} | {de.get(sid, '')}")
    # stoffe sample
    stoffe = extract_group(ROOT / "Data" / "Crafting" / "Tailoring_complete.lua", "stoffe")
    print(f"\nTailoring stoffe={len(stoffe)}")
    for sid in stoffe:
        print(f"  {sid}: {en.get(sid, '')} | {de.get(sid, '')}")
    feet = extract_group(ROOT / "Data" / "Crafting" / "Tailoring_complete.lua", "ruestung_fuesse")
    print(f"\nTailoring feet sample (first 15 of {len(feet)})")
    for sid in feet[:15]:
        print(f"  {sid}: {en.get(sid, '')} | {de.get(sid, '')}")


if __name__ == "__main__":
    main()
