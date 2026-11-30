#!/usr/bin/env python3
"""Infer TX boss group NPC IDs by majority vote from classic DropRates.byItem.

Provenance: classic_reference (AtlasLoot-derived DropRates). Not Forever-observed.
Used only to attach npcId for later Everloot matching by numeric id.
Does not invent IDs: only IDs already present in DropRates for the group's items.
"""
from __future__ import annotations

import json
import re
from collections import Counter, defaultdict
from datetime import datetime, timezone
from pathlib import Path

TX_ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
DR = TX_ROOT / "Data" / "DropRates.lua"
CACHE = TX_ROOT / "tools" / "_cache_everloot_2026_11_22" / "rates.json"
OUT_LUA = TX_ROOT / "Data" / "BossNpcBindings_DropRatesVote.lua"
OUT_JSON = TX_ROOT / "docs" / "BOSSNPC-BINDINGS-DROPRATES-VOTE-2026-11-22.json"
OUT_COMBINED = TX_ROOT / "Data" / "BossNpcBindings_Combined.lua"


def parse_droprates(text: str) -> dict[int, list[tuple[int, float]]]:
    by: dict[int, list[tuple[int, float]]] = {}
    # Rows look like: D[872] = { {644, 3.91} } or multiple inner pairs
    for m in re.finditer(
        r"D\[(\d+)\]\s*=\s*\{\s*((?:\{\s*\d+\s*,\s*[0-9.]+\s*\}\s*,?\s*)+)\s*\}",
        text,
    ):
        item = int(m.group(1))
        rows = [
            (int(n), float(r))
            for n, r in re.findall(r"\{\s*(\d+)\s*,\s*([0-9.]+)\s*\}", m.group(2))
        ]
        if rows:
            by[item] = rows
    return by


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
            entry_id = id_m.group(1) if id_m else f.stem
            for gm in re.finditer(
                r'id\s*=\s*"([^"]+)",\s*\n\s*name\s*=\s*"([^"]+)",(?:\s*\n\s*status\s*=\s*"[^"]+",)?\s*\n\s*items\s*=\s*\{([\s\S]*?)\n\s*\},',
                text,
            ):
                gid, gname, body = gm.group(1), gm.group(2), gm.group(3)
                items = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", body)]
                if not items:
                    continue
                low = gname.lower()
                if "trash" in low or "schlüssel" in low or "key" == low:
                    continue
                groups.append(
                    {"entryId": entry_id, "groupId": gid, "groupName": gname, "items": items}
                )
    return groups


def main() -> None:
    dr = parse_droprates(DR.read_text(encoding="utf-8", errors="replace"))
    rates = json.loads(CACHE.read_text(encoding="utf-8"))["rates"]
    ever_by_item_npc: dict[tuple[int, int], dict] = {}
    for r in rates:
        npc = r.get("sourceNpcId") or r.get("sourceObjectId")
        if not npc:
            continue
        key = (int(r["itemId"]), int(npc))
        ever_by_item_npc[key] = {
            "chance": round(float(r["rate"]) * 100.0, 4),
            "sampleSize": int(r.get("kills") or 0),
            "tier": str(r.get("tier") or ""),
            "sourceName": r.get("sourceName") or "",
        }

    bindings = []
    forever_scoped = 0
    for g in parse_tx_groups():
        votes: Counter = Counter()
        for iid in g["items"]:
            for npc, _rate in dr.get(iid, []):
                votes[npc] += 1
        if not votes:
            continue
        npcId, vote_n = votes.most_common(1)[0]
        # require clear majority: at least 2 items agree, or 1 item if group size 1
        if vote_n < 2 and len(g["items"]) > 1:
            # allow if vote_n / items_with_rates >= 0.5 and vote_n >= 1
            items_with = sum(1 for iid in g["items"] if iid in dr)
            if items_with == 0 or vote_n / items_with < 0.5:
                continue
        item_chances = []
        for iid in g["items"]:
            er = ever_by_item_npc.get((iid, npcId))
            if er:
                item_chances.append(
                    {
                        "itemId": iid,
                        "chance": er["chance"],
                        "sampleSize": er["sampleSize"],
                        "tier": er["tier"],
                        "provenance": "forever_observed",
                    }
                )
                if er["sampleSize"] >= 5:
                    forever_scoped += 1
        bindings.append(
            {
                "entryId": g["entryId"],
                "groupId": g["groupId"],
                "groupName": g["groupName"],
                "npcId": npcId,
                "voteCount": vote_n,
                "provenance": "classic_reference",
                "source": "droprates_vote",
                "evidence": "majority DropRates npc among group items",
                "itemChances": item_chances,
            }
        )

    imported_at = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    # Write DropRatesVote file
    lines = [
        "--[[",
        "  TOXIQLOOT – Boss NPC IDs inferred from classic DropRates majority vote.",
        "  provenance = classic_reference (NOT forever_observed).",
        "  Forever % only when Everloot has same npcId+itemId.",
        f"  importedAt: {imported_at}",
        f"  bindings: {len(bindings)} foreverScoped_ge5: {forever_scoped}",
        "]]",
        "",
        "local _, ns = ...",
        "ns.BossNpcBindings = ns.BossNpcBindings or {}",
        "ns.BossNpcBindings.dropratesVote = {",
        f"  importedAt = {json.dumps(imported_at)},",
        "  byGroup = {",
    ]
    for b in sorted(bindings, key=lambda x: (x["entryId"], x["groupId"])):
        key = f'{b["entryId"]}\\0{b["groupId"]}'
        lines.append(f'    ["{key}"] = {{')
        lines.append(f'      entryId = "{b["entryId"]}", groupId = "{b["groupId"]}",')
        lines.append(f'      groupName = {json.dumps(b["groupName"])}, npcId = {b["npcId"]},')
        lines.append(
            f'      voteCount = {b["voteCount"]}, provenance = "classic_reference", source = "droprates_vote",'
        )
        lines.append('      evidence = "majority DropRates npc among group items",')
        lines.append("      itemChances = {")
        for ic in b["itemChances"]:
            lines.append(
                f'        {{ itemId = {ic["itemId"]}, chance = {ic["chance"]}, sampleSize = {ic["sampleSize"]}, tier = {json.dumps(ic["tier"])}, provenance = "forever_observed" }},'
            )
        lines.append("      },")
        lines.append("    },")
    lines += ["  },", "}", ""]
    OUT_LUA.write_text("\n".join(lines), encoding="utf-8")

    # Combined view for runtime: prefer dropratesVote bindings (everloot name bind was empty)
    comb = [
        "--[[ Combined boss NPC bindings loader hint: dropratesVote primary. ]]",
        "local _, ns = ...",
        "ns.BossNpcBindings = ns.BossNpcBindings or {}",
        "-- Merge dropratesVote into everloot.byGroup slot used by BossNpcBindings.lua",
        "do",
        "  local src = ns.BossNpcBindings.dropratesVote and ns.BossNpcBindings.dropratesVote.byGroup",
        "  if src then",
        "    ns.BossNpcBindings.everloot = ns.BossNpcBindings.everloot or { byGroup = {}, attribution = { credit = \"DropRates vote + Everloot when matched\", licence = \"mixed\" } }",
        "    ns.BossNpcBindings.everloot.byGroup = ns.BossNpcBindings.everloot.byGroup or {}",
        "    for k, v in pairs(src) do",
        "      ns.BossNpcBindings.everloot.byGroup[k] = v",
        "    end",
        "  end",
        "end",
        "",
    ]
    OUT_COMBINED.write_text("\n".join(comb), encoding="utf-8")

    summary = {
        "bindings": len(bindings),
        "foreverScoped_ge5": forever_scoped,
        "groupsWithForeverItemChances": sum(1 for b in bindings if b["itemChances"]),
        "sample": bindings[:20],
        "bytes": OUT_LUA.stat().st_size,
    }
    OUT_JSON.write_text(json.dumps(summary, indent=2, ensure_ascii=False), encoding="utf-8")
    print(json.dumps({k: summary[k] for k in summary if k != "sample"}, indent=2))
    print("sample groups", [(b["groupName"], b["npcId"], b["voteCount"], len(b["itemChances"])) for b in bindings[:12]])


if __name__ == "__main__":
    main()
