#!/usr/bin/env python3
"""Patch convert_atlasloot.py item_ids() to keep dual-item second IDs (AL {slot, id1, id2})."""
from __future__ import annotations

from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
p = ROOT / "tools" / "convert_atlasloot.py"
t = p.read_text(encoding="utf-8")

old = '''def item_ids(block: str) -> list[int]:
    seen, ids = set(), []
    for m in ITEM_ROW_RE.finditer(block):
        iid = int(m.group(1))
        if iid not in seen:
            seen.add(iid)
            ids.append(iid)
    return ids'''

new = '''# Dual loot row: { slot, itemId1, itemId2, ... } (faction variants / paired rewards)
ITEM_DUAL_RE = re.compile(r"\\{\\s*(?:[1-9]|[12]\\d|30)\\s*,\\s*(\\d{4,7})\\s*,\\s*(\\d{4,7})\\b")


def item_ids(block: str) -> list[int]:
    """Collect item IDs from AL rows; include second ID of dual-item rows."""
    seen, ids = set(), []

    def add(iid: int) -> None:
        if iid not in seen:
            seen.add(iid)
            ids.append(iid)

    # Prefer dual rows first so both IDs are recorded
    for m in ITEM_DUAL_RE.finditer(block):
        add(int(m.group(1)))
        add(int(m.group(2)))
    for m in ITEM_ROW_RE.finditer(block):
        add(int(m.group(1)))
    return ids'''

if old not in t:
    raise SystemExit("item_ids block not found")
p.write_text(t.replace(old, new), encoding="utf-8")
print("patched item_ids dual support")
