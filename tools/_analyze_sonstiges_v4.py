# -*- coding: utf-8 -*-
"""List remaining Sonstiges with EN+DE for Eng/Tailor/LW."""
from __future__ import annotations

import csv
import re
from collections import Counter
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
BUILD = "1.60.1.71037"


def load_names(path: Path) -> dict[int, str]:
    with path.open(encoding="utf-8", newline="") as f:
        return {int(r["ID"]): (r.get("Name_lang") or "") for r in csv.DictReader(f) if r.get("ID")}


def extract_sonstiges(path: Path) -> list[int]:
    text = path.read_text(encoding="utf-8")
    m = re.search(r'id\s*=\s*"sonstiges"', text)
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
        ids = extract_sonstiges(ROOT / "Data" / "Crafting" / f"{prof}_complete.lua")
        print(f"=== {prof} n={len(ids)} ===")
        ends = Counter()
        for sid in ids:
            e, d = en.get(sid, ""), de.get(sid, "")
            words = re.findall(r"[A-Za-zÄÖÜäöüß']+", e)
            if words:
                ends[words[-1].lower()] += 1
            print(f"  {sid}: {e} | {d}")
        print("EN endings:", ends.most_common(25))
        print()


if __name__ == "__main__":
    main()
