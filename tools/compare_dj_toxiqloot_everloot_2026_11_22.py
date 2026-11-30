#!/usr/bin/env python3
"""Read-only compare ForeverDungeonJournal ↔ TOXIQLOOT ↔ Everloot.

Does NOT copy DJ data into TOXIQLOOT. Writes analysis JSON + summary only.
"""
from __future__ import annotations

import json
import re
from collections import defaultdict
from pathlib import Path

DJ_ROOT = Path(r"E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\ForeverDungeonJournal")
TX_ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
OUT_JSON = TX_ROOT / "docs" / "_compare_dj_toxiqloot_everloot_2026_11_22.json"


def parse_dj_dungeons(text: str) -> dict:
    """Extract dungeon -> bosses with npcID and loot item ids from FDJ.DB."""
    # Split top-level dungeon entries: ["Name"] = {
    dungeons: dict = {}
    # Find each dungeon key at indent 4 spaces under FDJ.DB
    for m in re.finditer(r'\n    \["([^"]+)"\]\s*=\s*\{', text):
        name = m.group(1)
        start = m.end()
        # find matching close for this dungeon table — heuristic: next \n    [" or end of FDJ.DB
        nxt = re.search(r'\n    \["[^"]+"\]\s*=\s*\{', text[start:])
        end = start + nxt.start() if nxt else len(text)
        body = text[start:end]
        bosses = []
        # boss blocks: name = "...", ... npcID = N, ... loot = { ... },
        for bm in re.finditer(
            r"\{\s*\n\s*name\s*=\s*\"([^\"]+)\"[\s\S]*?(?=\{\s*\n\s*name\s*=\s*\"|\n\s*\},\s*\n\s*quests|\n\s*\},\s*\n\s*\[|$)",
            body,
        ):
            # too greedy; use simpler: find npcID near name within bosses = {
            pass

        # Simpler approach: within bosses = { ... }, find each name/npcID/loot
        bm = re.search(r"bosses\s*=\s*\{([\s\S]*)", body)
        if not bm:
            dungeons[name] = {"bosses": [], "foreverHint": "forever" in body.lower() or name in (
                "Hall of Thanes", "Ruins of Lordaeron", "City of Dalaran", "Shaper's Terrace",
                "Blackmaw Hold", "Alcaz Prison", "Krol'dok Stronghold", "Excavation Site: Wetlands",
                "The Drowned City", "Enchantresses' Spire",
            )}
            continue
        # take until we hit a line that looks like end of bosses (quests already before usually)
        # bosses often last major field — cut at \n    }, before next dungeon already applied
        bosses_body = bm.group(1)
        # split individual boss tables starting with name =
        for chunk in re.finditer(
            r"\{\s*\n(\s*)name\s*=\s*\"([^\"]+)\"([\s\S]*?)\n\1\},",
            bosses_body,
        ):
            bname = chunk.group(2)
            cbody = chunk.group(3)
            npc_m = re.search(r"npcID\s*=\s*(\d+)", cbody)
            npc = int(npc_m.group(1)) if npc_m else None
            loot_m = re.search(r"loot\s*=\s*\{([\s\S]*?)\}", cbody)
            items = []
            if loot_m:
                items = [int(x) for x in re.findall(r"\{\s*(\d+)\s*,", loot_m.group(1))]
            # skip pure trash? still include
            bosses.append({"name": bname, "npcId": npc, "items": items, "itemCount": len(items)})
        dungeons[name] = {
            "bosses": bosses,
            "bossCount": len(bosses),
            "itemLinks": sum(b["itemCount"] for b in bosses),
            "npcIds": [b["npcId"] for b in bosses if b["npcId"]],
        }
    return dungeons


def parse_tx_modules() -> dict:
    """Parse TOXIQLOOT dungeon/raid lua modules from TOC-active complete prefer."""
    toc = (TX_ROOT / "TOXIQLOOT.toc").read_text(encoding="utf-8")
    entries: dict = {}
    for folder in ("Dungeons", "Raids"):
        path = TX_ROOT / "Data" / folder
        for f in sorted(path.glob("*.lua")):
            rel = f"Data\\{folder}\\{f.name}"
            if rel not in toc:
                continue
            text = f.read_text(encoding="utf-8", errors="replace")
            id_m = re.search(r'id\s*=\s*"([^"]+)"', text)
            name_m = re.search(r'name\s*=\s*"([^"]+)"', text)
            mid = id_m.group(1) if id_m else f.stem
            mname = name_m.group(1) if name_m else mid
            groups = []
            for gm in re.finditer(
                r'id\s*=\s*"([^"]+)",\s*\n\s*name\s*=\s*"([^"]+)",(?:\s*\n\s*status\s*=\s*"[^"]+",)?\s*\n\s*items\s*=\s*\{([\s\S]*?)\n\s*\},',
                text,
            ):
                items = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", gm.group(3))]
                groups.append({"id": gm.group(1), "name": gm.group(2), "items": items})
            all_items = set()
            for g in groups:
                all_items.update(g["items"])
            entries[mid] = {
                "file": rel.replace("\\", "/"),
                "folder": folder,
                "name": mname,
                "groups": groups,
                "uniqueItems": sorted(all_items),
                "itemCount": len(all_items),
                "emptyGroups": sum(1 for g in groups if not g["items"]),
            }
    return entries


def load_everloot() -> dict[int, list]:
    p = TX_ROOT / "Data" / "LootSources_Everloot.lua"
    if not p.exists():
        return {}
    text = p.read_text(encoding="utf-8", errors="replace")
    by_item: dict[int, list] = defaultdict(list)
    current = None
    for line in text.splitlines():
        m = re.match(r"\s*\[(\d+)\]\s*=\s*\{", line)
        if m:
            current = int(m.group(1))
            continue
        if current is None:
            continue
        sm = re.search(
            r"sourceId\s*=\s*(\d+).*?chance\s*=\s*([0-9.]+).*?sampleSize\s*=\s*(\d+)",
            line,
        )
        if sm:
            by_item[current].append(
                {
                    "sourceId": int(sm.group(1)),
                    "chance": float(sm.group(2)),
                    "sampleSize": int(sm.group(3)),
                }
            )
    return by_item


def fuzzy_map_names(dj_name: str, tx_entries: dict) -> list[str]:
    """Map DJ dungeon name to TOXIQLOOT module ids by normalized name."""
    def norm(s: str) -> str:
        s = s.lower()
        for a, b in [
            ("'", ""),
            ("-", " "),
            (":", " "),
            ("the ", ""),
            ("  ", " "),
        ]:
            s = s.replace(a, b)
        return s.strip()

    dn = norm(dj_name)
    hits = []
    for mid, e in tx_entries.items():
        tn = norm(e["name"])
        tid = norm(mid.replace("_", " "))
        if dn == tn or dn == tid or dn in tn or tn in dn or dn.replace(" ", "") == tn.replace(" ", ""):
            hits.append(mid)
    return hits


def main() -> None:
    dj_text = (DJ_ROOT / "Data" / "Dungeons.lua").read_text(encoding="utf-8", errors="replace")
    dj = parse_dj_dungeons(dj_text)
    tx = parse_tx_modules()
    ever = load_everloot()

    # Everloot index by sourceId
    by_npc: dict[int, list] = defaultdict(list)
    for item_id, rows in ever.items():
        for r in rows:
            by_npc[r["sourceId"]].append({"itemId": item_id, **r})

    forever_focus = [
        "Hall of Thanes",
        "Ruins of Lordaeron",
        "City of Dalaran",
        "Shaper's Terrace",
        "Blackmaw Hold",
        "Alcaz Prison",
        "Krol'dok Stronghold",
        "Excavation Site: Wetlands",
        "The Drowned City",
    ]
    empty_tx_raids = ["BarrowDeepsRaid", "MountHyjal", "OnyxiasLairNew"]

    comparisons = []
    for dname, ddata in sorted(dj.items()):
        mapped = fuzzy_map_names(dname, tx)
        dj_items = set()
        for b in ddata.get("bosses", []):
            dj_items.update(b["items"])
        tx_items = set()
        for mid in mapped:
            tx_items.update(tx[mid]["uniqueItems"])
        only_dj = sorted(dj_items - tx_items)
        only_tx = sorted(tx_items - dj_items)
        both = sorted(dj_items & tx_items)

        # Everloot boss-scoped matches via DJ npcId
        ever_boss_links = 0
        ever_boss_details = []
        for b in ddata.get("bosses", []):
            npc = b.get("npcId")
            if not npc:
                continue
            for item_id in b["items"]:
                rows = ever.get(item_id) or []
                for r in rows:
                    if r["sourceId"] == npc and r["sampleSize"] >= 5:
                        ever_boss_links += 1
                        if len(ever_boss_details) < 20:
                            ever_boss_details.append(
                                {
                                    "boss": b["name"],
                                    "npcId": npc,
                                    "itemId": item_id,
                                    "chance": r["chance"],
                                    "sampleSize": r["sampleSize"],
                                }
                            )

        comparisons.append(
            {
                "djName": dname,
                "djBosses": ddata.get("bossCount", len(ddata.get("bosses", []))),
                "djItemLinks": ddata.get("itemLinks", 0),
                "djNpcIds": len(ddata.get("npcIds", [])),
                "txModules": mapped,
                "overlapItems": len(both),
                "onlyInDj": len(only_dj),
                "onlyInTx": len(only_tx),
                "onlyInDjSample": only_dj[:15],
                "everlootBossScopedLinks": ever_boss_links,
                "everlootBossScopedSample": ever_boss_details,
                "foreverFocus": dname in forever_focus,
            }
        )

    # Empty TX raids vs DJ
    raid_check = {}
    for rid in empty_tx_raids:
        raid_check[rid] = {
            "tx": tx.get(rid, {}),
            "djNameHits": [c["djName"] for c in comparisons if rid.lower().replace("raid", "") in c["djName"].lower().replace(" ", "")
                           or any(x in c["djName"].lower() for x in {
                               "BarrowDeepsRaid": ["barrow"],
                               "MountHyjal": ["hyjal"],
                               "OnyxiasLairNew": ["onyxia"],
                           }.get(rid, []))],
        }

    summary = {
        "dj": {
            "path": str(DJ_ROOT),
            "dungeonsParsed": len(dj),
            "totalBosses": sum(d.get("bossCount", 0) for d in dj.values()),
            "totalBossItemLinks": sum(d.get("itemLinks", 0) for d in dj.values()),
            "bossesWithNpcId": sum(len(d.get("npcIds", [])) for d in dj.values()),
        },
        "tx": {
            "modules": len(tx),
            "dungeonModules": sum(1 for e in tx.values() if e["folder"] == "Dungeons"),
            "raidModules": sum(1 for e in tx.values() if e["folder"] == "Raids"),
            "totalUniqueItemsApprox": sum(e["itemCount"] for e in tx.values()),
        },
        "everloot": {
            "items": len(ever),
            "rows": sum(len(v) for v in ever.values()),
            "uniqueSourceIds": len(by_npc),
        },
        "everlootBossScopedTotal": sum(c["everlootBossScopedLinks"] for c in comparisons),
        "unmappedDjDungeons": [c["djName"] for c in comparisons if not c["txModules"]],
        "emptyTxRaids": raid_check,
        "comparisons": comparisons,
    }

    # DJ dungeon name list
    summary["djDungeonNames"] = sorted(dj.keys())

    OUT_JSON.write_text(json.dumps(summary, indent=2, ensure_ascii=False), encoding="utf-8")
    print("DJ dungeons", summary["dj"]["dungeonsParsed"], "bosses", summary["dj"]["totalBosses"], "links", summary["dj"]["totalBossItemLinks"])
    print("TX modules", summary["tx"]["modules"])
    print("Everloot boss-scoped links (npc match)", summary["everlootBossScopedTotal"])
    print("Unmapped DJ", len(summary["unmappedDjDungeons"]))
    for n in summary["unmappedDjDungeons"][:20]:
        print("  -", n)
    print("Wrote", OUT_JSON)


if __name__ == "__main__":
    main()
