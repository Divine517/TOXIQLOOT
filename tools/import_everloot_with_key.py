#!/usr/bin/env python3
"""Import Everloot drop rates using EVERLOOT_API_KEY (Bearer). Never commit the key."""
from __future__ import annotations

import json
import os
import time
import urllib.error
import urllib.request
from collections import defaultdict
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CACHE = ROOT / "tools" / "_cache_everloot_2026_11_22"
OUT = ROOT / "Data" / "LootSources_Everloot.lua"
KEY_FILE = ROOT / "tools" / ".everloot_api_key"  # gitignored locally


def load_key() -> str:
    key = os.environ.get("EVERLOOT_API_KEY", "").strip()
    if not key and KEY_FILE.exists():
        key = KEY_FILE.read_text(encoding="utf-8").strip()
    if not key.startswith("evl_"):
        raise SystemExit("Set EVERLOOT_API_KEY or tools/.everloot_api_key")
    return key


def fetch(url: str, key: str) -> dict:
    headers = {
        "User-Agent": "TOXIQLOOT-importer/1.0",
        "Authorization": f"Bearer {key}",
    }
    delay = 2.0
    for _ in range(8):
        try:
            req = urllib.request.Request(url, headers=headers)
            with urllib.request.urlopen(req, timeout=90) as r:
                return json.loads(r.read())
        except urllib.error.HTTPError as e:
            print("HTTP", e.code, "Retry-After", e.headers.get("Retry-After"), flush=True)
            time.sleep(delay)
            delay = min(delay * 2, 60)
    raise SystemExit("fetch failed")


def paginate(path: str, list_key: str, total_key: str, key: str) -> tuple[list, dict]:
    rows: list = []
    meta: dict = {}
    offset = 0
    while True:
        url = f"https://everloot.app{path}?offset={offset}&limit=5000"
        data = fetch(url, key)
        meta = {k: data.get(k) for k in ("dataAsOf", "attribution", "totalRates", "total")}
        chunk = data.get(list_key) or []
        rows.extend(chunk)
        total = data.get(total_key) or data.get("total") or 0
        print(f"{path}: {len(rows)}/{total}", flush=True)
        if not chunk or not data.get("next") or (total and len(rows) >= total):
            break
        offset += len(chunk)
        time.sleep(0.15)
    return rows, meta


def main() -> None:
    CACHE.mkdir(parents=True, exist_ok=True)
    key = load_key()
    # persist key locally only (not in Data/, not in docs)
    KEY_FILE.write_text(key + "\n", encoding="utf-8")

    rates, rate_meta = paginate("/api/rollups/drops", "rates", "totalRates", key)
    (CACHE / "rates.json").write_text(
        json.dumps({"rates": rates, "meta": rate_meta}), encoding="utf-8"
    )

    edges: list = []
    try:
        edges, _ = paginate("/api/edges", "edges", "total", key)
        (CACHE / "edges.json").write_text(json.dumps({"edges": edges}), encoding="utf-8")
    except Exception as e:
        print("edges skip", e, flush=True)

    kind_by: dict[tuple[int, int], str] = {}
    for e in edges:
        if e.get("rel") != "dropped_by" or e.get("fromKind") != "item":
            continue
        if e.get("toKind") not in ("npc", "object"):
            continue
        kind_by[(int(e["fromId"]), int(e["toId"]))] = e["toKind"]

    attr = rate_meta.get("attribution") or {
        "licence": "CC BY-SA 4.0",
        "credit": "Data from Everloot (https://everloot.app), CC BY-SA 4.0.",
        "source": "https://everloot.app/database/drops",
    }
    by_item: dict[int, list] = defaultdict(list)
    for row in rates:
        try:
            item_id = int(row["itemId"])
            # Authenticated feed may use sourceNpcId instead of sourceObjectId.
            source_id = int(row.get("sourceObjectId") or row.get("sourceNpcId"))
            kills = int(row.get("kills") or 0)
            rate = float(row["rate"])
        except (KeyError, TypeError, ValueError):
            continue
        source_kind = kind_by.get((item_id, source_id), "unknown")
        if row.get("sourceNpcId") is not None and source_kind == "unknown":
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

    data_as_of = rate_meta.get("dataAsOf") or ""
    imported_at = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    kind_known = sum(1 for rows in by_item.values() for r in rows if r["sourceKind"] != "unknown")

    lines = [
        "--[[",
        "  TOXIQLOOT – Forever-observed drop rates (Everloot).",
        "  Source: https://everloot.app/api/rollups/drops (+ /api/edges)",
        f"  Attribution: {attr.get('credit')}",
        f"  Licence: {attr.get('licence')} — ShareAlike applies to THIS data file.",
        "  TOXIQLOOT addon code remains GPL-2.0-only; this attributed dataset is separable.",
        f"  dataAsOf: {data_as_of}",
        f"  importedAt: {imported_at}",
        f"  rates: {len(rates)}  edges: {len(edges)}  items: {len(by_item)}  kindKnown: {kind_known}",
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
            lines.append(
                "      { sourceId = %d, sourceKind = %s, chance = %.4f, sampleSize = %d, "
                "drops = %d, tier = %s, settled = %s, provenance = \"forever_observed\", source = \"everloot\" },"
                % (
                    r["sourceId"],
                    json.dumps(r["sourceKind"]),
                    r["chance"],
                    r["sampleSize"],
                    r["drops"],
                    json.dumps(r["tier"]),
                    "true" if r["settled"] else "false",
                )
            )
        lines.append("    },")
    lines += ["  },", "}", ""]
    OUT.write_text("\n".join(lines), encoding="utf-8")

    summary = {
        "rates": len(rates),
        "edges": len(edges),
        "items": len(by_item),
        "kindKnown": kind_known,
        "dataAsOf": data_as_of,
        "importedAt": imported_at,
        "bytes": OUT.stat().st_size,
        "attribution": attr,
    }
    (ROOT / "docs" / "EVERLOOT-IMPORT-SUMMARY-2026-11-22.json").write_text(
        json.dumps(summary, indent=2), encoding="utf-8"
    )
    print(
        "DONE items",
        len(by_item),
        "rates",
        len(rates),
        "kindKnown",
        kind_known,
        "bytes",
        OUT.stat().st_size,
        flush=True,
    )


if __name__ == "__main__":
    main()
