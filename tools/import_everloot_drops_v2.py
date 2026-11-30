#!/usr/bin/env python3
"""Import Everloot drop rates (rates-first; edges optional with backoff).

v2: survives HTTP 429 by writing rates even if edge kind enrichment is partial.
"""
from __future__ import annotations

import json
import time
import urllib.error
import urllib.request
from collections import defaultdict
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "Data" / "LootSources_Everloot.lua"
CACHE = ROOT / "tools" / "_cache_everloot_2026_11_22"
UA = {"User-Agent": "TOXIQLOOT-importer/1.0 (+private guild; attribution Everloot CC BY-SA 4.0)"}
BASE = "https://everloot.app"
LIMIT = 500


def fetch(url: str, retries: int = 6) -> dict:
    delay = 2.0
    for attempt in range(retries):
        try:
            req = urllib.request.Request(url, headers=UA)
            with urllib.request.urlopen(req, timeout=90) as r:
                return json.loads(r.read())
        except urllib.error.HTTPError as e:
            if e.code in (429, 503) and attempt < retries - 1:
                print(f"  HTTP {e.code}, sleep {delay:.0f}s…")
                time.sleep(delay)
                delay = min(delay * 1.8, 60)
                continue
            raise


def paginate(path: str, list_key: str, total_key: str | None, sleep: float) -> tuple[list, dict]:
    offset = 0
    rows: list = []
    meta: dict = {}
    while True:
        url = f"{BASE}{path}{'&' if '?' in path else '?'}offset={offset}&limit={LIMIT}"
        data = fetch(url)
        meta = {k: data.get(k) for k in ("generatedAt", "dataAsOf", "attribution", "stats", "total", "totalRates")}
        chunk = data.get(list_key) or []
        rows.extend(chunk)
        total = data.get(total_key) or data.get("total") or 0
        print(f"  {path}: {len(rows)}/{total or '?'} (+{len(chunk)})")
        if not chunk or (total and len(rows) >= total) or not data.get("next"):
            break
        offset += LIMIT
        time.sleep(sleep)
    return rows, meta


def load_or_fetch_rates() -> tuple[list, dict]:
    CACHE.mkdir(parents=True, exist_ok=True)
    rates_path = CACHE / "rates.json"
    if rates_path.exists():
        blob = json.loads(rates_path.read_text(encoding="utf-8"))
        print("Using cached rates:", len(blob["rates"]))
        return blob["rates"], blob.get("meta") or {}
    print("Fetching rates…")
    rates, meta = paginate("/api/rollups/drops", "rates", "totalRates", 0.5)
    rates_path.write_text(json.dumps({"rates": rates, "meta": meta}), encoding="utf-8")
    return rates, meta


def load_or_fetch_edges() -> tuple[list, dict]:
    CACHE.mkdir(parents=True, exist_ok=True)
    edges_path = CACHE / "edges.json"
    if edges_path.exists():
        blob = json.loads(edges_path.read_text(encoding="utf-8"))
        print("Using cached edges:", len(blob["edges"]))
        return blob["edges"], blob.get("meta") or {}
    print("Fetching edges (slow, rate-limited)…")
    try:
        edges, meta = paginate("/api/edges", "edges", "total", 1.2)
        edges_path.write_text(json.dumps({"edges": edges, "meta": meta}), encoding="utf-8")
        return edges, meta
    except Exception as e:
        print("Edges incomplete:", e)
        # Save partial if any page files exist — none; return empty
        return [], {}


def main() -> None:
    rates, rate_meta = load_or_fetch_rates()
    time.sleep(3)
    edges, edge_meta = load_or_fetch_edges()

    kind_by: dict[tuple[int, int], str] = {}
    for e in edges:
        if e.get("rel") != "dropped_by" or e.get("fromKind") != "item":
            continue
        to_kind = e.get("toKind")
        if to_kind not in ("npc", "object"):
            continue
        kind_by[(int(e["fromId"]), int(e["toId"]))] = to_kind

    by_item: dict[int, list] = defaultdict(list)
    skipped = 0
    for row in rates:
        try:
            item_id = int(row["itemId"])
            source_id = int(row["sourceObjectId"])
            kills = int(row.get("kills") or 0)
            rate = float(row["rate"])
        except (KeyError, TypeError, ValueError):
            skipped += 1
            continue
        chance_pct = round(rate * 100.0, 4)
        source_kind = kind_by.get((item_id, source_id), "unknown")
        by_item[item_id].append(
            {
                "sourceId": source_id,
                "sourceKind": source_kind,
                "chance": chance_pct,
                "sampleSize": kills,
                "drops": int(row.get("drops") or 0),
                "tier": str(row.get("tier") or ""),
                "settled": bool(row.get("settled")),
            }
        )

    for item_id in by_item:
        by_item[item_id].sort(key=lambda r: (-r["sampleSize"], -r["chance"], r["sourceId"]))

    attr = rate_meta.get("attribution") or {
        "licence": "CC BY-SA 4.0",
        "credit": "Data from Everloot (https://everloot.app), CC BY-SA 4.0.",
        "source": "https://everloot.app/database/drops",
    }
    data_as_of = rate_meta.get("dataAsOf") or edge_meta.get("dataAsOf") or ""
    imported_at = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    kind_known = sum(1 for rows in by_item.values() for r in rows if r["sourceKind"] != "unknown")

    lines = [
        "--[[",
        "  TOXIQLOOT – Forever-observed drop rates (Everloot).",
        "  Source: https://everloot.app/api/rollups/drops (+ /api/edges when available)",
        f"  Attribution: {attr.get('credit') or attr}",
        f"  Licence: {attr.get('licence') or 'CC BY-SA 4.0'} — ShareAlike applies to THIS data file.",
        "  TOXIQLOOT addon code remains GPL-2.0-only; this attributed dataset is separable.",
        f"  dataAsOf: {data_as_of}",
        f"  importedAt: {imported_at}",
        f"  rates: {len(rates)}  edges: {len(edges)}  items: {len(by_item)}  kindKnown: {kind_known}  skipped: {skipped}",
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

    lines.append("  },")
    lines.append("}")
    lines.append("")

    OUT.write_text("\n".join(lines), encoding="utf-8")
    summary = {
        "out": str(OUT),
        "rates": len(rates),
        "edges": len(edges),
        "items": len(by_item),
        "kindKnown": kind_known,
        "skipped": skipped,
        "dataAsOf": data_as_of,
        "importedAt": imported_at,
        "attribution": attr,
        "bytes": OUT.stat().st_size,
    }
    (ROOT / "docs" / "EVERLOOT-IMPORT-SUMMARY-2026-11-22.json").write_text(
        json.dumps(summary, indent=2), encoding="utf-8"
    )
    print("Wrote", OUT, "items=", len(by_item), "kindKnown=", kind_known)


if __name__ == "__main__":
    main()
