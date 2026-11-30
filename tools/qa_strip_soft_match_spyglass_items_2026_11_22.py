# -*- coding: utf-8 -*-
"""Remove Spyglass-added items from boss groups that only soft-matched by name."""
from __future__ import annotations

import json
import re
import unicodedata
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
SG_LOOT = ROOT / "tools/_external_data_2026-11-22/WoW-Spyglass/Spyglass/db/generated/loot"
DOC = ROOT / "docs/_qa_soft_strip_2026-11-22.json"
AUDIT = json.loads((ROOT / "docs/_qa_spyglass_audit_2026-11-22.json").read_text(encoding="utf-8"))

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


def parse_sg(path: Path):
    text = path.read_text(encoding="utf-8")
    out = []
    for m in re.finditer(
        r"Data:AddBossLoot\(\s*(-?\d+)\s*,\s*\{[^\n]*--\s*([^\n]*)\n(.*?)\)\s*",
        text,
        re.S,
    ):
        name = m.group(2).strip()
        items = set(int(x) for x in re.findall(r"\{\s*(\d+)", m.group(3)))
        out.append((norm(name), items, name))
    return out


def find_merged(entry_id: str) -> Path | None:
    d = ROOT / "Data/Dungeons"
    for p in d.glob("*spyglass_v2.lua"):
        head = p.read_text(encoding="utf-8", errors="replace")[:300]
        if f'id = "{entry_id}"' in head:
            return p
    return None


def find_base(entry_id: str) -> Path | None:
    d = ROOT / "Data/Dungeons"
    for suf in ("_complete.lua", ".lua"):
        p = d / f"{entry_id}{suf}"
        if p.exists() and "spyglass" not in p.name:
            return p
    for p in d.glob("*.lua"):
        if "spyglass" in p.name:
            continue
        if f'id = "{entry_id}"' in p.read_text(encoding="utf-8", errors="replace")[:300]:
            return p
    return None


removed_total = 0
details = []

for entry, stem in MAP.items():
    sg = SG_LOOT / f"{stem}.lua"
    merged = find_merged(entry)
    base = find_base(entry)
    if not (sg.exists() and merged and base):
        continue
    bosses = parse_sg(sg)
    base_text = base.read_text(encoding="utf-8")
    # base items per group id
    base_parts = list(re.finditer(r'\{\s*\n\s*id\s*=\s*"([^"]+)"\s*,\s*name\s*=\s*"([^"]*)"', base_text))
    base_items = {}
    entry_m = re.search(r'id\s*=\s*"([^"]+)"', base_text)
    eid = entry_m.group(1) if entry_m else entry
    for i, m in enumerate(base_parts):
        gid, gname = m.group(1), m.group(2)
        if gid == eid:
            continue
        chunk = base_text[m.start() : base_parts[i + 1].start() if i + 1 < len(base_parts) else len(base_text)]
        base_items[gid] = set(int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", chunk))

    text = merged.read_text(encoding="utf-8")
    parts = list(re.finditer(r'\{\s*\n\s*id\s*=\s*"([^"]+)"\s*,\s*name\s*=\s*"([^"]*)"', text))
    soft_groups = []
    for i, m in enumerate(parts):
        gid, gname = m.group(1), m.group(2)
        if gid == eid:
            continue
        nn = norm(gname)
        exact = [b for b in bosses if b[0] == nn]
        soft = [b for b in bosses if nn and b[0] and (nn in b[0] or b[0] in nn)]
        quality = "exact" if len(exact) == 1 else ("soft" if len(soft) == 1 and not exact else "other")
        if quality != "soft":
            continue
        # remove items that are NOT in base for this group (spyglass soft adds)
        keep = base_items.get(gid, set())
        soft_groups.append((gid, gname, keep, soft[0][1] if soft else set()))

    if not soft_groups:
        continue

    # rebuild file groups: for soft groups, drop provenance=spyglass items not in base
    new_parts = []
    file_removed = 0
    # simpler approach: line-filter item rows inside soft groups
    out = []
    i = 0
    lines = text.splitlines(keepends=True)
    current_gid = None
    current_soft = False
    soft_keep = set()
    soft_map = {g[0]: g[2] for g in soft_groups}

    for line in lines:
        gm = re.search(r'id\s*=\s*"([^"]+)"', line)
        # detect group id lines that are not entry
        if gm and "name =" not in line and re.search(r'^\s*id\s*=', line):
            gid = gm.group(1)
            if gid in soft_map:
                current_gid = gid
                current_soft = True
                soft_keep = soft_map[gid]
            elif gid == eid:
                current_soft = False
                current_gid = gid
            else:
                # may be group id
                if gid != eid:
                    current_gid = gid
                    current_soft = gid in soft_map
                    soft_keep = soft_map.get(gid, set())
        if current_soft and "itemId" in line:
            im = re.search(r"itemId\s*=\s*(\d+)", line)
            if im:
                iid = int(im.group(1))
                if iid not in soft_keep and 'provenance = "spyglass"' in line:
                    file_removed += 1
                    continue
                if iid not in soft_keep and "provenance" not in line:
                    # spyglass adds sometimes without provenance if rewritten - still remove if not in base
                    # but keep if no provenance and in keep already handled
                    if iid not in soft_keep:
                        # only strip if this group was soft and item not in base
                        file_removed += 1
                        continue
        out.append(line)

    if file_removed:
        merged.write_text("".join(out), encoding="utf-8")
        removed_total += file_removed
        details.append({"entryId": entry, "removed": file_removed, "softGroups": [g[0] for g in soft_groups]})

DOC.write_text(json.dumps({"removed_total": removed_total, "details": details}, indent=2), encoding="utf-8")
print(json.dumps({"removed_total": removed_total, "files": len(details)}, indent=2))
