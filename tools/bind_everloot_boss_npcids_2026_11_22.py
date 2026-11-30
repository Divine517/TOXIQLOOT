#!/usr/bin/env python3
"""Bind TX boss groups to Everloot NPC IDs using independent Forever observations.

Rules:
- Never read DungeonJournal for IDs to import.
- Require: sourceName matches group name (normalized) AND at least one shared itemId
  with sampleSize >= 1 (binding), display % still gated at >=5 in UI.
- Prefer higher sampleSize / more shared items.
"""
from __future__ import annotations

import json
import re
from collections import defaultdict
from datetime import datetime, timezone
from pathlib import Path

TX_ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
CACHE = TX_ROOT / "tools" / "_cache_everloot_2026_11_22" / "rates.json"
OUT_LUA = TX_ROOT / "Data" / "BossNpcBindings_Everloot.lua"
OUT_JSON = TX_ROOT / "docs" / "BOSSNPC-BINDINGS-EVERLOOT-2026-11-22.json"


def norm(s: str) -> str:
    s = re.sub(r"(?<=[a-z])(?=[A-Z])", " ", s)
    s = s.lower().replace("'", "").replace("-", " ").replace(":", " ").replace("_", " ")
    for w in ("the ", "lord ", "lady "):
        s = s.replace(w, " ")
    while "  " in s:
        s = s.replace("  ", " ")
    return s.strip()


def parse_tx_groups() -> list[dict]:
    toc = (TX_ROOT / "TOXIQLOOT.toc").read_text(encoding="utf-8")
    groups = []
    for folder in ("Dungeons", "Raids"):
        for f in sorted((TX_ROOT / "Data" / folder).glob("*.lua")):
            rel = f"Data\\{folder}\\{f.name}"
            if rel not in toc:
                continue
            text = f.read_text(encoding="utf-8", errors="replace")
            id_m = re.search(r'\bid\s*=\s*"([^"]+)"', text)
            name_m = re.search(r'\bname\s*=\s*"([^"]+)"', text)
            entry_id = id_m.group(1) if id_m else f.stem
            entry_name = name_m.group(1) if name_m else entry_id
            for gm in re.finditer(
                r'id\s*=\s*"([^"]+)",\s*\n\s*name\s*=\s*"([^"]+)",(?:\s*\n\s*status\s*=\s*"[^"]+",)?\s*\n\s*items\s*=\s*\{([\s\S]*?)\n\s*\},',
                text,
            ):
                gid, gname, body = gm.group(1), gm.group(2), gm.group(3)
                items = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", body)]
                if not items:
                    continue
                if "trash" in gname.lower() or "schlüssel" in gname.lower() or "schl_ssel" in gid:
                    continue
                groups.append(
                    {
                        "entryId": entry_id,
                        "entryName": entry_name,
                        "groupId": gid,
                        "groupName": gname,
                        "items": items,
                        "file": rel.replace("\\", "/"),
                    }
                )
    return groups


def main() -> None:
    rates = json.loads(CACHE.read_text(encoding="utf-8"))["rates"]
    # index: norm(sourceName) -> list of rate rows with npc id
    by_name: dict[str, list] = defaultdict(list)
    by_item_npc: dict[tuple[int, int], dict] = {}
    for r in rates:
        npc = r.get("sourceNpcId") or r.get("sourceObjectId")
        if not npc:
            continue
        npc = int(npc)
        item_id = int(r["itemId"])
        row = {
            "npcId": npc,
            "itemId": item_id,
            "chance": round(float(r["rate"]) * 100.0, 4),
            "sampleSize": int(r.get("kills") or 0),
            "sourceName": r.get("sourceName") or "",
            "tier": r.get("tier") or "",
            "kind": "npc" if r.get("sourceNpcId") else "unknown",
        }
        by_item_npc[(item_id, npc)] = row
        if row["sourceName"]:
            by_name[norm(row["sourceName"])].append(row)

    groups = parse_tx_groups()
    bindings = []
    for g in groups:
        gn = norm(g["groupName"])
        candidates = by_name.get(gn, [])
        # also try exact compact
        if not candidates:
            continue
        # score npcs by shared items + samples
        npc_score: dict[int, dict] = {}
        item_set = set(g["items"])
        for row in candidates:
            if row["itemId"] not in item_set:
                continue
            st = npc_score.setdefault(
                row["npcId"],
                {"npcId": row["npcId"], "shared": 0, "sampleSum": 0, "name": row["sourceName"], "rows": []},
            )
            st["shared"] += 1
            st["sampleSum"] += row["sampleSize"]
            st["rows"].append(row)
        if not npc_score:
            continue
        best = max(npc_score.values(), key=lambda x: (x["shared"], x["sampleSum"]))
        # require at least 1 shared observed item
        if best["shared"] < 1:
            continue
        bindings.append(
            {
                "entryId": g["entryId"],
                "groupId": g["groupId"],
                "groupName": g["groupName"],
                "npcId": best["npcId"],
                "sourceName": best["name"],
                "sharedItems": best["shared"],
                "sampleSum": best["sampleSum"],
                "provenance": "forever_observed",
                "source": "everloot",
                "evidence": "sourceName+itemOverlap",
                "itemChances": [
                    {
                        "itemId": r["itemId"],
                        "chance": r["chance"],
                        "sampleSize": r["sampleSize"],
                        "tier": r["tier"],
                    }
                    for r in sorted(best["rows"], key=lambda x: -x["sampleSize"])
                ],
            }
        )

    # Count boss-scoped everloot usable after bind (sample>=5)
    scoped = 0
    for b in bindings:
        for ic in b["itemChances"]:
            if ic["sampleSize"] >= 5:
                scoped += 1

    imported_at = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    lines = [
        "--[[",
        "  TOXIQLOOT – Boss NPC bindings from Everloot Forever observations.",
        "  Provenance: forever_observed (Everloot CC BY-SA 4.0).",
        "  Method: groupName == sourceName (normalized) AND shared itemId in group loot.",
        "  NOT derived from DungeonJournal. Not official Blizzard rates.",
        f"  importedAt: {imported_at}",
        f"  bindings: {len(bindings)}  bossScopedChances_ge5: {scoped}",
        "]]",
        "",
        "local _, ns = ...",
        "ns.BossNpcBindings = ns.BossNpcBindings or {}",
        "ns.BossNpcBindings.everloot = {",
        f"  importedAt = {json.dumps(imported_at)},",
        "  attribution = {",
        '    licence = "CC BY-SA 4.0",',
        '    credit = "Data from Everloot (https://everloot.app), CC BY-SA 4.0.",',
        '    source = "https://everloot.app/database/drops",',
        "  },",
        "  -- key = entryId .. \"\\0\" .. groupId",
        "  byGroup = {",
    ]
    for b in sorted(bindings, key=lambda x: (x["entryId"], x["groupId"])):
        key = f'{b["entryId"]}\\0{b["groupId"]}'
        lines.append(f'    ["{key}"] = {{')
        lines.append(f'      entryId = "{b["entryId"]}", groupId = "{b["groupId"]}",')
        lines.append(f'      groupName = {json.dumps(b["groupName"])},')
        lines.append(f'      npcId = {b["npcId"]}, sourceName = {json.dumps(b["sourceName"])},')
        lines.append(
            '      provenance = "forever_observed", source = "everloot", evidence = "sourceName+itemOverlap",'
        )
        lines.append(f'      sharedItems = {b["sharedItems"]}, sampleSum = {b["sampleSum"]},')
        lines.append("      itemChances = {")
        for ic in b["itemChances"]:
            lines.append(
                f'        {{ itemId = {ic["itemId"]}, chance = {ic["chance"]}, sampleSize = {ic["sampleSize"]}, tier = {json.dumps(ic["tier"])} }},'
            )
        lines.append("      },")
        lines.append("    },")
    lines += ["  },", "}", ""]
    OUT_LUA.write_text("\n".join(lines), encoding="utf-8")
    summary = {
        "bindings": len(bindings),
        "bossScopedChances_ge5": scoped,
        "importedAt": imported_at,
        "sample": bindings[:15],
        "bytes": OUT_LUA.stat().st_size,
    }
    OUT_JSON.write_text(json.dumps(summary, indent=2, ensure_ascii=False), encoding="utf-8")
    print("bindings", len(bindings), "scoped>=5", scoped, "bytes", OUT_LUA.stat().st_size)


if __name__ == "__main__":
    main()
