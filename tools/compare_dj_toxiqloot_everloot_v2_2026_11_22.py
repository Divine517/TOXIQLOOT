#!/usr/bin/env python3
"""Read-only compare ForeverDungeonJournal ↔ TOXIQLOOT ↔ Everloot (v2 parser)."""
from __future__ import annotations

import json
import re
from collections import defaultdict
from pathlib import Path

DJ_ROOT = Path(r"E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\ForeverDungeonJournal")
TX_ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
OUT_JSON = TX_ROOT / "docs" / "_compare_dj_toxiqloot_everloot_v2_2026_11_22.json"

FOREVER_DUNGEONS = {
    "Hall of Thanes",
    "Ruins of Lordaeron",
    "Excavation Site: Wetlands",
    "City of Dalaran",
    "The Drowned City",
    "Krol'dok Stronghold",
    "Alcaz Prison",
    "Blackmaw Hold",
    "Shaper's Terrace",
}

EMPTY_TX_RAIDS = {
    "BarrowDeepsRaid": ["barrow"],
    "MountHyjal": ["hyjal"],
    "OnyxiasLairNew": ["onyxia"],
}


def extract_balanced(text: str, open_idx: int) -> str:
    """open_idx points at '{' ; return inner content including braces."""
    depth = 0
    i = open_idx
    while i < len(text):
        c = text[i]
        if c == "{":
            depth += 1
        elif c == "}":
            depth -= 1
            if depth == 0:
                return text[open_idx : i + 1]
        i += 1
    return text[open_idx:]


def parse_bosses(dungeon_body: str) -> list[dict]:
    bosses = []
    m = re.search(r"\bbosses\s*=\s*\{", dungeon_body)
    if not m:
        return bosses
    # find '{' of bosses value
    brace = dungeon_body.find("{", m.start())
    bosses_tbl = extract_balanced(dungeon_body, brace)
    # each boss: tables that contain name = and preferably loot
    # iterate top-level tables inside bosses_tbl
    inner = bosses_tbl[1:-1]
    i = 0
    while i < len(inner):
        if inner[i] == "{":
            block = extract_balanced(inner, i)
            name_m = re.search(r'\bname\s*=\s*"([^"]+)"', block)
            if name_m:
                npc_m = re.search(r"\bnpcID\s*=\s*(\d+)", block)
                items = [int(x) for x in re.findall(r"\{\s*(\d+)\s*,", block)]
                # filter: loot items are in loot = { }; quest-like may also match
                loot_m = re.search(r"\bloot\s*=\s*\{", block)
                if loot_m:
                    lb = block.find("{", loot_m.start())
                    loot_tbl = extract_balanced(block, lb)
                    items = [int(x) for x in re.findall(r"\{\s*(\d+)\s*,", loot_tbl)]
                bosses.append(
                    {
                        "name": name_m.group(1),
                        "npcId": int(npc_m.group(1)) if npc_m else None,
                        "items": items,
                        "itemCount": len(items),
                        "isTrash": "trash" in name_m.group(1).lower(),
                    }
                )
            i += len(block)
        else:
            i += 1
    return bosses


def parse_dj(text: str) -> dict:
    dungeons: dict = {}
    # Pattern A: top-level keys inside initial FDJ.DB = { ... }
    # Pattern B: later assignments DB["Name"] = { ... } (may be indented)
    finds: list[tuple[int, str]] = []
    for m in re.finditer(r'\n    \["([^"]+)"\]\s*=\s*\{', text):
        finds.append((m.start(), m.group(1)))
    for m in re.finditer(r'\bDB\["([^"]+)"\]\s*=\s*\{', text):
        finds.append((m.start(), m.group(1)))
    finds.sort(key=lambda x: x[0])
    for pos, name in finds:
        brace = text.find("{", pos)
        body = extract_balanced(text, brace)
        bosses = parse_bosses(body)
        dungeons[name] = {
            "bosses": bosses,
            "bossCount": len(bosses),
            "itemLinks": sum(b["itemCount"] for b in bosses),
            "npcIds": [b["npcId"] for b in bosses if b["npcId"]],
            "forever": name in FOREVER_DUNGEONS,
        }
    return dungeons


def parse_tx() -> dict:
    toc = (TX_ROOT / "TOXIQLOOT.toc").read_text(encoding="utf-8")
    entries: dict = {}
    for folder in ("Dungeons", "Raids"):
        for f in sorted((TX_ROOT / "Data" / folder).glob("*.lua")):
            rel = f"Data\\{folder}\\{f.name}"
            if rel not in toc:
                continue
            text = f.read_text(encoding="utf-8", errors="replace")
            id_m = re.search(r'\bid\s*=\s*"([^"]+)"', text)
            name_m = re.search(r'\bname\s*=\s*"([^"]+)"', text)
            mid = id_m.group(1) if id_m else f.stem
            mname = name_m.group(1) if name_m else mid
            groups = []
            for gm in re.finditer(
                r'id\s*=\s*"([^"]+)",\s*\n\s*name\s*=\s*"([^"]+)",(?:\s*\n\s*status\s*=\s*"[^"]+",)?\s*\n\s*items\s*=\s*\{([\s\S]*?)\n\s*\},',
                text,
            ):
                items = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", gm.group(3))]
                groups.append({"id": gm.group(1), "name": gm.group(2), "items": items})
            all_items: set[int] = set()
            for g in groups:
                all_items.update(g["items"])
            entries[mid] = {
                "file": rel.replace("\\", "/"),
                "folder": folder,
                "name": mname,
                "groups": [{"id": g["id"], "name": g["name"], "n": len(g["items"])} for g in groups],
                "uniqueItems": sorted(all_items),
                "itemCount": len(all_items),
                "groupItemMap": {g["name"]: g["items"] for g in groups},
            }
    return entries


def load_everloot() -> dict[int, list]:
    p = TX_ROOT / "Data" / "LootSources_Everloot.lua"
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
            r"sourceId\s*=\s*(\d+).*chance\s*=\s*([0-9.]+).*sampleSize\s*=\s*(\d+)",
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


def norm(s: str) -> str:
    # Split CamelCase module ids: TheHallOfThanes -> the hall of thanes
    s = re.sub(r"(?<=[a-z])(?=[A-Z])", " ", s)
    s = s.lower().replace("'", "").replace("-", " ").replace(":", " ").replace("_", " ")
    s = s.replace("the ", " ")
    while "  " in s:
        s = s.replace("  ", " ")
    return s.strip()


def compact(s: str) -> str:
    return norm(s).replace(" ", "")


def map_dj_to_tx(dj_name: str, tx: dict) -> list[str]:
    dn = norm(dj_name)
    dc = compact(dj_name)
    hits = []
    for mid, e in tx.items():
        tn = norm(e["name"])
        tid = norm(mid)
        tc, tic = compact(e["name"]), compact(mid)
        if dn == tn or dn == tid or dc == tc or dc == tic:
            hits.append(mid)
            continue
        if dn and (dn in tn or tn in dn or dc in tic or tic in dc):
            hits.append(mid)
            continue
    # manual aliases for known naming drift
    alias = {
        "sunken temple": ["TheTempleOfAtal'Hakkar", "TheTempleOfAtalHakkar"],
        "stratholme living": ["Stratholme"],
        "stratholme undead": ["Stratholme"],
        "dire maul east": ["DireMaulEast"],
        "dire maul west": ["DireMaulWest"],
        "dire maul north": ["DireMaulNorth"],
        "scarlet monastery armory": ["ScarletMonasteryArmory"],
        "scarlet monastery cathedral": ["ScarletMonasteryCathedral"],
        "scarlet monastery graveyard": ["ScarletMonasteryGraveyard"],
        "scarlet monastery library": ["ScarletMonasteryLibrary"],
        "lower blackrock spire": ["LowerBlackrockSpire"],
        "upper blackrock spire": ["UpperBlackrockSpire"],
        "blackrock depths": ["BlackrockDepths"],
        "blackfathom deeps": ["BlackfathomDeeps"],
        "ragefire chasm": ["Ragefire"],
        "shadowfang keep": ["ShadowfangKeep"],
        "wailing caverns": ["WailingCaverns"],
        "razorfen downs": ["RazorfenDowns"],
        "razorfen kraul": ["RazorfenKraul"],
        "the stockade": ["TheStockade"],
        "hall of thanes": ["TheHallOfThanes"],
        "ruins of lordaeron": ["TheRuinsOfLordaeron"],
        "city of dalaran": ["TheCityOfDalaran"],
        "kroldok stronghold": ["TheKrolDokStronghold"],
        "excavation site wetlands": ["ExcavationSiteWetlands"],
        "shapers terrace": ["ShapersTerrace"],
        "the drowned city": ["TheDrownedCity"],
        "alcaz prison": ["TheAlcazPrison"],
        "blackmaw hold": ["TheBlackmawHold"],
        "the deadmines": ["TheDeadmines"],
    }
    for key, mids in alias.items():
        if dn == key or dc == compact(key):
            for mid in mids:
                if mid in tx and mid not in hits:
                    hits.append(mid)
    out = []
    for h in hits:
        if h not in out:
            out.append(h)
    return out


def main() -> None:
    text = (DJ_ROOT / "Data" / "Dungeons.lua").read_text(encoding="utf-8", errors="replace")
    dj = parse_dj(text)
    tx = parse_tx()
    ever = load_everloot()

    comparisons = []
    ever_boss_total = 0
    for dname, ddata in sorted(dj.items()):
        mapped = map_dj_to_tx(dname, tx)
        dj_items: set[int] = set()
        for b in ddata["bosses"]:
            if not b["isTrash"]:
                dj_items.update(b["items"])
        tx_items: set[int] = set()
        for mid in mapped:
            tx_items.update(tx[mid]["uniqueItems"])

        # name-based boss mismatch heuristic: DJ boss items not in TX group of same name
        possible_wrong = []
        if mapped:
            gmap = {}
            for mid in mapped:
                for gname, items in tx[mid]["groupItemMap"].items():
                    gmap[norm(gname)] = set(items)
            for b in ddata["bosses"]:
                if b["isTrash"] or not b["items"]:
                    continue
                gn = norm(b["name"])
                if gn in gmap:
                    missing_on_boss = [i for i in b["items"] if i not in gmap[gn]]
                    if missing_on_boss and len(missing_on_boss) == len(b["items"]):
                        possible_wrong.append({"boss": b["name"], "djItemsAllAbsentFromTxGroup": missing_on_boss[:8]})

        ever_links = []
        for b in ddata["bosses"]:
            npc = b.get("npcId")
            if not npc:
                continue
            for item_id in b["items"]:
                for r in ever.get(item_id) or []:
                    if r["sourceId"] == npc and r["sampleSize"] >= 5:
                        ever_links.append(
                            {
                                "boss": b["name"],
                                "npcId": npc,
                                "itemId": item_id,
                                "chance": r["chance"],
                                "sampleSize": r["sampleSize"],
                            }
                        )
        ever_boss_total += len(ever_links)

        comparisons.append(
            {
                "djName": dname,
                "forever": ddata["forever"],
                "djBosses": ddata["bossCount"],
                "djBossesWithNpc": len(ddata["npcIds"]),
                "djItemLinks": ddata["itemLinks"],
                "txModules": mapped,
                "overlapItems": len(dj_items & tx_items),
                "onlyInDj": len(dj_items - tx_items),
                "onlyInTx": len(tx_items - dj_items),
                "onlyInDjSample": sorted(dj_items - tx_items)[:20],
                "everlootBossScoped": len(ever_links),
                "everlootBossScopedSample": ever_links[:15],
                "possibleWrongBossHeuristic": possible_wrong[:5],
            }
        )

    raid_check = {}
    for rid, keys in EMPTY_TX_RAIDS.items():
        dj_hits = [n for n in dj if any(k in n.lower() for k in keys)]
        raid_check[rid] = {
            "txItemCount": tx.get(rid, {}).get("itemCount", 0),
            "txEmptyGroups": tx.get(rid, {}).get("groups", []),
            "djDungeonHits": dj_hits,
            "note": "No DJ raid module match" if not dj_hits else "DJ has related name",
        }

    # Deadmines deep sample
    dead = dj.get("The Deadmines")
    dead_detail = None
    if dead:
        dead_detail = [
            {"name": b["name"], "npcId": b["npcId"], "n": b["itemCount"], "items": b["items"][:8]}
            for b in dead["bosses"]
        ]

    summary = {
        "djMeta": {
            "folder": str(DJ_ROOT),
            "tocTitle": "DungeonJournal",
            "tocVersion": "2.1.3",
            "interface": 16001,
            "author": "Exehn",
            "curseforgeLicense": "All Rights Reserved",
        },
        "counts": {
            "djDungeons": len(dj),
            "djBosses": sum(d["bossCount"] for d in dj.values()),
            "djBossItemLinks": sum(d["itemLinks"] for d in dj.values()),
            "djBossesWithNpcId": sum(len(d["npcIds"]) for d in dj.values()),
            "txModules": len(tx),
            "everlootItems": len(ever),
            "everlootBossScopedLinks": ever_boss_total,
        },
        "foreverDungeonsInDj": sorted(FOREVER_DUNGEONS & set(dj.keys())),
        "foreverDungeonsMissingInDj": sorted(FOREVER_DUNGEONS - set(dj.keys())),
        "unmappedDj": [c["djName"] for c in comparisons if not c["txModules"]],
        "emptyTxRaids": raid_check,
        "deadminesBossSample": dead_detail,
        "comparisons": comparisons,
        "djDungeonNames": sorted(dj.keys()),
    }
    OUT_JSON.write_text(json.dumps(summary, indent=2, ensure_ascii=False), encoding="utf-8")
    print("DJ", summary["counts"]["djDungeons"], "bosses", summary["counts"]["djBosses"], "links", summary["counts"]["djBossItemLinks"])
    print("npcIds", summary["counts"]["djBossesWithNpcId"])
    print("everloot boss-scoped", ever_boss_total)
    print("unmapped", len(summary["unmappedDj"]))
    for n in summary["unmappedDj"]:
        print(" ", n)
    print("forever in DJ", summary["foreverDungeonsInDj"])
    print("Wrote", OUT_JSON)


if __name__ == "__main__":
    main()
