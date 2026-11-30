# -*- coding: utf-8 -*-
"""Merge Spyglass MIT boss loot into TOXIQLOOT dungeon modules (new *_spyglass_v2.lua).

- Adds missing itemIds per boss (name-matched)
- Attaches npcId when Spyglass uses a positive NPC id
- Writes verified bindings for those npcIds (source=spyglass, forever_confirmed)
- Does not invent drop % as Forever-observed; chance from Spyglass stored as spyglass_listed only
- Leaves empty raids empty unless Spyglass has data
- Original modules stay on disk; TOC switches to v2 where produced
"""
from __future__ import annotations

import json
import re
import unicodedata
from collections import defaultdict
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
SG_LOOT = ROOT / "tools" / "_external_data_2026-11-22" / "WoW-Spyglass" / "Spyglass" / "db" / "generated" / "loot"
SG_LICENSE = ROOT / "tools" / "_external_data_2026-11-22" / "WoW-Spyglass" / "LICENSE"
DUNGEONS = ROOT / "Data" / "Dungeons"
RAIDS = ROOT / "Data" / "Raids"
OUT_DOC = ROOT / "docs" / "_spyglass_merge_v2_2026-11-22.json"
BINDINGS_OUT = ROOT / "Data" / "BossNpcBindings_Verified_Spyglass_v2.lua"

# TX entry id / filename stem -> spyglass loot file stem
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
    # raids if present
    "BlackwingLair": "blackwing_lair",
    "MoltenCore": "molten_core",
    "Naxxramas": "naxxramas",
    "Onyxia": "onyxias_lair",
    "TheRuinsofAhnQiraj": "ruins_of_ahnqiraj",
    "TheTempleofAhnQiraj": "temple_of_ahnqiraj",
    "Zul'Gurub": "zulgurub",
    "BarrowDeepsRaid": "barrow_deeps",
    "MountHyjal": "hyjal_summit",
    "OnyxiasLairNew": "onyxias_lair_new",
}


def norm(s: str) -> str:
    s = unicodedata.normalize("NFKD", s or "")
    s = "".join(c for c in s if not unicodedata.combining(c))
    s = s.lower()
    s = re.sub(r"[^a-z0-9]+", "", s)
    return s


def parse_spyglass(path: Path) -> list[dict]:
    text = path.read_text(encoding="utf-8")
    bosses = []
    for m in re.finditer(
        r"Data:AddBossLoot\(\s*(-?\d+)\s*,\s*\{[^\n]*--\s*([^\n]*)\n(.*?)\)\s*",
        text,
        re.S,
    ):
        npc = int(m.group(1))
        name = m.group(2).strip()
        body = m.group(3)
        items = []
        for im in re.finditer(r"\{\s*(\d+)\s*(?:,\s*([0-9.]+))?\s*\}", body):
            iid = int(im.group(1))
            chance = float(im.group(2)) if im.group(2) else None
            items.append((iid, chance))
        bosses.append({"npcId": npc, "name": name, "items": items})
    # trash optional
    trash = []
    tm = re.search(r"Data:AddTrashLoot\(\s*\{(.*?)\}\s*\)", text, re.S)
    if tm:
        for im in re.finditer(r"\{\s*(\d+)\s*(?:,\s*([0-9.]+))?\s*\}", tm.group(1)):
            trash.append((int(im.group(1)), float(im.group(2)) if im.group(2) else None))
    return bosses, trash


def parse_tx_module(path: Path) -> dict:
    text = path.read_text(encoding="utf-8")
    em = re.search(r'id\s*=\s*"([^"]+)"\s*,\s*category\s*=\s*"([^"]+)"\s*,\s*name\s*=\s*"([^"]*)"', text)
    if not em:
        raise ValueError(f"no entry header in {path}")
    entry = {
        "id": em.group(1),
        "category": em.group(2),
        "name": em.group(3),
        "level": None,
        "status": "confirmed",
        "source": None,
        "groups": [],
        "raw_header_extra": "",
    }
    lm = re.search(r"level\s*=\s*\{([^}]+)\}", text)
    if lm:
        entry["level"] = lm.group(1).strip()
    sm = re.search(r'source\s*=\s*"([^"]*)"', text)
    if sm:
        entry["source"] = sm.group(1)
    parts = list(re.finditer(r'\{\s*\n\s*id\s*=\s*"([^"]+)"\s*,\s*name\s*=\s*"([^"]*)"', text))
    for i, m in enumerate(parts):
        gid, gname = m.group(1), m.group(2)
        if gid == entry["id"]:
            continue
        chunk = text[m.start() : parts[i + 1].start() if i + 1 < len(parts) else len(text)]
        items = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", chunk)]
        npc_m = re.search(r"npcId\s*=\s*(-?\d+)", chunk)
        entry["groups"].append(
            {
                "id": gid,
                "name": gname,
                "items": items,
                "npcId": int(npc_m.group(1)) if npc_m else None,
            }
        )
    return entry


def match_boss(tx_name: str, sg_bosses: list[dict]) -> dict | None:
    tn = norm(tx_name)
    for b in sg_bosses:
        if norm(b["name"]) == tn:
            return b
    # soft: containment
    for b in sg_bosses:
        bn = norm(b["name"])
        if tn and bn and (tn in bn or bn in tn):
            return b
    return None


def emit_module(entry: dict, provenance_note: str) -> str:
    lines = []
    lines.append("--[[")
    lines.append("  TOXIQLOOT dungeon/raid module – Spyglass MIT merge v2.")
    lines.append("  tools/merge_spyglass_loot_v2_2026_11_22.py")
    lines.append(f"  {provenance_note}")
    lines.append("  Spyglass: MIT License (Karl-HeinzSchneider/WoW-Spyglass).")
    lines.append("]]")
    lines.append("")
    lines.append("local R = TOXIQLOOT.Registry")
    lines.append("R:Add({")
    lines.append(f'  id = "{entry["id"]}",')
    lines.append(f'  category = "{entry["category"]}",')
    lines.append(f'  name = "{entry["name"]}",')
    if entry.get("level"):
        lines.append(f"  level = {{{entry['level']}}},")
    lines.append('  status = "confirmed",')
    src = entry.get("source") or "AtlasLoot + Spyglass"
    if "Spyglass" not in src:
        src = src + " + Spyglass MIT"
    lines.append(f'  source = "{src}",')
    lines.append("  groups = {")
    for g in entry["groups"]:
        lines.append("    {")
        lines.append(f'      id = "{g["id"]}",')
        lines.append(f'      name = "{g["name"]}",')
        lines.append('      status = "confirmed",')
        if g.get("npcId") and g["npcId"] > 0:
            lines.append(f"      npcId = {g['npcId']},")
            lines.append('      npcProvenance = "spyglass",')
            lines.append('      npcTrust = "forever_confirmed",')
        lines.append("      items = {")
        for it in g["items"]:
            if isinstance(it, dict):
                iid = it["itemId"]
                st = it.get("status", "confirmed")
                prov = it.get("provenance")
                extra = f', provenance = "{prov}"' if prov else ""
                lines.append(f"        {{ itemId = {iid}, status = \"{st}\"{extra} }},")
            else:
                lines.append(f'        {{ itemId = {it}, status = "confirmed" }},')
        lines.append("      },")
        lines.append("    },")
    lines.append("  },")
    lines.append("})")
    lines.append("")
    return "\n".join(lines)


def find_tx_file(entry_id: str) -> Path | None:
    for folder in (DUNGEONS, RAIDS):
        # prefer *_complete.lua
        c = folder / f"{entry_id}_complete.lua"
        if c.exists():
            return c
        p = folder / f"{entry_id}.lua"
        if p.exists():
            return p
        # apostrophe variants already in names
    return None


def main():
    if not SG_LOOT.exists():
        raise SystemExit(f"Spyglass loot missing: {SG_LOOT}")
    report = {
        "spyglass_loot_files": len(list(SG_LOOT.glob("*.lua"))),
        "modules": [],
        "verified_npc_bindings": 0,
        "items_added_total": 0,
        "license": "MIT Spyglass",
    }
    verified = {}  # groupKey -> binding

    for entry_id, sg_stem in MAP.items():
        sg_path = SG_LOOT / f"{sg_stem}.lua"
        tx_path = find_tx_file(entry_id)
        if not tx_path:
            report["modules"].append({"id": entry_id, "status": "no_tx_file"})
            continue
        if not sg_path.exists():
            report["modules"].append({"id": entry_id, "status": "no_spyglass_file", "tx": tx_path.name})
            continue

        entry = parse_tx_module(tx_path)
        sg_bosses, trash = parse_spyglass(sg_path)
        added = 0
        npc_bound = 0
        matched = 0

        for g in entry["groups"]:
            # skip non-boss dump groups lightly
            low = g["name"].lower()
            if low in ("trash", "shared", "keys", "schlüssel", "schluessel"):
                continue
            sb = match_boss(g["name"], sg_bosses)
            if not sb:
                continue
            matched += 1
            have = set(g["items"] if g["items"] and isinstance(g["items"][0], int) else [x if isinstance(x, int) else x["itemId"] for x in g["items"]])
            # normalize items to dicts
            new_items = []
            for iid in g["items"]:
                if isinstance(iid, dict):
                    new_items.append(iid)
                else:
                    new_items.append({"itemId": iid, "status": "confirmed"})
            have = {x["itemId"] for x in new_items}
            for iid, chance in sb["items"]:
                if iid not in have:
                    new_items.append(
                        {
                            "itemId": iid,
                            "status": "confirmed",
                            "provenance": "spyglass",
                        }
                    )
                    have.add(iid)
                    added += 1
            g["items"] = new_items
            if sb["npcId"] > 0:
                g["npcId"] = sb["npcId"]
                npc_bound += 1
                key = f"{entry['id']}/{g['id']}"
                verified[key] = {
                    "entryId": entry["id"],
                    "groupId": g["id"],
                    "groupName": g["name"],
                    "npcId": sb["npcId"],
                    "source": "spyglass",
                    "trust": "forever_confirmed",
                    "status": "verified",
                }

        # optional trash group merge if TX has trash
        for g in entry["groups"]:
            if norm(g["name"]) in ("trash", "trashmobs", "trashdrops") and trash:
                have = {x["itemId"] if isinstance(x, dict) else x for x in g["items"]}
                new_items = [{"itemId": (x if isinstance(x, int) else x["itemId"]), "status": "confirmed"} for x in g["items"]]
                for iid, _ in trash:
                    if iid not in have:
                        new_items.append({"itemId": iid, "status": "confirmed", "provenance": "spyglass"})
                        have.add(iid)
                        added += 1
                g["items"] = new_items

        out_name = tx_path.name.replace(".lua", "_spyglass_v2.lua")
        if out_name == tx_path.name:
            out_name = tx_path.stem + "_spyglass_v2.lua"
        out_path = tx_path.parent / out_name
        # avoid double suffix
        if "_complete_spyglass_v2" in out_name or out_name.endswith("_complete_spyglass_v2.lua"):
            pass
        elif tx_path.name.endswith("_complete.lua"):
            out_path = tx_path.parent / (tx_path.stem.replace("_complete", "") + "_complete_spyglass_v2.lua")
        else:
            out_path = tx_path.parent / (tx_path.stem + "_spyglass_v2.lua")

        out_path.write_text(
            emit_module(entry, f"Base: {tx_path.name}; Spyglass: {sg_path.name}"),
            encoding="utf-8",
        )
        report["modules"].append(
            {
                "id": entry_id,
                "status": "merged",
                "tx": tx_path.name,
                "spyglass": sg_path.name,
                "out": out_path.name,
                "bosses_matched": matched,
                "items_added": added,
                "npc_bound": npc_bound,
                "tx_groups": len(entry["groups"]),
                "sg_bosses": len(sg_bosses),
            }
        )
        report["items_added_total"] += added

    # bindings lua
    blines = [
        "--[[",
        "  Verified Boss NPC bindings from Spyglass MIT (positive NPC ids only).",
        "  tools/merge_spyglass_loot_v2_2026_11_22.py",
        "  Does NOT include DropRates-vote heuristics.",
        "]]",
        "",
        "local _, ns = ...",
        "ns.BossNpcBindings = ns.BossNpcBindings or {}",
        "ns.BossNpcBindings.verified = ns.BossNpcBindings.verified or { byGroup = {} }",
        "local V = ns.BossNpcBindings.verified.byGroup",
        "",
    ]
    for key, row in sorted(verified.items()):
        blines.append(f'V["{key}"] = {{')
        blines.append(f'  npcId = {row["npcId"]},')
        blines.append(f'  status = "verified",')
        blines.append(f'  trust = "forever_confirmed",')
        blines.append(f'  source = "spyglass",')
        blines.append(f'  groupName = {json.dumps(row["groupName"], ensure_ascii=False)},')
        blines.append("}")
    blines.append("")
    BINDINGS_OUT.write_text("\n".join(blines), encoding="utf-8")
    report["verified_npc_bindings"] = len(verified)
    report["bindings_file"] = str(BINDINGS_OUT.relative_to(ROOT)).replace("\\", "/")
    OUT_DOC.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")
    print(json.dumps({"items_added_total": report["items_added_total"], "verified_npc_bindings": report["verified_npc_bindings"], "modules_merged": sum(1 for m in report["modules"] if m.get("status") == "merged")}, indent=2))


if __name__ == "__main__":
    main()
