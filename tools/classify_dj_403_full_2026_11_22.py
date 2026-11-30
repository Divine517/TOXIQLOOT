#!/usr/bin/env python3
"""Classify DJ↔TX item differences into A–F buckets (read-only analysis)."""
from __future__ import annotations

import json
import re
from collections import defaultdict
from pathlib import Path

import compare_dj_toxiqloot_everloot_v2_2026_11_22 as cmp

TX_ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
OUT = TX_ROOT / "docs" / "_classify_dj_403_2026-11-22.json"


def all_tx_items(tx: dict) -> dict[int, list[str]]:
    """itemId -> list of entryId/groupName locations across whole TOC DB."""
    loc: dict[int, list[str]] = defaultdict(list)
    for mid, e in tx.items():
        for g in e.get("groups", []):
            # groups in parse_tx only have counts; need raw items
            pass
    # re-parse with items
    toc = (TX_ROOT / "TOXIQLOOT.toc").read_text(encoding="utf-8")
    for folder in ("Dungeons", "Raids", "Crafting", "PvP", "Factions", "Collections", "World"):
        path = TX_ROOT / "Data" / folder
        if not path.exists():
            continue
        for f in path.glob("*.lua"):
            rel = f"Data\\{folder}\\{f.name}"
            if rel not in toc:
                continue
            text = f.read_text(encoding="utf-8", errors="replace")
            id_m = re.search(r'\bid\s*=\s*"([^"]+)"', text)
            mid = id_m.group(1) if id_m else f.stem
            for gm in re.finditer(
                r'id\s*=\s*"([^"]+)",\s*\n\s*name\s*=\s*"([^"]+)",(?:\s*\n\s*status\s*=\s*"[^"]+",)?\s*\n\s*items\s*=\s*\{([\s\S]*?)\n\s*\},',
                text,
            ):
                gname = gm.group(2)
                for iid in re.findall(r"itemId\s*=\s*(\d+)", gm.group(3)):
                    loc[int(iid)].append(f"{mid}/{gname}")
    return loc


def is_recipe_like(item_id: int, dj_name_hint: str = "") -> bool:
    # Forever recipe/pattern/blueprint bands seen in DJ diffs
    if 251000 <= item_id <= 254999:
        return True
    if 273000 <= item_id <= 273999 and item_id in range(273080, 273200):
        return True  # many blueprints
    return False


def main() -> None:
    dj_text = (cmp.DJ_ROOT / "Data" / "Dungeons.lua").read_text(encoding="utf-8", errors="replace")
    dj = cmp.parse_dj(dj_text)
    tx = cmp.parse_tx()
    everywhere = all_tx_items(tx)

    # Build per-dungeon DJ boss item sets and TX module item sets
    rows = []
    from collections import Counter

    bucket_counts = Counter()
    unique_missing_in_module = set()
    unique_elsewhere = set()
    unique_recipe = set()
    unique_other_boss = set()

    for dname, ddata in sorted(dj.items()):
        mapped = cmp.map_dj_to_tx(dname, tx)
        tx_module_items: set[int] = set()
        tx_by_group: dict[str, set[int]] = {}
        for mid in mapped:
            for gname, items in tx[mid]["groupItemMap"].items():
                s = set(items)
                tx_module_items |= s
                tx_by_group[cmp.norm(gname)] = tx_by_group.get(cmp.norm(gname), set()) | s

        for b in ddata["bosses"]:
            if b.get("isTrash"):
                # still classify but tag trash
                pass
            for item_id in b["items"]:
                in_module = item_id in tx_module_items
                in_named_boss = item_id in tx_by_group.get(cmp.norm(b["name"]), set())
                locs = everywhere.get(item_id, [])
                in_tx_anywhere = len(locs) > 0
                recipe = is_recipe_like(item_id)

                if in_named_boss:
                    bucket = "E_structural_or_already_on_boss"
                elif in_module and not in_named_boss:
                    bucket = "B_in_module_other_boss_or_group"
                    unique_other_boss.add(item_id)
                elif (not in_module) and in_tx_anywhere:
                    bucket = "C_elsewhere_in_toxiqloot"
                    unique_elsewhere.add(item_id)
                elif (not in_module) and recipe:
                    bucket = "D_recipe_or_special_missing_in_module"
                    unique_recipe.add(item_id)
                    unique_missing_in_module.add(item_id)
                elif not in_module:
                    bucket = "A_missing_in_mapped_module"
                    unique_missing_in_module.add(item_id)
                else:
                    bucket = "E_structural_or_already_on_boss"

                # F if no independent confirmation path yet (all unconfirmed for integration)
                status = "comparison_hint_only"
                bucket_counts[bucket] += 1
                rows.append(
                    {
                        "instance": dname,
                        "boss": b["name"],
                        "npcId_dj_hint_only": b.get("npcId"),
                        "itemId": item_id,
                        "bucket": bucket,
                        "trashBoss": bool(b.get("isTrash")),
                        "txModules": mapped,
                        "txLocationsSample": locs[:5],
                        "status": status,
                        "correction": "none_pending_independent_proof",
                    }
                )

    # Instance-level "onlyInDj" unique recount (previous 403 metric)
    only_dj_unique: set[int] = set()
    for dname, ddata in dj.items():
        mapped = cmp.map_dj_to_tx(dname, tx)
        tx_items: set[int] = set()
        for mid in mapped:
            tx_items.update(tx[mid]["uniqueItems"])
        for b in ddata["bosses"]:
            if b.get("isTrash"):
                continue
            for item_id in b["items"]:
                if item_id not in tx_items:
                    only_dj_unique.add(item_id)

    # Multi-count: same item appearing in multiple DJ boss rows among only-dj set
    multi = Counter()
    for dname, ddata in dj.items():
        mapped = cmp.map_dj_to_tx(dname, tx)
        tx_items = set()
        for mid in mapped:
            tx_items.update(tx[mid]["uniqueItems"])
        for b in ddata["bosses"]:
            for item_id in b["items"]:
                if item_id not in tx_items and not b.get("isTrash"):
                    multi[item_id] += 1

    summary = {
        "note": "Buckets classify DJ loot rows vs TOXIQLOOT. DJ npcIds are hints only, not imported.",
        "previousInstanceLevelOnlyInDjSum": 403,
        "uniqueItemIdsOnlyInMappedModules": len(only_dj_unique),
        "djLootRowsClassified": len(rows),
        "bucketCounts_by_row": dict(bucket_counts),
        "uniqueItems_A_or_D_missing_in_module": len(unique_missing_in_module),
        "uniqueItems_B_other_group": len(unique_other_boss),
        "uniqueItems_C_elsewhere": len(unique_elsewhere),
        "uniqueItems_D_recipe_subset": len(unique_recipe),
        "itemsAppearingOnMultipleDjBosses_among_onlyDj": sum(1 for k, v in multi.items() if v > 1),
        "confirmedMissingIndependent": 0,
        "confirmedWrongBossIndependent": 0,
        "unclear_F": len(rows),
        "rowsSample_A": [r for r in rows if r["bucket"] == "A_missing_in_mapped_module"][:30],
        "rowsSample_D": [r for r in rows if r["bucket"] == "D_recipe_or_special_missing_in_module"][:30],
        "rowsSample_B": [r for r in rows if r["bucket"] == "B_in_module_other_boss_or_group"][:20],
        "rowsSample_C": [r for r in rows if r["bucket"] == "C_elsewhere_in_toxiqloot"][:20],
    }
    OUT.write_text(json.dumps(summary, indent=2, ensure_ascii=False), encoding="utf-8")
    # also write full rows separately
    (TX_ROOT / "docs" / "_classify_dj_403_rows_2026-11-22.json").write_text(
        json.dumps(rows, indent=2, ensure_ascii=False), encoding="utf-8"
    )
    print(json.dumps({k: v for k, v in summary.items() if not k.startswith("rows")}, indent=2))


if __name__ == "__main__":
    main()
