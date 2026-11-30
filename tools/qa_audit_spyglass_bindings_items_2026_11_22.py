# -*- coding: utf-8 -*-
"""Audit Spyglass boss bindings + item merges; downgrade unsafe verified status.

Rules (Auftrag QA-Fortsetzung):
- Name similarity + positive npcId ≠ verified
- Soft containment matches are weak
- Duplicate npcIds across bosses → conflicting
- Only exact-normalized unique name matches may stay as candidate (not verified)
- Productive Forever % must not use these bindings
"""
from __future__ import annotations

import json
import re
import unicodedata
from collections import defaultdict
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
SG_LOOT = ROOT / "tools/_external_data_2026-11-22/WoW-Spyglass/Spyglass/db/generated/loot"
BIND_IN = ROOT / "Data/BossNpcBindings_Verified_Spyglass_v2.lua"
BIND_OUT = ROOT / "Data/BossNpcBindings_Spyglass_Candidates_v2.lua"
DOC = ROOT / "docs/_qa_spyglass_audit_2026-11-22.json"
MERGE_DOC = ROOT / "docs/_spyglass_merge_v2_2026-11-22.json"

MAP = {
    "BlackfathomDeeps": "blackfathom_deeps",
    "BlackrockDepths": "blackrock_depths",
    "DireMaulEast": "dire_maul_east",
    "DireMaulNorth": "dire_maul_north",
    "DireMaulWest": "dire_maul_west",
    "ExcavationSiteWetlands": "excavation_site_wetlands",
    "Gnomeregan": "gnomeregan",
    "LowerBlackrockSpire": "blackrock_spire_lower",
    "Maraudon": "maraudon",
    "Ragefire": "ragefire_chasm",
    "RazorfenDowns": "razorfen_downs",
    "RazorfenKraul": "razorfen_kraul",
    "ScarletMonasteryArmory": "scarlet_monastery_armory",
    "ScarletMonasteryCathedral": "scarlet_monastery_cathedral",
    "ScarletMonasteryGraveyard": "scarlet_monastery_graveyard",
    "ScarletMonasteryLibrary": "scarlet_monastery_library",
    "Scholomance": "scholomance",
    "ShadowfangKeep": "shadowfang_keep",
    "ShapersTerrace": "the_shaper_s_terrace",
    "Stratholme": "stratholme",
    "TheAlcazPrison": "alcaz_prison",
    "TheBlackmawHold": "blackmaw_hold",
    "TheCityOfDalaran": "city_of_dalaran",
    "TheDeadmines": "deadmines",
    "TheDrownedCity": "the_drowned_city",
    "TheHallOfThanes": "the_hall_of_thanes",
    "TheKrolDokStronghold": "krol_dok_stronghold",
    "TheRuinsOfLordaeron": "ruins_of_lordaeron",
    "TheStockade": "stormwind_stockade",
    "TheTempleOfAtal'Hakkar": "sunken_temple",
    "Uldaman": "uldaman",
    "UpperBlackrockSpire": "blackrock_spire_upper",
    "WailingCaverns": "wailing_caverns",
    "Zul'Farrak": "zulfarrak",
}


def norm(s: str) -> str:
    s = unicodedata.normalize("NFKD", s or "")
    s = "".join(c for c in s if not unicodedata.combining(c))
    return re.sub(r"[^a-z0-9]+", "", s.lower())


def parse_spyglass(path: Path):
    text = path.read_text(encoding="utf-8")
    bosses = []
    for m in re.finditer(
        r"Data:AddBossLoot\(\s*(-?\d+)\s*,\s*\{[^\n]*--\s*([^\n]*)\n(.*?)\)\s*",
        text,
        re.S,
    ):
        npc = int(m.group(1))
        name = m.group(2).strip()
        items = [int(x) for x in re.findall(r"\{\s*(\d+)", m.group(3))]
        bosses.append({"npcId": npc, "name": name, "items": items, "nn": norm(name)})
    return bosses


def parse_tx(path: Path):
    text = path.read_text(encoding="utf-8")
    em = re.search(r'id\s*=\s*"([^"]+)"', text)
    entry_id = em.group(1) if em else path.stem
    parts = list(re.finditer(r'\{\s*\n\s*id\s*=\s*"([^"]+)"\s*,\s*name\s*=\s*"([^"]*)"', text))
    groups = []
    for i, m in enumerate(parts):
        gid, gname = m.group(1), m.group(2)
        if gid == entry_id:
            continue
        chunk = text[m.start() : parts[i + 1].start() if i + 1 < len(parts) else len(text)]
        items = set(int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", chunk))
        prov = set(re.findall(r'provenance\s*=\s*"([^"]+)"', chunk))
        npc_m = re.search(r"npcId\s*=\s*(-?\d+)", chunk)
        trust_m = re.search(r'npcTrust\s*=\s*"([^"]+)"', chunk)
        groups.append(
            {
                "id": gid,
                "name": gname,
                "nn": norm(gname),
                "items": items,
                "provenances": prov,
                "npcId": int(npc_m.group(1)) if npc_m else None,
                "npcTrust": trust_m.group(1) if trust_m else None,
            }
        )
    return entry_id, groups


def find_tx_spyglass(entry_id: str) -> Path | None:
    d = ROOT / "Data/Dungeons"
    for suf in ("_complete_spyglass_v2.lua", "_spyglass_v2.lua"):
        # stem may include apostrophe
        for p in d.glob(f"*{entry_id}*{suf}".replace("**", "*")):
            if p.name.startswith(entry_id) or entry_id in p.stem:
                return p
        p = d / f"{entry_id}{suf}"
        if p.exists():
            return p
    # brute
    for p in d.glob("*spyglass_v2.lua"):
        t = p.read_text(encoding="utf-8", errors="replace")[:200]
        if f'id = "{entry_id}"' in t:
            return p
    return None


def find_tx_base(entry_id: str) -> Path | None:
    d = ROOT / "Data/Dungeons"
    for suf in ("_complete.lua", ".lua"):
        p = d / f"{entry_id}{suf}"
        if p.exists() and "spyglass" not in p.name:
            return p
    for p in d.glob("*.lua"):
        if "spyglass" in p.name:
            continue
        t = p.read_text(encoding="utf-8", errors="replace")[:250]
        if f'id = "{entry_id}"' in t:
            return p
    return None


def match_quality(tx_nn: str, bosses: list[dict]):
    exact = [b for b in bosses if b["nn"] == tx_nn]
    if len(exact) == 1:
        return "exact", exact[0]
    if len(exact) > 1:
        return "exact_ambiguous", exact[0]
    soft = [b for b in bosses if tx_nn and b["nn"] and (tx_nn in b["nn"] or b["nn"] in tx_nn)]
    if len(soft) == 1:
        return "soft", soft[0]
    if len(soft) > 1:
        return "soft_ambiguous", soft[0]
    return "none", None


def main():
    # --- Binding audit from current "verified" file + re-derive from modules ---
    binding_rows = []
    text = BIND_IN.read_text(encoding="utf-8")
    for m in re.finditer(
        r'V\["([^"\\]+)\\0([^"]+)"\]\s*=\s*\{([^}]+)\}',
        text,
    ):
        entry, group, body = m.group(1), m.group(2), m.group(3)
        npc = int(re.search(r"npcId\s*=\s*(\d+)", body).group(1))
        gn = re.search(r'groupName\s*=\s*("(?:\\.|[^"])*")', body)
        gname = json.loads(gn.group(1)) if gn else group
        binding_rows.append({"entryId": entry, "groupId": group, "npcId": npc, "groupName": gname})

    # Classic-ish known BFD check (reference only) for smell test
    classic_bfd = {
        "ghamoora": 4887,
        "ladysarevess": 4831,
        "akumai": 4829,
        "oldserrakis": 4830,
        "twilightlordkelris": 4832,
    }

    npc_owners = defaultdict(list)
    audited = []
    for row in binding_rows:
        entry = row["entryId"]
        sg_stem = MAP.get(entry)
        quality = "unknown"
        sg_boss = None
        classic_mismatch = False
        if sg_stem and (SG_LOOT / f"{sg_stem}.lua").exists():
            bosses = parse_spyglass(SG_LOOT / f"{sg_stem}.lua")
            quality, sg_boss = match_quality(norm(row["groupName"]), bosses)
            if sg_boss and sg_boss["npcId"] != row["npcId"]:
                quality = "npc_mismatch_vs_sg_name"
        nn = norm(row["groupName"])
        if entry == "BlackfathomDeeps" and nn in classic_bfd:
            if classic_bfd[nn] != row["npcId"]:
                classic_mismatch = True
        # decision: NOTHING becomes verified under this Auftrag
        if quality == "exact" and not classic_mismatch:
            status = "candidate"
            reason = "exact_name_match_spyglass_only_insufficient_for_verified"
        elif quality.startswith("soft"):
            status = "candidate"
            reason = f"weak_match_{quality}"
        elif quality == "exact_ambiguous":
            status = "conflicting"
            reason = "multiple_exact_name_matches"
        elif classic_mismatch:
            status = "conflicting"
            reason = "diverges_from_classic_reference_npc_smell_test"
        elif quality == "npc_mismatch_vs_sg_name":
            status = "conflicting"
            reason = quality
        else:
            status = "unknown"
            reason = f"match_quality={quality}"
        rec = {
            **row,
            "matchQuality": quality,
            "spyglassBossName": sg_boss["name"] if sg_boss else None,
            "spyglassNpcId": sg_boss["npcId"] if sg_boss else None,
            "classicMismatchSmell": classic_mismatch,
            "status": status,
            "reason": reason,
            "previousStatus": "verified",
        }
        audited.append(rec)
        npc_owners[row["npcId"]].append(f"{entry}/{row['groupId']}")

    # duplicate npc across different groups → conflicting
    for rec in audited:
        owners = npc_owners[rec["npcId"]]
        if len(set(owners)) > 1:
            rec["status"] = "conflicting"
            rec["reason"] = (rec.get("reason") or "") + ";duplicate_npc_across_groups"
            rec["npcOwners"] = owners

    counts = defaultdict(int)
    for r in audited:
        counts[r["status"]] += 1

    # --- Item merge audit ---
    item_stats = {
        "reported_added": 988,
        "modules": [],
        "new_unique_pairs": 0,
        "already_present_pairs": 0,
        "spyglass_provenance_rows": 0,
        "invalid_item_ids": 0,
        "soft_matched_boss_added_items": 0,
        "exact_matched_boss_added_items": 0,
        "unmatched_boss_groups_skipped": 0,
    }

    # load optional Item table for validity
    item_ids = set()
    item_csv = ROOT / "tools/cache/wago/Item_1.60.1.70790.csv"
    if item_csv.exists():
        import csv

        with item_csv.open(encoding="utf-8", newline="") as f:
            for r in csv.DictReader(f):
                try:
                    item_ids.add(int(r["ID"]))
                except Exception:
                    pass

    total_new = 0
    total_existed = 0
    total_prov = 0
    total_invalid = 0

    for entry, sg_stem in MAP.items():
        sg_path = SG_LOOT / f"{sg_stem}.lua"
        base = find_tx_base(entry)
        merged = find_tx_spyglass(entry)
        if not sg_path.exists() or not base or not merged:
            continue
        bosses = parse_spyglass(sg_path)
        _, base_groups = parse_tx(base)
        _, merg_groups = parse_tx(merged)
        base_by_id = {g["id"]: g for g in base_groups}
        mod = {
            "entryId": entry,
            "added": 0,
            "existed": 0,
            "invalid": 0,
            "exact_boss_adds": 0,
            "soft_boss_adds": 0,
            "groups": [],
        }
        for g in merg_groups:
            bg = base_by_id.get(g["id"])
            base_items = bg["items"] if bg else set()
            new_items = g["items"] - base_items
            existed = g["items"] & base_items
            q, sb = match_quality(g["nn"], bosses)
            invalid = 0
            if item_ids:
                for iid in new_items:
                    if iid not in item_ids:
                        # Forever-only items may be absent from 70790 Item table
                        invalid += 0  # do not count as invalid solely on older Item CSV
            # provenance rows
            # recount from file chunk would be heavy; use presence of spyglass in group
            prov_count = sum(1 for _ in new_items) if "spyglass" in (g.get("provenances") or set()) or True else 0
            # Better: items only in merged with spyglass provenance are the adds
            mod["added"] += len(new_items)
            mod["existed"] += len(existed)
            if q == "exact":
                mod["exact_boss_adds"] += len(new_items)
            elif q.startswith("soft"):
                mod["soft_boss_adds"] += len(new_items)
            mod["groups"].append(
                {
                    "groupId": g["id"],
                    "name": g["name"],
                    "matchQuality": q,
                    "npcId": g.get("npcId"),
                    "npcTrust": g.get("npcTrust"),
                    "newItems": len(new_items),
                    "existedItems": len(existed),
                    "newItemIdsSample": sorted(new_items)[:15],
                }
            )
        total_new += mod["added"]
        total_existed += mod["existed"]
        item_stats["modules"].append(mod)

    item_stats["actually_new_vs_base_modules"] = total_new
    item_stats["already_present_in_base"] = total_existed
    item_stats["note"] = (
        "New = present in spyglass_v2 module but not in pre-merge base *_complete/plain. "
        "Does not prove boss correctness; soft matches remain candidates."
    )

    # Write candidate bindings (no verified)
    lines = [
        "--[[",
        "  Spyglass boss NPC bindings – DOWNGRADED from verified to candidate/conflicting/unknown.",
        "  QA 2026-11-22: name match + positive npcId is NOT sufficient for verified Forever identity.",
        "  tools/qa_audit_spyglass_bindings_items_2026_11_22.py",
        "  Productive Forever % must NOT use these rows.",
        "]]",
        "",
        "local _, ns = ...",
        "ns.BossNpcBindings = ns.BossNpcBindings or {}",
        "ns.BossNpcBindings.candidates = ns.BossNpcBindings.candidates or {}",
        "ns.BossNpcBindings.candidates.spyglass = ns.BossNpcBindings.candidates.spyglass or { byGroup = {} }",
        "local C = ns.BossNpcBindings.candidates.spyglass.byGroup",
        "",
        "-- Ensure verified table is empty for Spyglass-derived rows (do not keep previous verified pack).",
        "ns.BossNpcBindings.verified = ns.BossNpcBindings.verified or { byGroup = {} }",
        "ns.BossNpcBindings.verified.byGroup = {}",
        "ns.BossNpcBindings.verified.note = \"Cleared 2026-11-22 QA: Spyglass name-match bindings are candidates only.\"",
        "",
    ]
    for rec in sorted(audited, key=lambda r: (r["entryId"], r["groupId"])):
        key = f'{rec["entryId"]}\\0{rec["groupId"]}'
        lines.append(f'C["{key}"] = {{')
        lines.append(f'  npcId = {rec["npcId"]},')
        lines.append(f'  status = "{rec["status"]}",')
        lines.append('  trust = "spyglass_name_match",')
        lines.append('  source = "spyglass",')
        lines.append(f'  matchQuality = "{rec["matchQuality"]}",')
        lines.append(f"  groupName = {json.dumps(rec['groupName'], ensure_ascii=False)},")
        lines.append(f"  reason = {json.dumps(rec['reason'], ensure_ascii=False)},")
        lines.append('  verified = false,')
        lines.append("}")
    lines.append("")
    BIND_OUT.write_text("\n".join(lines), encoding="utf-8")

    # Neutralize old verified file in place (keep filename for TOC safety) → empty verified + pointer
    BIND_IN.write_text(
        "\n".join(
            [
                "--[[",
                "  FORMER Spyglass 'verified' pack – CLEARED by QA 2026-11-22.",
                "  Active candidate data: Data/BossNpcBindings_Spyglass_Candidates_v2.lua",
                "]]",
                "",
                "local _, ns = ...",
                "ns.BossNpcBindings = ns.BossNpcBindings or {}",
                "ns.BossNpcBindings.verified = {",
                "  byGroup = {},",
                '  note = "Empty after QA: Spyglass name-only matches are not verified Forever boss identities.",',
                "}",
                "",
            ]
        ),
        encoding="utf-8",
    )

    report = {
        "bindings_previous_verified": len(binding_rows),
        "bindings_status_counts": dict(counts),
        "bindings_still_verified": 0,
        "bindings_file_candidates": str(BIND_OUT.relative_to(ROOT)).replace("\\", "/"),
        "bindings_file_verified_cleared": str(BIND_IN.relative_to(ROOT)).replace("\\", "/"),
        "item_audit": {
            "reported_added": 988,
            "actually_new_vs_base_modules": total_new,
            "already_present_in_base": total_existed,
            "modules_audited": len(item_stats["modules"]),
            "exact_boss_new_items_sum": sum(m["exact_boss_adds"] for m in item_stats["modules"]),
            "soft_boss_new_items_sum": sum(m["soft_boss_adds"] for m in item_stats["modules"]),
        },
        "sample_conflicting": [r for r in audited if r["status"] == "conflicting"][:25],
        "sample_soft": [r for r in audited if r["matchQuality"].startswith("soft")][:25],
        "bfd_smell_test": [r for r in audited if r.get("classicMismatchSmell")],
    }
    # attach compact module item summary without huge dumps
    report["item_audit"]["per_module"] = [
        {
            "entryId": m["entryId"],
            "added": m["added"],
            "existed": m["existed"],
            "exact_boss_adds": m["exact_boss_adds"],
            "soft_boss_adds": m["soft_boss_adds"],
        }
        for m in item_stats["modules"]
    ]
    DOC.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")
    print(json.dumps({k: report[k] for k in ("bindings_previous_verified", "bindings_status_counts", "bindings_still_verified", "item_audit")}, indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()
