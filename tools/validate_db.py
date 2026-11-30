#!/usr/bin/env python3
"""Static validation of generated TOXIQLOOT Data modules."""
from __future__ import annotations
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "Data"

def main() -> int:
    files = list(DATA.rglob("*.lua"))
    errors = []
    ids = set()
    item_ids = set()
    empty_confirmed = []
    for f in files:
        if f.name in ("Catalog.lua", "DropRates.lua", "ProfessionDB.lua"):
            continue
        text = f.read_text(encoding="utf-8", errors="replace")
        if "R:Add({" not in text and "Registry:Add" not in text:
            errors.append(f"{f.name}: missing R:Add")
            continue
        # brace balance
        if text.count("{") != text.count("}"):
            errors.append(f"{f.name}: brace mismatch")
        m = re.search(r'id\s*=\s*"([^"]+)"', text)
        if m:
            if m.group(1) in ids:
                errors.append(f"duplicate id {m.group(1)}")
            ids.add(m.group(1))
        for im in re.finditer(r"itemId\s*=\s*(\d+)", text):
            item_ids.add(int(im.group(1)))
        if 'status = "confirmed"' in text and "itemId" not in text:
            empty_confirmed.append(f.name)
    print(f"files={len(files)} entries={len(ids)} uniqueItemIds={len(item_ids)} errors={len(errors)}")
    if empty_confirmed:
        print("confirmed-without-items:", len(empty_confirmed))
    for e in errors[:30]:
        print("ERR", e)
    return 1 if errors else 0

if __name__ == "__main__":
    raise SystemExit(main())
