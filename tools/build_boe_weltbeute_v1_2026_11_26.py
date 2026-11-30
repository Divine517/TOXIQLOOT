# -*- coding: utf-8 -*-
"""
Build Data/World/BoEWeltbeute.lua for TOXIQLOOT 1.1.2.

Sources (offline, no mass scrape):
  - AtlasLoot Classic Forever WorldEpics (GPLv2) → epic BoE world loot
  - AllTheThings Forever WorldDrops module (MIT) → world-drop equipment catalog
  - Wago Forever Item_1.60.1.71037 → client existence / class / slot
  - Wago Forever ItemSparse_1.60.1.71037 → bonding/quality when present
  - ATT ItemDB export → quality/equippable when present
  - ForeverDB item table (research only) → quality fill when Sparse+ItemDB lack it;
    IDs are NOT imported from ForeverDB; quality is a game fact used for grouping.

Rules:
  - BoE alone ≠ world loot; candidates must appear in AtlasLoot WorldEpics or ATT WorldDrops.
  - Explicit Sparse Bonding=1 (BoP) → exclude from BoE list.
  - Missing Sparse bonding ≠ reject.
  - Raids excluded (not in these source modules).
  - WorldBosses items excluded from BoE list (kept separate).
"""
from __future__ import annotations

import csv
import json
import re
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
ATT_WD = ROOT / "tools" / "_external_data_2026-11-22" / "AllTheThings_Forever_db_probe" / "world drops__world drops.lua"
ATT_ITEMDB = ROOT / "tools" / "_external_data_2026-11-22" / "AllTheThings_Forever_db_probe" / ".config__exports__ItemDB.lua"
ITEM_CSV = ROOT / "tools" / "cache" / "wago" / "Item_1.60.1.71037.csv"
SPARSE_CSV = ROOT / "tools" / "cache" / "wago" / "ItemSparse_1.60.1.71037.csv"
WORLD_EPICS_LUA = ROOT / "Data" / "Collections" / "WorldEpics.lua"
WORLD_BOSSES_LUA = ROOT / "Data" / "World" / "WorldBosses.lua"
FOREVERDB_ITEM = Path(r"C:\Users\Divin\WoW Addon\_research\forever-db\ForeverDB\ForeverDB.lua")
OUT_LUA = ROOT / "Data" / "World" / "BoEWeltbeute.lua"
OUT_REPORT_JSON = ROOT / "docs" / "_boe_weltbeute_build_2026_11_26.json"

# AtlasLoot Forever WorldEpics item IDs (authoritative epic set for this build)
ATLASLOOT_WORLD_EPICS = {
    2243, 810, 868, 811, 871, 1728, 20698, 2244, 809, 869, 14555, 2163, 2164,
    2801, 647, 2291, 870, 2915, 1263, 1982, 944, 812, 943, 873,
    2824, 2825, 2099, 2100, 1168, 1979, 1169, 1204,
    14557, 833, 14558, 1443, 1315, 2246, 942, 1447, 1980,
    3075, 940, 2245, 17007, 14551, 1981, 3475, 14553, 867, 14554, 14552, 14549,
}

# ATT WorldDrops.lua equippable section line ranges (1-based, inclusive start, exclusive end)
ATT_SECTIONS = [
    (328, 564, "cloaks"),
    (564, 1217, "cloth"),
    (1217, 1805, "leather"),
    (1805, 2395, "mail"),
    (2395, 2660, "plate"),
    (2660, 3088, "weapons"),
    (3088, 3250, "shields"),
    (3250, 3324, "offhand"),
    (3324, 3365, "neck"),
    (3365, 3446, "finger"),
    (3446, 3454, "trinket"),
]

WEAPON_SUB_1H = {0, 4, 7, 13, 15}  # axe/mace/sword/fist/dagger
WEAPON_SUB_2H = {1, 5, 6, 8, 10}  # axe/mace/polearm/sword/staff
WEAPON_SUB_RANGED = {2, 3, 16, 18, 19}  # bow/gun/thrown/crossbow/wand

INV_NECK, INV_FINGER, INV_TRINKET, INV_CLOAK, INV_SHIELD = 2, 11, 12, 16, 14


def parse_item_ids_from_lua(path: Path) -> set[int]:
    text = path.read_text(encoding="utf-8", errors="replace")
    return {int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", text)}


def parse_att_world_drops() -> dict[int, str]:
    lines = ATT_WD.read_text(encoding="utf-8", errors="replace").splitlines()
    out: dict[int, str] = {}
    ipat = re.compile(r"\bi\((\d+)")
    for start, end, label in ATT_SECTIONS:
        for i in range(start - 1, min(end - 1, len(lines))):
            for m in ipat.finditer(lines[i]):
                iid = int(m.group(1))
                out.setdefault(iid, label)
    return out


def load_item_table() -> dict[int, tuple[int, int, int]]:
    rows = {}
    with ITEM_CSV.open(encoding="utf-8", newline="") as f:
        for row in csv.DictReader(f):
            rows[int(row["ID"])] = (
                int(row["ClassID"]),
                int(row["SubclassID"]),
                int(row["InventoryType"]),
            )
    return rows


def load_sparse() -> dict[int, dict]:
    rows = {}
    with SPARSE_CSV.open(encoding="utf-8", newline="") as f:
        for row in csv.DictReader(f):
            rows[int(row["ID"])] = {
                "q": int(row["OverallQualityID"] or 0),
                "bond": int(row["Bonding"] or 0),
                "req": int(row["RequiredLevel"] or 0),
                "inv": int(row["InventoryType"] or 0),
            }
    return rows


def load_att_itemdb() -> dict[int, dict]:
    data = ATT_ITEMDB.read_text(encoding="utf-8", errors="replace")
    out = {}
    for m in re.finditer(r"\[(\d+)\]=\{([^}]*)\}", data):
        body = m.group(2)
        qm = re.search(r"\bq=(\d+)", body)
        bm = re.search(r"\bb=(\d+)", body)
        lm = re.search(r"\blvl=(\d+)", body)
        out[int(m.group(1))] = {
            "q": int(qm.group(1)) if qm else None,
            "bond": int(bm.group(1)) if bm else None,
            "req": int(lm.group(1)) if lm else None,
            "eq": "equippable=1" in body,
        }
    return out


def load_foreverdb_quality() -> dict[int, tuple[int, int]]:
    """Research-only: {id: (quality, reqLevel)} from ForeverDB item rows."""
    out: dict[int, tuple[int, int]] = {}
    if not FOREVERDB_ITEM.exists():
        return out
    pat = re.compile(r"t\[(\d+)\]=\{([^}]*)\}")
    in_item = False
    with FOREVERDB_ITEM.open(encoding="utf-8", errors="replace") as f:
        for line in f:
            if line.startswith("D.item"):
                in_item = True
                continue
            if not in_item:
                continue
            if line.startswith("D.") and not line.startswith("D.item"):
                break
            for m in pat.finditer(line):
                iid = int(m.group(1))
                parts = m.group(2).split(",")
                # name, quality, reqLevel, ...
                if len(parts) < 3:
                    continue
                try:
                    q = int(parts[1].strip())
                    req_raw = parts[2].strip()
                    req = 0 if req_raw in ("nil", "") else int(float(req_raw))
                except ValueError:
                    continue
                out[iid] = (q, req)
    return out


def classify_group(q: int, cls: int, sub: int, inv: int, req: int) -> tuple[str, str, str]:
    """Return (quality_key, group_id, group_name_de)."""
    qkey = {2: "uncommon", 3: "rare", 4: "epic"}[q]
    qde = {2: "Ungewöhnlich", 3: "Selten", 4: "Episch"}[q]

    def band(r: int) -> str:
        if r <= 20:
            return "1-20"
        if r <= 40:
            return "21-40"
        return "41-60"

    # Jewelry / cloak / shield first
    if inv == INV_NECK:
        kind, kde = "hals", "Hals"
    elif inv == INV_FINGER:
        kind, kde = "finger", "Finger"
    elif inv == INV_TRINKET:
        kind, kde = "schmuck", "Schmuckstücke"
    elif inv == INV_CLOAK:
        kind, kde = "umhang", "Umhänge"
    elif inv == INV_SHIELD or (cls == 4 and sub == 6):
        kind, kde = "schilde", "Schilde"
    elif cls == 2:
        if sub in WEAPON_SUB_RANGED or inv in (15, 25, 26):
            kind, kde = "distanz", "Distanzwaffen"
        elif sub in WEAPON_SUB_2H or inv == 17:
            kind, kde = "zweihand", "Zweihandwaffen"
        elif sub in WEAPON_SUB_1H or inv in (13, 21):
            kind, kde = "einhand", "Einhandwaffen"
        else:
            kind, kde = "waffen_sonst", "Sonstige Waffen"
    elif cls == 4:
        armor = {
            1: ("stoff", "Stoff"),
            2: ("leder", "Leder"),
            3: ("kette", "Kette"),
            4: ("platte", "Platte"),
        }.get(sub)
        if armor:
            kind, kde = armor
        elif inv == 23:
            kind, kde = "nebenhand", "Nebenhand"
        else:
            kind, kde = "ruestung_sonst", "Sonstige Rüstung"
    else:
        kind, kde = "sonstiges", "Sonstiges"

    if q == 2:
        b = band(req)
        gid = f"uncommon_{kind}_{b.replace('-', '_')}"
        gname = f"{qde} · {kde} · {b}"
    elif q == 3:
        gid = f"rare_{kind}"
        gname = f"{qde} · {kde}"
    else:
        gid = f"epic_{kind}"
        gname = f"{qde} · {kde}"
    return qkey, gid, gname


def main() -> None:
    att_wd = parse_att_world_drops()
    world_bosses = parse_item_ids_from_lua(WORLD_BOSSES_LUA)
    world_epics_file = parse_item_ids_from_lua(WORLD_EPICS_LUA)
    assert world_epics_file == ATLASLOOT_WORLD_EPICS, (
        f"WorldEpics.lua drift: file={len(world_epics_file)} expected={len(ATLASLOOT_WORLD_EPICS)} "
        f"sym={sorted(world_epics_file ^ ATLASLOOT_WORLD_EPICS)[:20]}"
    )

    items = load_item_table()
    sparse = load_sparse()
    itemdb = load_att_itemdb()
    fdb_q = load_foreverdb_quality()

    candidates = set(att_wd) | set(ATLASLOOT_WORLD_EPICS)
    kept: list[dict] = []
    rejected: list[dict] = []
    q_source_counter = Counter()
    bond_counter = Counter()

    for iid in sorted(candidates):
        reasons = []
        if iid in world_bosses:
            rejected.append({"itemId": iid, "reason": "world_boss_exclusive"})
            continue
        if iid not in items:
            rejected.append({"itemId": iid, "reason": "not_in_client_Item_71037"})
            continue
        cls, sub, inv = items[iid]
        if cls not in (2, 4) or inv == 0:
            rejected.append({"itemId": iid, "reason": "not_equippable_weapon_armor", "class": cls, "inv": inv})
            continue

        sp = sparse.get(iid)
        ib = itemdb.get(iid)
        fd = fdb_q.get(iid)

        bond = None
        bond_src = None
        if sp is not None:
            bond = sp["bond"]
            bond_src = "sparse"
        elif ib and ib["bond"] is not None:
            bond = ib["bond"]
            bond_src = "att_itemdb"
        if bond == 1:
            rejected.append({"itemId": iid, "reason": "explicit_bop", "bond_src": bond_src})
            continue

        q = None
        q_src = None
        if iid in ATLASLOOT_WORLD_EPICS:
            q, q_src = 4, "atlasloot_worldepics"
        elif sp and sp["q"] in (2, 3, 4):
            q, q_src = sp["q"], "sparse"
        elif ib and ib["q"] in (2, 3, 4):
            q, q_src = ib["q"], "att_itemdb"
        elif fd and fd[0] in (2, 3, 4):
            q, q_src = fd[0], "foreverdb_research_quality"
        else:
            # white/gray or unknown — not BoE-Weltbeute green/blue/epic
            sq = sp["q"] if sp else None
            iq = ib["q"] if ib else None
            fq = fd[0] if fd else None
            rejected.append({
                "itemId": iid,
                "reason": "quality_not_uncommon_rare_epic",
                "sparse_q": sq,
                "itemdb_q": iq,
                "fdb_q": fq,
            })
            continue

        req = 0
        if sp and sp["req"]:
            req = sp["req"]
        elif ib and ib["req"]:
            req = ib["req"]
        elif fd:
            req = fd[1]

        qkey, gid, gname = classify_group(q, cls, sub, inv, req)
        origin = []
        if iid in ATLASLOOT_WORLD_EPICS:
            origin.append("atlasloot_worldepics")
        if iid in att_wd:
            origin.append(f"att_worlddrops:{att_wd[iid]}")

        q_source_counter[q_src] += 1
        bond_counter[bond_src or "unknown"] += 1
        kept.append({
            "itemId": iid,
            "quality": q,
            "qkey": qkey,
            "q_src": q_src,
            "bond": bond,
            "bond_src": bond_src,
            "req": req,
            "class": cls,
            "subclass": sub,
            "inv": inv,
            "group_id": gid,
            "group_name": gname,
            "origin": origin,
        })

    # Group ordering
    groups: dict[str, dict] = {}
    for row in kept:
        g = groups.setdefault(row["group_id"], {
            "id": row["group_id"],
            "name": row["group_name"],
            "qkey": row["qkey"],
            "items": [],
        })
        g["items"].append(row["itemId"])

    def sort_key(gid: str):
        g = groups[gid]
        q_order = {"epic": 0, "rare": 1, "uncommon": 2}[g["qkey"]]
        return (q_order, g["name"], gid)

    ordered_gids = sorted(groups, key=sort_key)

    # Dedup check within/between groups
    seen = {}
    dupes = []
    for gid in ordered_gids:
        uniq = []
        for iid in groups[gid]["items"]:
            if iid in seen:
                dupes.append({"itemId": iid, "first": seen[iid], "again": gid})
            else:
                seen[iid] = gid
                uniq.append(iid)
        groups[gid]["items"] = sorted(set(uniq))

    # Write Lua
    lines = [
        "--[[",
        "  TOXIQLOOT data – BoE-Weltbeute (Beim Anlegen gebunden).",
        "  Derived from:",
        "    - AtlasLoot Classic Forever WorldEpics (GPLv2, Sliccer et al.)",
        "    - AllTheThings Forever WorldDrops (MIT)",
        "    - Wago Forever client Item / ItemSparse build 1.60.1.71037",
        "  Quality fill (research only, not a ForeverDB import): ForeverDB item quality",
        "  when Sparse + ATT ItemDB lack OverallQuality for an ATT WorldDrops candidate.",
        "  Generated by tools/build_boe_weltbeute_v1_2026_11_26.py. Do not invent fields.",
        "]]",
        "",
        "local R = TOXIQLOOT.Registry",
        "R:Add({",
        '  id = "BoEWeltbeute",',
        '  category = "world",',
        '  name = "BoE-Weltbeute",',
        "  level = { 2 },",
        '  status = "confirmed",',
        '  source = "AtlasLoot Classic Forever WorldEpics (GPLv2) + AllTheThings Forever WorldDrops (MIT) + Wago Item/ItemSparse 1.60.1.71037",',
        "  groups = {",
    ]
    for gid in ordered_gids:
        g = groups[gid]
        lines.append("    {")
        lines.append(f'      id = "{g["id"]}",')
        lines.append(f'      name = "{g["name"]}",')
        lines.append('      status = "confirmed",')
        lines.append("      items = {")
        for iid in g["items"]:
            lines.append(f"        {{ itemId = {iid}, status = \"confirmed\" }},")
        lines.append("      },")
        lines.append("    },")
    lines.append("  },")
    lines.append("})")
    lines.append("")
    OUT_LUA.write_text("\n".join(lines), encoding="utf-8")

    qcounts = Counter(r["quality"] for r in kept)
    report = {
        "kept_unique": len(kept),
        "quality": {"epic": qcounts[4], "rare": qcounts[3], "uncommon": qcounts[2]},
        "groups": len(ordered_gids),
        "group_ids": ordered_gids,
        "q_sources": dict(q_source_counter),
        "bond_sources": dict(bond_counter),
        "rejected_count": len(rejected),
        "rejected_reasons": dict(Counter(r["reason"] for r in rejected)),
        "duplicates_internal": dupes,
        "atlasloot_epics": len(ATLASLOOT_WORLD_EPICS),
        "atlasloot_epics_kept": sum(1 for r in kept if r["itemId"] in ATLASLOOT_WORLD_EPICS),
        "world_bosses_count": len(world_bosses),
        "world_bosses_overlap_kept": sorted(world_bosses & set(seen)),
        "att_wd_candidates": len(att_wd),
        "output": str(OUT_LUA),
    }
    OUT_REPORT_JSON.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")
    # compact rejected dump
    rej_path = ROOT / "docs" / "_boe_weltbeute_rejected_2026_11_26.json"
    rej_path.write_text(json.dumps(rejected, indent=2), encoding="utf-8")

    print("KEPT", report["kept_unique"], "Q", report["quality"], "GROUPS", report["groups"])
    print("REJECTED", report["rejected_count"], report["rejected_reasons"])
    print("EPICS kept", report["atlasloot_epics_kept"], "/", report["atlasloot_epics"])
    print("WB overlap", report["world_bosses_overlap_kept"])
    print("Wrote", OUT_LUA)


if __name__ == "__main__":
    main()
