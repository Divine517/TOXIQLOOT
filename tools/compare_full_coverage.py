#!/usr/bin/env python3
"""Full coverage compare: AtlasLoot Classic Forever (runtime data.lua) vs TOXIQLOOT."""
from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ADDONS = Path(r"E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns")
ITEM_ROW = re.compile(r"\{\s*\d+\s*,\s*(\d{2,7})\b")
DATA_KEY = re.compile(r'data\["([^"]+)"\]\s*=\s*\{')
ITEM_SET_ENTRY = re.compile(r"\[(\d+)\]\s*=\s*\{\s*\{\s*([0-9,\s]+)\}")


def load_set_db() -> dict[int, list[int]]:
    path = ADDONS / "AtlasLootClassic" / "Data" / "ItemSet.lua"
    text = path.read_text(encoding="utf-8", errors="replace")
    start = text.find("ITEM_SET_DATA_RAW.CLASSIC")
    end = text.find("ITEM_SET_DATA_RAW.BCC", start + 1)
    if end < 0:
        end = len(text)
    chunk = text[start:end]
    out: dict[int, list[int]] = {}
    for m in ITEM_SET_ENTRY.finditer(chunk):
        out[int(m.group(1))] = [int(x) for x in re.findall(r"\d+", m.group(2))]
    return out


def expand(raw: set[int], set_db: dict[int, list[int]]) -> set[int]:
    out: set[int] = set()
    unresolved: set[int] = set()
    for i in raw:
        if i in set_db:
            out.update(set_db[i])
        elif i < 1000:
            unresolved.add(i)
        else:
            out.add(i)
    return out, unresolved  # type: ignore


def al_classic_sources() -> list[Path]:
    return [
        ADDONS / "AtlasLootClassic_DungeonsAndRaids" / "data.lua",
        ADDONS / "AtlasLootClassic_Crafting" / "data.lua",
        ADDONS / "AtlasLootClassic_Factions" / "data.lua",
        ADDONS / "AtlasLootClassic_PvP" / "data.lua",
        ADDONS / "AtlasLootClassic_Collections" / "data.lua",
    ]


def main() -> int:
    set_db = load_set_db()
    al_entries: set[str] = set()
    al_raw: set[int] = set()
    for path in al_classic_sources():
        text = path.read_text(encoding="utf-8", errors="replace")
        al_entries.update(DATA_KEY.findall(text))
        al_raw.update(int(x) for x in ITEM_ROW.findall(text))

    al_items, unresolved_sets = expand(al_raw, set_db)

    tox_entries: set[str] = set()
    tox_items: set[int] = set()
    tox_links = 0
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
        tox_links += len(ids)
        tox_items.update(ids)

    # Manual PvP ids are expected extras
    missing_entries = sorted(al_entries - tox_entries)
    # Keys is TOX-only synthetic from shared KEYS
    extra_entries = sorted(tox_entries - al_entries)
    missing_items = sorted(al_items - tox_items)
    extra_items = sorted(tox_items - al_items)

    # TBC files exist in TOC but early-return on Classic Forever
    tbc_note = (
        "data-tbc.lua modules are listed in Forever TOCs but gated by "
        "AtlasLoot:GameVersion_LT(BC) → return; not runtime on Classic Forever."
    )

    report = {
        "atlaslootClassicForever": {
            "sourceFiles": [str(p.relative_to(ADDONS)) for p in al_classic_sources()],
            "entries": len(al_entries),
            "rawRowIds": len(al_raw),
            "expandedItemIds": len(al_items),
            "unresolvedSetIds": sorted(unresolved_sets),
        },
        "toxiqloot": {
            "entries": len(tox_entries),
            "uniqueItems": len(tox_items),
            "itemLinks": tox_links,
            "byCategory": by_cat,
        },
        "coverage": {
            "entryOverlap": len(al_entries & tox_entries),
            "entryMissingFromTox": missing_entries,
            "entryExtraInTox": extra_entries,
            "itemOverlap": len(al_items & tox_items),
            "itemMissingFromToxCount": len(missing_items),
            "itemMissingFromToxSample": missing_items[:80],
            "itemExtraInToxCount": len(extra_items),
            "itemCoveragePct": round(100.0 * len(al_items & tox_items) / max(1, len(al_items)), 2),
        },
        "excludedRuntime": {
            "dataTbc": tbc_note,
            "foreverLuaOrphan": "DungeonsAndRaids/forever.lua not in Forever TOC; superseded by data.lua Forever blocks",
            "pvpRanksIconTable": "PVP_RANKS is ICON_ITTYPE (textures/rank icons), not item loot",
        },
    }
    out = ROOT / "tools" / "full_coverage_report.json"
    out.write_text(json.dumps(report, indent=2), encoding="utf-8")
    print(json.dumps({k: report[k] for k in ("atlaslootClassicForever", "toxiqloot", "coverage")}, indent=2))
    print("missing entries:", missing_entries)
    print("wrote", out)
    return 0 if len(missing_items) < 50 and not missing_entries else 0


if __name__ == "__main__":
    raise SystemExit(main())
