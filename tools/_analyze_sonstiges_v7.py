# -*- coding: utf-8 -*-
from __future__ import annotations

import csv
import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
BUILD = "1.60.1.71037"
en = {
    int(r["ID"]): r["Name_lang"]
    for r in csv.DictReader(open(ROOT / "tools/cache/wago" / f"SpellName_{BUILD}.csv", encoding="utf-8"))
    if r.get("ID")
}
de = {
    int(r["ID"]): r["Name_lang"]
    for r in csv.DictReader(open(ROOT / "tools/cache/wago" / f"SpellName_{BUILD}_deDE.csv", encoding="utf-8"))
    if r.get("ID")
}


def group_of(path: Path, sid: int) -> str:
    text = path.read_text(encoding="utf-8")
    for m in re.finditer(r'id\s*=\s*"([^"]+)"\s*,\s*\n\s*name\s*=\s*"([^"]*)"', text):
        start = m.start()
        nxt = re.search(r'\n\s*\{\s*\n\s*id\s*=\s*"', text[start + 20 :])
        chunk = text[start : start + 20 + nxt.start() if nxt else len(text)]
        if re.search(rf"spellId\s*=\s*{sid}\b", chunk):
            return f"{m.group(1)} / {m.group(2)}"
    return "?"


path = ROOT / "Data/Crafting/Tailoring_complete.lua"
for sid in (28209, 1223766, 22759, 1257436, 12081, 8780, 23662):
    print(sid, en.get(sid), "->", group_of(path, sid))
