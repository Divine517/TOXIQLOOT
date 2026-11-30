# -*- coding: utf-8 -*-
"""Rebuild profession *_complete_v2.lua using Item ClassID/SubclassID/InventoryType.

MIT-free: uses existing Wago Item CSV + ProfessionDB + current complete modules.
Does not invent spells. Keeps Forever named-set groups. Original *_complete.lua untouched.
"""
from __future__ import annotations

import csv
import json
import re
from collections import defaultdict
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
CACHE = ROOT / "tools" / "cache" / "wago"
CRAFT = ROOT / "Data" / "Crafting"
OUT_DOC = ROOT / "docs" / "_profession_rebuild_itemclass_v2_2026-11-22.json"
BUILD_ITEM = "1.60.1.70790"  # Item table present; Class/Subclass/InvType
BUILD_SPELL = "1.60.1.71037"

# InventoryType
INV = {
    1: "head",
    3: "shoulder",
    4: "shirt",
    5: "chest",
    6: "waist",
    7: "legs",
    8: "feet",
    9: "wrist",
    10: "hands",
    14: "shield",
    16: "cloak",
    17: "2h",
    21: "mh",
    22: "oh",
}

# Weapon subclass (ClassID 2)
WEP = {
    0: "axe",
    1: "axe",
    4: "mace",
    5: "mace",
    6: "polearm",
    7: "sword",
    8: "sword",
    10: "staff",
    13: "fist",
    15: "dagger",
}

PROF_FILES = {
    "Alchemy": "Alchemy_complete.lua",
    "Blacksmithing": "Blacksmithing_complete.lua",
    "Leatherworking": "Leatherworking_complete.lua",
    "Tailoring": "Tailoring_complete.lua",
    "Engineering": "Engineering_complete.lua",
    "Enchanting": "Enchanting_complete.lua",
    "Cooking": "Cooking_complete.lua",
    "FirstAid": "FirstAid_complete.lua",
    "Mining": "Mining_complete.lua",
    "Herbalism": "Herbalism_complete.lua",
    "Fishing": "Fishing_complete.lua",
    "Skinning": "Skinning_complete.lua",
    "RoguePoisons": "RoguePoisons_complete.lua",
}

DE_NAMES = {
    "Alchemy": "Alchemie",
    "Blacksmithing": "Schmiedekunst",
    "Leatherworking": "Lederverarbeitung",
    "Tailoring": "Schneiderei",
    "Engineering": "Ingenieurskunst",
    "Enchanting": "Verzauberkunst",
    "Cooking": "Kochkunst",
    "FirstAid": "Erste Hilfe",
    "Mining": "Bergbau",
    "Herbalism": "Kräuterkunde",
    "Fishing": "Angeln",
    "Skinning": "Kürschnerei",
    "RoguePoisons": "Gifte",
}


def load_item_meta() -> dict[int, tuple[int, int, int]]:
    path = CACHE / f"Item_{BUILD_ITEM}.csv"
    meta = {}
    with path.open(encoding="utf-8", newline="") as f:
        for r in csv.DictReader(f):
            try:
                iid = int(r["ID"])
                meta[iid] = (
                    int(r.get("ClassID") or 0),
                    int(r.get("SubclassID") or 0),
                    int(r.get("InventoryType") or 0),
                )
            except ValueError:
                continue
    return meta


def load_spell_names() -> dict[int, str]:
    path = CACHE / f"SpellName_{BUILD_SPELL}.csv"
    out = {}
    with path.open(encoding="utf-8", newline="") as f:
        for r in csv.DictReader(f):
            try:
                out[int(r["ID"])] = r.get("Name_lang") or ""
            except ValueError:
                continue
    # prefer deDE overlay when present
    de = CACHE / f"SpellName_{BUILD_SPELL}_deDE.csv"
    if de.exists():
        with de.open(encoding="utf-8", newline="") as f:
            for r in csv.DictReader(f):
                try:
                    sid = int(r["ID"])
                    name = r.get("Name_lang") or ""
                    if name:
                        out[sid] = name
                except ValueError:
                    continue
    return out


def load_pdb_items() -> dict[int, int]:
    """spellId -> created itemId from ProfessionDB.lua + Forever overlay."""
    out: dict[int, int] = {}
    for path in (ROOT / "Data" / "ProfessionDB.lua", ROOT / "Data" / "ProfessionDB_Forever.lua"):
        text = path.read_text(encoding="utf-8")
        for m in re.finditer(
            r"\[(\d+)\]\s*=\s*\{[^}]*?itemId\s*=\s*(\d+)", text
        ):
            sid, iid = int(m.group(1)), int(m.group(2))
            if iid:
                out[sid] = iid
    return out


def parse_module(path: Path) -> tuple[list[tuple[str, str, list[int]]], set[int]]:
    """Return named groups (id, name, spells) and all spells. Forever set groups preserved by id."""
    text = path.read_text(encoding="utf-8")
    all_spells = {int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", text)}
    parts = list(re.finditer(r'id\s*=\s*"([^"]+)"\s*,\s*name\s*=\s*"([^"]*)"', text))
    groups = []
    for i, m in enumerate(parts):
        if m.group(1) in PROF_FILES:  # skip entry id line sometimes duplicated
            # entry-level id matches profession key only at top; keep all groups
            pass
        gid, gname = m.group(1), m.group(2)
        # skip the root entry id which equals profession module name without being a group
        chunk_start = m.start()
        chunk_end = parts[i + 1].start() if i + 1 < len(parts) else len(text)
        chunk = text[chunk_start:chunk_end]
        # Root R:Add block: first id is profession — groups follow with items=
        if "items =" not in chunk and i == 0:
            continue
        spells = [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", chunk)]
        if not spells and gid in DE_NAMES:
            continue
        groups.append((gid, gname, spells))
    return groups, all_spells


def is_forever_set_group(gid: str, gname: str) -> bool:
    low = (gname or "").lower()
    if "forever" in low and any(
        k in low
        for k in (
            "set",
            "acolyte",
            "crusader",
            "guard",
            "azure",
            "cloudy",
            "brawler",
            "defender",
            "stormrider",
            "totemic",
            "trapper",
            "wisdom",
            "flame",
            "pearly",
            "pristine",
            "shadow",
            "shining",
            "healing",
            "veteran",
            "protector",
        )
    ):
        return True
    return gid.startswith("forever_") or gid.startswith("fw_")


def classify_bs(class_id: int, subclass: int, inv: int, name: str) -> str:
    n = (name or "").lower()
    if class_id == 2:
        kind = WEP.get(subclass)
        if kind == "dagger":
            return "waffen_dolche"
        if kind == "axe":
            return "waffen_aexte"
        if kind == "mace":
            return "waffen_streitkolben"
        if kind == "sword":
            return "waffen_schwerter"
        if kind == "polearm":
            return "waffen_stangenwaffen"
        if kind in ("fist", "staff"):
            return "waffen_sonstige"
    if class_id == 4:
        if inv == 14 or subclass == 6:  # shield
            return "schilde"
        slot = INV.get(inv)
        mapping = {
            "head": "ruestung_kopf",
            "shoulder": "ruestung_schulter",
            "chest": "ruestung_brust",
            "feet": "ruestung_fuesse",
            "hands": "ruestung_haende",
            "legs": "ruestung_beine",
            "waist": "ruestung_taille",
            "wrist": "ruestung_armschienen",
        }
        if slot in mapping:
            return mapping[slot]
    # trade goods / reagents
    if class_id in (0, 5, 7, 9) or inv == 0:
        if any(k in n for k in ("sharpen", "weight", "spike", "chain", "wetz", "schleif", "gewicht", "vergütung", "verguetung", "veredelung")):
            return "verbesserungen"
        if any(k in n for k in ("bar", "barren", "ingot", "steel", "refine", "grinding", "stone", "key", "dietrich", "skeleton")):
            return "materialien"
        if class_id == 7:
            return "materialien"
    # name fallback for missing item meta
    if any(k in n for k in ("dagger", "dolch")):
        return "waffen_dolche"
    if any(k in n for k in ("axe", "axt")):
        return "waffen_aexte"
    if any(k in n for k in ("mace", "hammer", "streitkolben", "schlägel", "schlaegel")):
        return "waffen_streitkolben"
    if any(k in n for k in ("sword", "schwert", "claymore", "klinge")):
        return "waffen_schwerter"
    if any(k in n for k in ("polearm", "halberd", "stangen", "spear", "speer")):
        return "waffen_stangenwaffen"
    if any(k in n for k in ("shield", "schild")):
        return "schilde"
    if any(k in n for k in ("helm", "coif", "crown", "kopf")):
        return "ruestung_kopf"
    if any(k in n for k in ("shoulder", "schulter", "pauldrons")):
        return "ruestung_schulter"
    if any(k in n for k in ("gauntlet", "glove", "handschuh", "stulpen")):
        return "ruestung_haende"
    if any(k in n for k in ("boot", "stiefel", "greave", "sabaton")):
        return "ruestung_fuesse"
    if any(k in n for k in ("legging", "legplate", "bein", "hose", "gamaschen")):
        return "ruestung_beine"
    if any(k in n for k in ("belt", "girdle", "gürtel", "guertel")):
        return "ruestung_taille"
    if any(k in n for k in ("bracer", "wrist", "armschiene")):
        return "ruestung_armschienen"
    if any(k in n for k in ("breastplate", "chest", "hauberk", "brust", "küra", "kuerass", "plate", "mail", "chain")):
        return "ruestung_brust"
    if any(k in n for k in ("sharpen", "weight", "spike", "wetz", "schleif", "gewicht")):
        return "verbesserungen"
    if any(k in n for k in ("bar", "barren", "ingot")):
        return "materialien"
    return "sonstiges"


def classify_armor_generic(class_id: int, subclass: int, inv: int, name: str, cloak_ok: bool) -> str:
    n = (name or "").lower()
    if cloak_ok and (inv == 16 or "cloak" in n or "cape" in n or "umhang" in n):
        return "ruestung_umhang"
    if class_id == 4:
        slot = INV.get(inv)
        mapping = {
            "head": "ruestung_kopf",
            "shoulder": "ruestung_schulter",
            "chest": "ruestung_brust",
            "feet": "ruestung_fuesse",
            "hands": "ruestung_haende",
            "legs": "ruestung_beine",
            "waist": "ruestung_taille",
            "wrist": "ruestung_armschienen",
            "cloak": "ruestung_umhang" if cloak_ok else "sonstiges",
        }
        if slot in mapping:
            return mapping[slot]
    return "sonstiges"


def classify_alchemy(class_id: int, name: str) -> str:
    n = (name or "").lower()
    if any(k in n for k in ("flask", "fläsch", "flaesch", "destillat")):
        return "flaeschchen"
    if any(k in n for k in ("mana",)):
        return "manatraenke"
    if any(k in n for k in ("heal", "heil", "rejuven", "renewal", "living action", "freiheit", "free action")):
        return "heiltraenke"
    if any(k in n for k in ("resist", "schutz", "protection", "absorption", "steinschutz", "shadow protection", "fire protection", "frost protection", "nature protection", "arcane protection")):
        return "schutztraenke"
    if any(k in n for k in ("agility", "strength", "intellect", "spirit", "stamina", "defense", "armor", "troll", "mongoose", "giants", "fortitude", "detect", "invis", "swim", "water breathing", "underwater", "rage", "energy", "speed", "swiftness", "elixier", "elixir")):
        if "oil" in n or "öl" in n or "oel" in n:
            return "oele_und_sonstiges"
        return "elixiere"
    if any(k in n for k in ("oil", "öl", "oel", "stone", "stein", "transmute", "transmut")):
        return "oele_und_sonstiges"
    if any(k in n for k in ("potion", "trank", "draught")):
        return "nutztraenke"
    return "sonstiges"


def classify_cooking(name: str) -> str:
    n = (name or "").lower()
    if any(k in n for k in ("bread", "brot", "muffin", "cake", "kuchen", "pie", "tarte")):
        return "backwaren"
    if any(k in n for k in ("fish", "fisch", "clam", "muschel", "crab", "krebs", "lobster")):
        return "fischgerichte"
    if any(k in n for k in ("meat", "fleisch", "steak", "ribs", "rippchen", "wolf", "boar", "bear", "raptor", "kodo", "dragon", "chimera", "spider", "scorpion")):
        return "fleischgerichte"
    if any(k in n for k in ("feast", "festmahl", "special", "gourmet")):
        return "festmahle"
    return "sonstiges"


def classify_firstaid(name: str) -> str:
    n = (name or "").lower()
    if any(k in n for k in ("bandage", "verband")):
        return "verbaende"
    if any(k in n for k in ("anti-venom", "antivenom", "gegengift", "serum")):
        return "gegengifte"
    return "sonstiges"


BS_GROUPS = [
    ("waffen_dolche", "Waffen – Dolche"),
    ("waffen_aexte", "Waffen – Äxte"),
    ("waffen_streitkolben", "Waffen – Streitkolben"),
    ("waffen_schwerter", "Waffen – Schwerter"),
    ("waffen_stangenwaffen", "Waffen – Stangenwaffen"),
    ("waffen_sonstige", "Waffen – Sonstige"),
    ("schilde", "Schilde"),
    ("ruestung_kopf", "Rüstung – Kopf"),
    ("ruestung_schulter", "Rüstung – Schulter"),
    ("ruestung_brust", "Rüstung – Brust"),
    ("ruestung_fuesse", "Rüstung – Füße"),
    ("ruestung_haende", "Rüstung – Hände"),
    ("ruestung_beine", "Rüstung – Beine"),
    ("ruestung_taille", "Rüstung – Taille"),
    ("ruestung_armschienen", "Rüstung – Armschienen"),
    ("verbesserungen", "Verbesserungen"),
    ("materialien", "Materialien"),
    ("sonstiges", "Sonstiges"),
]

ALC_GROUPS = [
    ("heiltraenke", "Heiltränke"),
    ("manatraenke", "Manatränke"),
    ("schutztraenke", "Schutztränke"),
    ("flaeschchen", "Fläschchen"),
    ("elixiere", "Elixiere"),
    ("nutztraenke", "Nutztränke"),
    ("oele_und_sonstiges", "Öle und Transmutationen"),
    ("sonstiges", "Sonstiges"),
]

COOK_GROUPS = [
    ("fleischgerichte", "Fleischgerichte"),
    ("fischgerichte", "Fischgerichte"),
    ("backwaren", "Backwaren"),
    ("festmahle", "Festmahle"),
    ("sonstiges", "Sonstiges"),
]

FA_GROUPS = [
    ("verbaende", "Verbände"),
    ("gegengifte", "Gegengifte"),
    ("sonstiges", "Sonstiges"),
]


def emit_lua(prof_key: str, groups: list[tuple[str, str, list[int]]], forever_sets: list[tuple[str, str, list[int]]]) -> str:
    lines = []
    lines.append("--[[")
    lines.append(f"  TOXIQLOOT {DE_NAMES[prof_key]} – ItemClass-Klassifikation v2.")
    lines.append("  tools/rebuild_professions_itemclass_v2_2026_11_22.py")
    lines.append("  Quelle: ProfessionDB + Wago Item ClassID/SubclassID/InventoryType.")
    lines.append("  Originale *_complete.lua unverändert; diese Datei ersetzt sie in der TOC.")
    lines.append("]]")
    lines.append("")
    lines.append("local R = TOXIQLOOT.Registry")
    lines.append("R:Add({")
    lines.append(f'  id = "{prof_key}",')
    lines.append('  category = "crafting",')
    lines.append(f'  name = "{DE_NAMES[prof_key]}",')
    lines.append('  status = "confirmed",')
    lines.append('  source = "ProfessionDB + Wago Item meta (itemclass v2)",')
    lines.append("  groups = {")
    for gid, gname, spells in forever_sets + groups:
        if not spells:
            continue
        lines.append("    {")
        lines.append(f'      id = "{gid}",')
        lines.append(f'      name = "{gname}",')
        lines.append('      status = "confirmed",')
        lines.append("      items = {")
        for sid in spells:
            lines.append(f"        {{ spellId = {sid}, status = \"confirmed\" }},")
        lines.append("      },")
        lines.append("    },")
    lines.append("  },")
    lines.append("})")
    lines.append("")
    return "\n".join(lines)


def rebuild_one(
    prof_key: str,
    item_meta: dict[int, tuple[int, int, int]],
    spell_names: dict[int, str],
    pdb: dict[int, int],
) -> dict:
    src = CRAFT / PROF_FILES[prof_key]
    groups_in, all_spells = parse_module(src)
    forever_sets = []
    assigned: set[int] = set()
    buckets: dict[str, list[int]] = defaultdict(list)

    # preserve forever set groups first
    for gid, gname, spells in groups_in:
        if is_forever_set_group(gid, gname):
            forever_sets.append((gid, gname, spells))
            assigned.update(spells)

    remaining = sorted(all_spells - assigned)

    if prof_key == "Blacksmithing":
        group_defs = BS_GROUPS
        for sid in remaining:
            iid = pdb.get(sid, 0)
            meta = item_meta.get(iid, (0, 0, 0)) if iid else (0, 0, 0)
            gid = classify_bs(meta[0], meta[1], meta[2], spell_names.get(sid, ""))
            buckets[gid].append(sid)
    elif prof_key == "Alchemy":
        group_defs = ALC_GROUPS
        for sid in remaining:
            iid = pdb.get(sid, 0)
            meta = item_meta.get(iid, (0, 0, 0)) if iid else (0, 0, 0)
            gid = classify_alchemy(meta[0], spell_names.get(sid, ""))
            buckets[gid].append(sid)
    elif prof_key == "Cooking":
        group_defs = COOK_GROUPS
        for sid in remaining:
            gid = classify_cooking(spell_names.get(sid, ""))
            buckets[gid].append(sid)
    elif prof_key == "FirstAid":
        group_defs = FA_GROUPS
        for sid in remaining:
            gid = classify_firstaid(spell_names.get(sid, ""))
            buckets[gid].append(sid)
    elif prof_key in ("Leatherworking", "Tailoring"):
        # keep existing non-sonstiges groups from input; only reclassify Sonstiges via item meta
        group_defs = []
        sonst = set()
        for gid, gname, spells in groups_in:
            if is_forever_set_group(gid, gname):
                continue
            if gid == "sonstiges" or gname == "Sonstiges":
                sonst.update(spells)
                continue
            buckets[gid] = list(spells)
            group_defs.append((gid, gname))
        group_defs.append(("sonstiges", "Sonstiges"))
        cloak_ok = prof_key == "Leatherworking" or prof_key == "Tailoring"
        for sid in sorted(sonst):
            iid = pdb.get(sid, 0)
            meta = item_meta.get(iid, (0, 0, 0)) if iid else (0, 0, 0)
            gid = classify_armor_generic(meta[0], meta[1], meta[2], spell_names.get(sid, ""), cloak_ok)
            if gid == "sonstiges":
                # try name-based from original LW/Tailoring keywords lightly
                n = (spell_names.get(sid, "") or "").lower()
                if any(k in n for k in ("bag", "tasche", "rucksack", "pouch", "beutel")):
                    gid = "taschen" if ("taschen", "Taschen") in group_defs or any(g[0] == "taschen" for g in group_defs) else "sonstiges"
                elif any(k in n for k in ("boot", "stiefel")):
                    gid = "ruestung_fuesse"
                elif any(k in n for k in ("glove", "handschuh")):
                    gid = "ruestung_haende"
                elif any(k in n for k in ("belt", "gürtel", "guertel")):
                    gid = "ruestung_taille"
                elif any(k in n for k in ("bracer", "armschiene")):
                    gid = "ruestung_armschienen"
                elif any(k in n for k in ("legging", "hose", "bein")):
                    gid = "ruestung_beine"
                elif any(k in n for k in ("helm", "hood", "kapuze", "kopf")):
                    gid = "ruestung_kopf"
                elif any(k in n for k in ("shoulder", "schulter")):
                    gid = "ruestung_schulter"
                elif any(k in n for k in ("chest", "tunic", "vest", "brust", "weste")):
                    gid = "ruestung_brust"
                elif any(k in n for k in ("cloak", "cape", "umhang")):
                    gid = "ruestung_umhang"
            if gid not in buckets and gid != "sonstiges":
                # ensure label exists
                labels = {
                    "ruestung_kopf": "Rüstung – Kopf",
                    "ruestung_schulter": "Rüstung – Schulter",
                    "ruestung_brust": "Rüstung – Brust",
                    "ruestung_fuesse": "Rüstung – Füße",
                    "ruestung_haende": "Rüstung – Hände",
                    "ruestung_beine": "Rüstung – Beine",
                    "ruestung_taille": "Rüstung – Taille",
                    "ruestung_armschienen": "Rüstung – Armschienen",
                    "ruestung_umhang": "Rüstung – Umhang",
                    "taschen": "Taschen",
                }
                if gid in labels and not any(g[0] == gid for g in group_defs):
                    # insert before sonstiges
                    group_defs.insert(-1, (gid, labels[gid]))
            buckets[gid].append(sid)
    else:
        # Enchanting / Engineering / gathering / poisons: copy structure, leave as-is into v2
        out_groups = []
        for gid, gname, spells in groups_in:
            if gid in DE_NAMES or (not spells and gid == prof_key):
                continue
            out_groups.append((gid, gname, spells))
        out_path = CRAFT / f"{prof_key}_complete_v2.lua"
        out_path.write_text(emit_lua(prof_key, [(g, n, s) for g, n, s in out_groups if not is_forever_set_group(g, n)], 
                                      [(g, n, s) for g, n, s in out_groups if is_forever_set_group(g, n)]), encoding="utf-8")
        sonst = 0
        for g, n, s in out_groups:
            if g == "sonstiges" or n == "Sonstiges":
                sonst = len(s)
        return {
            "profession": prof_key,
            "spells": len(all_spells),
            "sonstiges_before": sonst,
            "sonstiges_after": sonst,
            "mode": "copy",
            "out": str(out_path.name),
        }

    # count before
    sonst_before = 0
    for gid, gname, spells in groups_in:
        if gid == "sonstiges" or gname == "Sonstiges":
            sonst_before = len(spells)

    ordered = []
    for gid, gname in group_defs:
        spells = sorted(set(buckets.get(gid, [])))
        ordered.append((gid, gname, spells))

    out_path = CRAFT / f"{prof_key}_complete_v2.lua"
    out_path.write_text(emit_lua(prof_key, ordered, forever_sets), encoding="utf-8")

    # verify no loss
    written = set()
    for _, _, spells in forever_sets + ordered:
        written.update(spells)
    missing = sorted(all_spells - written)
    if missing:
        # dump leftovers into Sonstiges
        for sid in missing:
            buckets["sonstiges"].append(sid)
        ordered = []
        for gid, gname in group_defs:
            spells = sorted(set(buckets.get(gid, [])))
            ordered.append((gid, gname, spells))
        out_path.write_text(emit_lua(prof_key, ordered, forever_sets), encoding="utf-8")
        written = set()
        for _, _, spells in forever_sets + ordered:
            written.update(spells)

    sonst_after = len(set(buckets.get("sonstiges", [])))
    return {
        "profession": prof_key,
        "spells": len(all_spells),
        "sonstiges_before": sonst_before,
        "sonstiges_after": sonst_after,
        "forever_sets": len(forever_sets),
        "missing_after_fix": len(all_spells - written),
        "out": str(out_path.name),
        "mode": "itemclass",
    }


def main():
    item_meta = load_item_meta()
    spell_names = load_spell_names()
    pdb = load_pdb_items()
    report = {
        "item_meta_rows": len(item_meta),
        "pdb_spells": len(pdb),
        "professions": [],
    }
    priority = [
        "Blacksmithing",
        "Alchemy",
        "Cooking",
        "FirstAid",
        "Leatherworking",
        "Tailoring",
        "Enchanting",
        "Engineering",
        "Mining",
        "Herbalism",
        "Fishing",
        "Skinning",
        "RoguePoisons",
    ]
    for key in priority:
        report["professions"].append(rebuild_one(key, item_meta, spell_names, pdb))
    OUT_DOC.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")
    print(json.dumps(report, indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()
