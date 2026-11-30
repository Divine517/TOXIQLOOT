# -*- coding: utf-8 -*-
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


en = load_names(ROOT / "tools" / "cache" / "wago" / f"SpellName_{BUILD}.csv")
de = load_names(ROOT / "tools" / "cache" / "wago" / f"SpellName_{BUILD}_deDE.csv")
ids = extract_group(ROOT / "Data" / "Crafting" / "Tailoring_complete.lua", "ruestung_haende")
print("haende", len(ids))
keys = (
    "stulpen", "gauntlet", "handschuh", "handwickel", "fäust", "faeust", "mitt",
    "handschutz", "hands of", "hände", "handguard", "handschütz",
)
for sid in ids:
    e = f"{en.get(sid, '')} {de.get(sid, '')}".lower()
    if any(k in e for k in keys):
        print(sid, en.get(sid), "|", de.get(sid))
