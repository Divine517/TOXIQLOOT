#!/usr/bin/env python3
"""Compare AtlasLoot source item IDs vs TOXIQLOOT Data for key Forever dungeons."""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
AL = Path(r"E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\AtlasLootClassic_DungeonsAndRaids\data.lua")
ITEM_ROW_RE = re.compile(r"\{\s*\d+\s*,\s*(\d{2,7})\b")


def find_brace(text: str, open_idx: int) -> int:
    depth = 0
    i = open_idx
    in_str = False
    quote = ""
    while i < len(text):
        ch = text[i]
        if in_str:
            if ch == "\\" and i + 1 < len(text):
                i += 2
                continue
            if ch == quote:
                in_str = False
            i += 1
            continue
        if ch == "-" and i + 1 < len(text) and text[i + 1] == "-":
            while i < len(text) and text[i] not in "\n\r":
                i += 1
            continue
        if ch in ("'", '"'):
            in_str = True
            quote = ch
            i += 1
            continue
        if ch == "{":
            depth += 1
        elif ch == "}":
            depth -= 1
            if depth == 0:
                return i
        i += 1
    return -1


def al_ids(key: str) -> list[int]:
    text = AL.read_text(encoding="utf-8", errors="replace")
    m = re.search(rf'data\["{re.escape(key)}"\]\s*=\s*\{{', text)
    if not m:
        return []
    open_i = text.find("{", m.end() - 1)
    close_i = find_brace(text, open_i)
    block = text[open_i : close_i + 1]
    # Only scan items={...} so LevelRange numbers are not mistaken for item IDs
    im = re.search(r"items\s*=\s*\{", block)
    if not im:
        return []
    oi = block.find("{", im.end() - 1)
    ci = find_brace(block, oi)
    body = block[oi : ci + 1]
    seen, out = set(), []
    for x in ITEM_ROW_RE.findall(body):
        iid = int(x)
        # LevelRange false positives are tiny; real Classic/Forever item IDs are larger
        if iid < 100:
            continue
        if iid not in seen:
            seen.add(iid)
            out.append(iid)
    return out


def tox_ids(key: str) -> list[int]:
    paths = list((ROOT / "Data").rglob(f"{key}.lua"))
    if not paths:
        return []
    text = paths[0].read_text(encoding="utf-8")
    return [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", text)]


def main() -> int:
    keys = ["TheAlcazPrison", "TheBlackmawHold", "TheHallOfThanes", "Ragefire"]
    errors = 0
    for key in keys:
        a, t = al_ids(key), tox_ids(key)
        sa, st = set(a), set(t)
        missing = sa - st
        extra = st - sa
        overlap = sa & st
        print(f"{key}: AL={len(sa)} TOX={len(st)} overlap={len(overlap)} missing={len(missing)} extra={len(extra)}")
        if a and t:
            print(f"  AL first5={a[:5]}")
            print(f"  TOX first5={t[:5]}")
        if missing or (sa and not st):
            errors += 1
            print(f"  FAIL missing sample={list(missing)[:8]}")
        # distinctness between Alcaz/Blackmaw
    a1, a2 = set(tox_ids("TheAlcazPrison")), set(tox_ids("TheBlackmawHold"))
    print(f"Alcaz∩Blackmaw={len(a1 & a2)} (must be 0 for distinct lists)")
    if a1 & a2:
        errors += 1
    print("errors", errors)
    return 1 if errors else 0


if __name__ == "__main__":
    raise SystemExit(main())
