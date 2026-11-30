#!/usr/bin/env python3
"""Rebuild LootSources_Everloot.lua from cached rates/edges (supports sourceNpcId)."""
from __future__ import annotations

import json
from collections import defaultdict
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CACHE = ROOT / "tools" / "_cache_everloot_2026_11_22"
OUT = ROOT / "Data" / "LootSources_Everloot.lua"


def main() -> None:
    blob = json.loads((CACHE / "rates.json").read_text(encoding="utf-8"))
    rates = blob["rates"]
    meta = blob.get("meta") or {}
    edges = []
    ep = CACHE / "edges.json"
    if ep.exists():
        edges = json.loads(ep.read_text(encoding="utf-8")).get("edges") or []

    kind_by: dict[tuple[int, int], str] = {}
    for e in edges:
        if e.get("rel") != "dropped_by" or e.get("fromKind") != "item":
            continue
        if e.get("toKind") not in ("npc", "object"):
            continue
        kind_by[(int(e["fromId"]), int(e["toId"]))] = e["toKind"]

    attr = meta.get("attribution") or {
        "licence": "CC BY-SA 4.0",
        "credit": "Data from Everloot (https://everloot.app), CC BY-SA 4.0.",
        "source": "https://everloot.app/database/drops",
    }
    by_item: dict[int, list] = defaultdict(list)
    skipped = 0
    for row in rates:
        try:
            item_id = int(row["itemId"])
            source_id = int(row.get("sourceObjectId") or row.get("sourceNpcId"))
            kills = int(row.get("kills") or 0)
            rate = float(row["rate"])
        except (KeyError, TypeError, ValueError):
            skipped += 1
            continue
        source_kind = kind_by.get((item_id, source_id), "unknown")
        # Prefer explicit npc when sourceNpcId was used
        if "sourceNpcId" in row and row.get("sourceNpcId") is not None:
            if source_kind == "unknown":
                source_kind = "npc"
        by_item[item_id].append(
            {
                "sourceId": source_id,
                "sourceKind": source_kind,
                "chance": round(rate * 100.0, 4),
                "sampleSize": kills,
                "drops": int(row.get("drops") or 0),
                "tier": str(row.get("tier") or ""),
                "settled": bool(row.get("settled")),
                "sourceName": row.get("sourceName") or "",
            }
        )

    for item_id in by_item:
        by_item[item_id].sort(key=lambda r: (-r["sampleSize"], -r["chance"], r["sourceId"]))

    data_as_of = meta.get("dataAsOf") or ""
    imported_at = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    kind_known = sum(1 for rows in by_item.values() for r in rows if r["sourceKind"] != "unknown")
    row_count = sum(len(v) for v in by_item.values())

    lines = [
        "--[[",
        "  TOXIQLOOT – Forever-observed drop rates (Everloot).",
        "  Source: https://everloot.app/api/rollups/drops (+ /api/edges)",
        f"  Attribution: {attr.get('credit')}",
        f"  Licence: {attr.get('licence')} — ShareAlike applies to THIS data file.",
        "  TOXIQLOOT addon code remains GPL-2.0-only; this attributed dataset is separable.",
        f"  dataAsOf: {data_as_of}",
        f"  importedAt: {imported_at}",
        f"  rates: {len(rates)}  rows: {row_count}  items: {len(by_item)}  kindKnown: {kind_known}  skipped: {skipped}",
        "  Do not invent values. Do not present as official Blizzard drop rates.",
        "]]",
        "",
        "local _, ns = ...",
        "ns.LootSources = ns.LootSources or {}",
        "ns.LootSources.everloot = {",
        f"  dataAsOf = {json.dumps(data_as_of)},",
        f"  importedAt = {json.dumps(imported_at)},",
        "  attribution = {",
        f"    licence = {json.dumps(attr.get('licence') or 'CC BY-SA 4.0')},",
        f"    credit = {json.dumps(attr.get('credit') or '')},",
        f"    source = {json.dumps(attr.get('source') or 'https://everloot.app')},",
        "  },",
        "  byItem = {",
    ]
    for item_id in sorted(by_item):
        lines.append(f"    [{item_id}] = {{")
        for r in by_item[item_id]:
            name = r["sourceName"].replace("\\", "\\\\").replace('"', '\\"')
            name_field = f', sourceName = "{name}"' if name else ""
            lines.append(
                "      { sourceId = %d, sourceKind = %s, chance = %.4f, sampleSize = %d, "
                "drops = %d, tier = %s, settled = %s, provenance = \"forever_observed\", "
                "source = \"everloot\"%s },"
                % (
                    r["sourceId"],
                    json.dumps(r["sourceKind"]),
                    r["chance"],
                    r["sampleSize"],
                    r["drops"],
                    json.dumps(r["tier"]),
                    "true" if r["settled"] else "false",
                    name_field,
                )
            )
        lines.append("    },")
    lines += ["  },", "}", ""]
    OUT.write_text("\n".join(lines), encoding="utf-8")

    # patch importer for next live fetch
    summary = {
        "rates": len(rates),
        "rows": row_count,
        "items": len(by_item),
        "kindKnown": kind_known,
        "skipped": skipped,
        "dataAsOf": data_as_of,
        "importedAt": imported_at,
        "bytes": OUT.stat().st_size,
        "attribution": attr,
    }
    (ROOT / "docs" / "EVERLOOT-IMPORT-SUMMARY-2026-11-22.json").write_text(
        json.dumps(summary, indent=2), encoding="utf-8"
    )
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    main()
