#!/usr/bin/env python3
"""Fetch Everloot rates only (no edges) after rate-limit cooldown."""
from __future__ import annotations

import json
import time
import urllib.error
import urllib.request
from collections import defaultdict
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CACHE = ROOT / "tools" / "_cache_everloot_2026_11_22"
OUT = ROOT / "Data" / "LootSources_Everloot.lua"
UA = {"User-Agent": "TOXIQLOOT-importer/1.0 (+private guild; attribution Everloot CC BY-SA 4.0)"}


def fetch(url: str) -> dict:
    delay = 5.0
    for i in range(10):
        try:
            req = urllib.request.Request(url, headers=UA)
            with urllib.request.urlopen(req, timeout=90) as r:
                return json.loads(r.read())
        except urllib.error.HTTPError as e:
            print(f"  HTTP {e.code}, sleep {delay:.0f}s (attempt {i+1})")
            time.sleep(delay)
            delay = min(delay * 1.7, 90)
        except Exception as e:
            print(f"  err {e}, sleep {delay:.0f}s")
            time.sleep(delay)
            delay = min(delay * 1.7, 90)
    raise SystemExit("fetch failed")


def main() -> None:
    CACHE.mkdir(parents=True, exist_ok=True)
    rates_path = CACHE / "rates.json"
    if rates_path.exists():
        blob = json.loads(rates_path.read_text(encoding="utf-8"))
        rates, meta = blob["rates"], blob.get("meta") or {}
        print("cached rates", len(rates))
    else:
        print("Cooldown 90s…")
        time.sleep(90)
        rates = []
        meta = {}
        offset = 0
        while True:
            url = f"https://everloot.app/api/rollups/drops?offset={offset}&limit=500"
            data = fetch(url)
            meta = {k: data.get(k) for k in ("dataAsOf", "attribution", "totalRates")}
            chunk = data.get("rates") or []
            rates.extend(chunk)
            print("rates", len(rates), "/", data.get("totalRates"))
            if not chunk or not data.get("next") or len(rates) >= (data.get("totalRates") or 0):
                break
            offset += 500
            time.sleep(2.5)
        rates_path.write_text(json.dumps({"rates": rates, "meta": meta}), encoding="utf-8")

    attr = meta.get("attribution") or {
        "licence": "CC BY-SA 4.0",
        "credit": "Data from Everloot (https://everloot.app), CC BY-SA 4.0.",
        "source": "https://everloot.app/database/drops",
    }
    by_item: dict[int, list] = defaultdict(list)
    for row in rates:
        try:
            item_id = int(row["itemId"])
            source_id = int(row["sourceObjectId"])
            kills = int(row.get("kills") or 0)
            rate = float(row["rate"])
        except (KeyError, TypeError, ValueError):
            continue
        by_item[item_id].append(
            {
                "sourceId": source_id,
                "sourceKind": "unknown",
                "chance": round(rate * 100.0, 4),
                "sampleSize": kills,
                "drops": int(row.get("drops") or 0),
                "tier": str(row.get("tier") or ""),
                "settled": bool(row.get("settled")),
            }
        )
    for item_id in by_item:
        by_item[item_id].sort(key=lambda r: (-r["sampleSize"], -r["chance"], r["sourceId"]))

    data_as_of = meta.get("dataAsOf") or ""
    imported_at = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    lines = [
        "--[[",
        "  TOXIQLOOT – Forever-observed drop rates (Everloot).",
        "  Source: https://everloot.app/api/rollups/drops",
        f"  Attribution: {attr.get('credit')}",
        f"  Licence: {attr.get('licence')} — ShareAlike applies to THIS data file.",
        "  TOXIQLOOT addon code remains GPL-2.0-only; this attributed dataset is separable.",
        f"  dataAsOf: {data_as_of}",
        f"  importedAt: {imported_at}",
        f"  rates: {len(rates)}  items: {len(by_item)}  edges: 0 (deferred; sourceKind=unknown)",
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
        "items": len(by_item),
        "dataAsOf": data_as_of,
        "importedAt": imported_at,
        "bytes": OUT.stat().st_size,
        "attribution": attr,
        "edges": 0,
    }
    (ROOT / "docs" / "EVERLOOT-IMPORT-SUMMARY-2026-11-22.json").write_text(
        json.dumps(summary, indent=2), encoding="utf-8"
    )
    print("Wrote", OUT, "items", len(by_item), "bytes", OUT.stat().st_size)


if __name__ == "__main__":
    main()
