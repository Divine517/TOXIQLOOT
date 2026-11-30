#!/usr/bin/env python3
"""SET-aware, SubAreaID-safe coverage: AtlasLoot Classic Forever vs TOXIQLOOT."""
from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ADDONS = Path(r"E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns")
ITEM_ROW = re.compile(r"\{\s*\d+\s*,\s*(\d{2,7})\b")
DATA_KEY = re.compile(r'data\["([^"]+)"\]\s*=\s*\{')
ITEM_SET_ENTRY = re.compile(r"\[(\d+)\]\s*=\s*\{\s*\{\s*([0-9,\s]+)\}")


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


def load_set_db() -> dict[int, list[int]]:
    text = (ADDONS / "AtlasLootClassic" / "Data" / "ItemSet.lua").read_text(
        encoding="utf-8", errors="replace"
    )
    start = text.find("ITEM_SET_DATA_RAW.CLASSIC")
    end = text.find("ITEM_SET_DATA_RAW.BCC", start + 1)
    chunk = text[start : end if end > 0 else len(text)]
    out: dict[int, list[int]] = {}
    for m in ITEM_SET_ENTRY.finditer(chunk):
        out[int(m.group(1))] = [int(x) for x in re.findall(r"\d+", m.group(2))]
    return out


def extract_loot_ids(text: str, set_db: dict[int, list[int]]) -> set[int]:
    """Only IDs inside items= tables; expand SET_ITTYPE; skip SubAreaIDs/header noise."""
    ids: set[int] = set()
    for m in DATA_KEY.finditer(text):
        open_i = text.find("{", m.end() - 1)
        close_i = find_brace(text, open_i)
        if close_i < 0:
            continue
        block = text[open_i : close_i + 1]
        im = re.search(r"items\s*=\s*\{", block)
        if not im:
            continue
        io = block.find("{", im.end() - 1)
        ic = find_brace(block, io)
        if ic < 0:
            continue
        body = block[io : ic + 1]
        entry_is_set = "SET_ITTYPE" in block[: im.start()]
        # walk top-level groups + bare refs content already inlined as tables only
        raw = [int(x) for x in ITEM_ROW.findall(body)]
        if entry_is_set:
            for sid in raw:
                if sid in set_db:
                    ids.update(set_db[sid])
        else:
            # per-group SET_ITTYPE
            i = 0
            while i < len(body):
                if body[i] == "{":
                    end = find_brace(body, i)
                    if end < 0:
                        break
                    enc = body[i : end + 1]
                    eraw = [int(x) for x in ITEM_ROW.findall(enc)]
                    if "SET_ITTYPE" in enc:
                        for sid in eraw:
                            if sid in set_db:
                                ids.update(set_db[sid])
                    else:
                        ids.update(eraw)
                    i = end + 1
                else:
                    i += 1
    # shared locals ExtraList
    for m in re.finditer(r"local\s+([A-Z][A-Za-z0-9_]*)\s*=\s*\{", text):
        open_i = text.find("{", m.end() - 1)
        close_i = find_brace(text, open_i)
        if close_i < 0:
            continue
        block = text[open_i : close_i + 1]
        if "ICON_ITTYPE" in block:
            continue
        raw = [int(x) for x in ITEM_ROW.findall(block)]
        if "SET_ITTYPE" in block:
            for sid in raw:
                if sid in set_db:
                    ids.update(set_db[sid])
        else:
            ids.update(raw)
    return ids


def main() -> int:
    set_db = load_set_db()
    sources = [
        ADDONS / "AtlasLootClassic_DungeonsAndRaids" / "data.lua",
        ADDONS / "AtlasLootClassic_Crafting" / "data.lua",
        ADDONS / "AtlasLootClassic_Factions" / "data.lua",
        ADDONS / "AtlasLootClassic_PvP" / "data.lua",
        ADDONS / "AtlasLootClassic_Collections" / "data.lua",
    ]
    al_entries: set[str] = set()
    al_items: set[int] = set()
    for path in sources:
        text = path.read_text(encoding="utf-8", errors="replace")
        al_entries.update(DATA_KEY.findall(text))
        al_items |= extract_loot_ids(text, set_db)

    tox_entries: set[str] = set()
    tox_items: set[int] = set()
    links = 0
    by_cat: dict[str, int] = {}
    for p in (ROOT / "Data").rglob("*.lua"):
        if p.name == "Catalog.lua":
            continue
        text = p.read_text(encoding="utf-8")
        m = re.search(r'id\s*=\s*"([^"]+)"', text)
        c = re.search(r'category\s*=\s*"([^"]+)"', text)
        if m:
            tox_entries.add(m.group(1))
        if c:
            by_cat[c.group(1)] = by_cat.get(c.group(1), 0) + 1
        ids = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", text)]
        links += len(ids)
        tox_items.update(ids)

    missing = sorted(al_items - tox_items)
    report = {
        "alEntries": len(al_entries),
        "alLootItems": len(al_items),
        "toxEntries": len(tox_entries),
        "toxUniqueItems": len(tox_items),
        "toxLinks": links,
        "byCategory": by_cat,
        "entryMissing": sorted(al_entries - tox_entries),
        "entryExtra": sorted(tox_entries - al_entries),
        "itemMissingCount": len(missing),
        "itemMissingSample": missing[:50],
        "itemCoveragePct": round(100.0 * len(al_items & tox_items) / max(1, len(al_items)), 3),
        "excluded": {
            "data-tbc.lua": "TOC-listed but GameVersion gate skips on Classic Forever",
            "forever.lua": "Not in Forever TOC; content lives in data.lua",
            "PVP_RANKS": "ICON_ITTYPE textures, not loot items",
            "SubAreaIDs": "Map IDs excluded from loot extraction",
        },
    }
    out = ROOT / "tools" / "full_coverage_report_v2.json"
    out.write_text(json.dumps(report, indent=2), encoding="utf-8")
    print(json.dumps(report, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
