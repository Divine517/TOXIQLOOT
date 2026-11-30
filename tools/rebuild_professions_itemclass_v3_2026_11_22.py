# -*- coding: utf-8 -*-
"""Profession rebuild v3: itemclass + strong name fallback; Alchemy/Cooking/FA only reclass Sonstiges."""
from __future__ import annotations

import csv
import json
import re
from collections import defaultdict
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
CACHE = ROOT / "tools" / "cache" / "wago"
CRAFT = ROOT / "Data" / "Crafting"
OUT_DOC = ROOT / "docs" / "_profession_rebuild_itemclass_v3_2026-11-22.json"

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

WEP = {0: "axe", 1: "axe", 4: "mace", 5: "mace", 6: "polearm", 7: "sword", 8: "sword", 10: "staff", 13: "fist", 15: "dagger"}
INV = {1: "head", 3: "shoulder", 5: "chest", 6: "waist", 7: "legs", 8: "feet", 9: "wrist", 10: "hands", 14: "shield", 16: "cloak"}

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


def load_item_meta():
    meta = {}
    with open(CACHE / "Item_1.60.1.70790.csv", encoding="utf-8", newline="") as f:
        for r in csv.DictReader(f):
            try:
                meta[int(r["ID"])] = (int(r["ClassID"]), int(r["SubclassID"]), int(r["InventoryType"]))
            except Exception:
                pass
    return meta


def load_spell_names():
    out = {}
    with open(CACHE / "SpellName_1.60.1.71037.csv", encoding="utf-8", newline="") as f:
        for r in csv.DictReader(f):
            try:
                out[int(r["ID"])] = r.get("Name_lang") or ""
            except Exception:
                pass
    de = CACHE / "SpellName_1.60.1.71037_deDE.csv"
    if de.exists():
        with open(de, encoding="utf-8", newline="") as f:
            for r in csv.DictReader(f):
                try:
                    sid = int(r["ID"])
                    if r.get("Name_lang"):
                        out[sid] = r["Name_lang"]
                except Exception:
                    pass
    return out


def load_pdb_and_creates():
    pdb = {}
    for path in (ROOT / "Data/ProfessionDB.lua", ROOT / "Data/ProfessionDB_Forever.lua"):
        text = path.read_text(encoding="utf-8")
        for m in re.finditer(r"\[(\d+)\]\s*=\s*\{[^}]*?itemId\s*=\s*(\d+)", text):
            sid, iid = int(m.group(1)), int(m.group(2))
            if iid:
                pdb[sid] = iid
    # SpellEffect create item (Effect 24 / 157 typical) – EffectItemType / EffectMiscValue
    se = CACHE / "SpellEffect_1.60.1.71037.csv"
    if se.exists():
        with open(se, encoding="utf-8", newline="") as f:
            rows = list(csv.DictReader(f))
        cols = rows[0].keys() if rows else []
        # find useful columns
        for r in rows:
            try:
                spell = int(r.get("SpellID") or r.get("SpellID_0") or 0)
            except Exception:
                continue
            if not spell or spell in pdb:
                continue
            eff = r.get("Effect") or r.get("EffectIndex") or ""
            for key in ("EffectItemType", "EffectMiscValue_0", "EffectMiscValue", "ItemID"):
                if key in r and r[key] and r[key] not in ("0", ""):
                    try:
                        iid = int(float(r[key]))
                    except Exception:
                        continue
                    if iid > 0 and (str(eff) in ("24", "157", "53", "54") or key == "EffectItemType"):
                        # Effect 24 = create item
                        if key == "EffectItemType" or str(eff) in ("24", "157"):
                            pdb[spell] = iid
                            break
    return pdb


def parse_groups(path: Path):
    text = path.read_text(encoding="utf-8")
    all_spells = {int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", text)}
    parts = list(re.finditer(r'id\s*=\s*"([^"]+)"\s*,\s*name\s*=\s*"([^"]*)"', text))
    groups = []
    for i, m in enumerate(parts):
        gid, gname = m.group(1), m.group(2)
        chunk = text[m.start() : parts[i + 1].start() if i + 1 < len(parts) else len(text)]
        spells = [int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", chunk)]
        if not spells:
            continue
        if gid in DE_NAMES and gname == DE_NAMES.get(gid):
            continue
        groups.append((gid, gname, spells))
    return groups, all_spells


def classify_bs_name(n: str) -> str | None:
    n = (n or "").lower()
    if any(k in n for k in ("weapon chain", "spurs", "wetz", "schleif", "sharpen", "weight", "spike", "counterweight", "waffenkette")):
        return "verbesserungen"
    if any(k in n for k in ("anvil", "forge", "rod", "barren", "bar ", "ingot", "plates", "chain")) and "mail" not in n and "grasp" not in n:
        if "chain" in n and "weapon" not in n and "ironforge" in n:
            return "materialien"
        if any(k in n for k in ("anvil", "forge", "rod", "barren", "ingot", "plates")):
            return "materialien"
    if any(k in n for k in ("dagger", "dolch", "talon", "heartseeker", "shiv", "poniard")):
        return "waffen_dolche"
    if any(k in n for k in ("axe", "axt", "reaper", "hew", "hackebeil")):
        return "waffen_aexte"
    if any(k in n for k in ("mace", "hammer", "streitkolben", "destroyer", "pulver", "zertrümmer", "zertruemmer", "schlägel", "schlaegel")):
        return "waffen_streitkolben"
    if any(k in n for k in ("sword", "schwert", "champion", "claymore", "edge", "klinge", "frostguard", "reaver", "desecration", "tranquility")):
        # Tranquility/Desecration often weapons in SoD/Forever BS
        if "spaulders" in n or "grips" in n or "visor" in n or "tunic" in n:
            pass
        else:
            return "waffen_schwerter"
    if any(k in n for k in ("polearm", "halberd", "stangen", "spear", "speer")):
        return "waffen_stangenwaffen"
    if any(k in n for k in ("shield", "schild", "defender", "protectors", "buckler")) and "grip" not in n:
        # Obsidian Defender / Scarlet Soldier's Protectors may be shields
        if "protectors" in n or "defender" in n or "shield" in n or "schild" in n or "buckler" in n:
            return "schilde"
    if any(k in n for k in ("helm", "braincage", "visor", "coif", "crown", "warcrest", "kopf", "hood", "circlet")):
        return "ruestung_kopf"
    if any(k in n for k in ("shoulder", "spaulders", "mantle", "schulter", "pauldrons")):
        return "ruestung_schulter"
    if any(k in n for k in ("gauntlet", "glove", "grip", "handschuh", "grasp", "stulpen", "handschutz")):
        return "ruestung_haende"
    if any(k in n for k in ("boot", "stomper", "stiefel", "greave", "sabaton", "tread")):
        return "ruestung_fuesse"
    if any(k in n for k in ("legging", "legplate", "bein", "hose", "gamaschen", "kilt")):
        return "ruestung_beine"
    if any(k in n for k in ("belt", "waistguard", "girdle", "gürtel", "guertel", "taille")):
        return "ruestung_taille"
    if any(k in n for k in ("bracer", "wrist", "armschiene", "vambrace")):
        return "ruestung_armschienen"
    if any(k in n for k in ("breastplate", "tunic", "hauberk", "chest", "plate", "brust", "mail tunic", "kürass", "kuerass")):
        return "ruestung_brust"
    return None


def classify_bs(class_id, subclass, inv, name: str) -> str:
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
        if inv == 14 or subclass == 6:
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
    if class_id in (0, 7) or (class_id == 0 and inv == 0):
        hit = classify_bs_name(name)
        if hit:
            return hit
        return "materialien" if class_id == 7 else "verbesserungen"
    hit = classify_bs_name(name)
    return hit or "sonstiges"


def classify_armor_name(n: str, cloak_ok: bool) -> str:
    n = (n or "").lower()
    if cloak_ok and any(k in n for k in ("cloak", "cape", "umhang")):
        return "ruestung_umhang"
    if any(k in n for k in ("bag", "tasche", "pouch", "beutel", "rucksack")):
        return "taschen"
    if any(k in n for k in ("helm", "hood", "kapuze", "kopf", "mask", "coif", "crown")):
        return "ruestung_kopf"
    if any(k in n for k in ("shoulder", "schulter", "mantle", "spaulders")):
        return "ruestung_schulter"
    if any(k in n for k in ("glove", "handschuh", "gauntlet", "grip")):
        return "ruestung_haende"
    if any(k in n for k in ("boot", "stiefel")):
        return "ruestung_fuesse"
    if any(k in n for k in ("legging", "hose", "bein", "pants")):
        return "ruestung_beine"
    if any(k in n for k in ("belt", "gürtel", "guertel", "waist")):
        return "ruestung_taille"
    if any(k in n for k in ("bracer", "armschiene", "wrist")):
        return "ruestung_armschienen"
    if any(k in n for k in ("chest", "tunic", "vest", "brust", "weste", "hauberk")):
        return "ruestung_brust"
    return "sonstiges"


def emit_lua(prof_key: str, groups):
    lines = [
        "--[[",
        f"  TOXIQLOOT {DE_NAMES[prof_key]} – ItemClass-Klassifikation v3.",
        "  tools/rebuild_professions_itemclass_v3_2026_11_22.py",
        "]]",
        "",
        "local R = TOXIQLOOT.Registry",
        "R:Add({",
        f'  id = "{prof_key}",',
        '  category = "crafting",',
        f'  name = "{DE_NAMES[prof_key]}",',
        '  status = "confirmed",',
        '  source = "ProfessionDB + Wago Item meta (itemclass v3)",',
        "  groups = {",
    ]
    for gid, gname, spells in groups:
        if not spells:
            continue
        lines.append("    {")
        lines.append(f'      id = "{gid}",')
        lines.append(f'      name = "{gname}",')
        lines.append('      status = "confirmed",')
        lines.append("      items = {")
        for sid in spells:
            lines.append(f'        {{ spellId = {sid}, status = "confirmed" }},')
        lines.append("      },")
        lines.append("    },")
    lines += ["  },", "})", ""]
    return "\n".join(lines)


def rebuild_bs(item_meta, names, pdb):
    groups_in, all_spells = parse_groups(CRAFT / "Blacksmithing_complete.lua")
    sonst_before = 0
    for gid, gname, spells in groups_in:
        if gid == "sonstiges" or gname == "Sonstiges":
            sonst_before = len(spells)
    buckets = defaultdict(list)
    for sid in sorted(all_spells):
        iid = pdb.get(sid, 0)
        meta = item_meta.get(iid, (0, 0, 0)) if iid else (0, 0, 0)
        gid = classify_bs(meta[0], meta[1], meta[2], names.get(sid, ""))
        buckets[gid].append(sid)
    ordered = [(gid, gname, sorted(set(buckets.get(gid, [])))) for gid, gname in BS_GROUPS]
    written = set()
    for _, _, s in ordered:
        written.update(s)
    assert written == all_spells, f"spell loss {all_spells-written}"
    out = CRAFT / "Blacksmithing_complete_v3.lua"
    out.write_text(emit_lua("Blacksmithing", ordered), encoding="utf-8")
    return {
        "profession": "Blacksmithing",
        "spells": len(all_spells),
        "sonstiges_before": sonst_before,
        "sonstiges_after": len(buckets.get("sonstiges", [])),
        "out": out.name,
    }


def rebuild_reclass_sonstiges_only(prof_key, classifier, item_meta, names, pdb, ensure_groups=None):
    groups_in, all_spells = parse_groups(CRAFT / PROF_FILES[prof_key])
    sonst_before = 0
    kept = []
    sonst_spells = []
    for gid, gname, spells in groups_in:
        if gid == "sonstiges" or gname == "Sonstiges":
            sonst_before = len(spells)
            sonst_spells = list(spells)
        else:
            kept.append((gid, gname, list(spells)))
    # reclass sonstiges into existing group ids when possible
    id_to_name = {gid: gname for gid, gname, _ in kept}
    if ensure_groups:
        for gid, gname in ensure_groups:
            if gid not in id_to_name:
                kept.append((gid, gname, []))
                id_to_name[gid] = gname
    buckets = defaultdict(list)
    leftovers = []
    for sid in sonst_spells:
        iid = pdb.get(sid, 0)
        meta = item_meta.get(iid, (0, 0, 0)) if iid else (0, 0, 0)
        gid = classifier(meta, names.get(sid, ""), id_to_name)
        if gid in id_to_name:
            buckets[gid].append(sid)
        else:
            leftovers.append(sid)
    # merge
    out_groups = []
    for gid, gname, spells in kept:
        merged = sorted(set(spells) | set(buckets.get(gid, [])))
        out_groups.append((gid, gname, merged))
    if leftovers:
        out_groups.append(("sonstiges", "Sonstiges", sorted(set(leftovers))))
    elif sonst_spells and not leftovers and not any(g[0] == "sonstiges" for g in out_groups):
        # all reclassified — omit empty sonstiges
        pass
    else:
        # keep empty? omit
        pass
    written = set()
    for _, _, s in out_groups:
        written.update(s)
    missing = all_spells - written
    if missing:
        # put missing into sonstiges
        found = False
        for i, (gid, gname, spells) in enumerate(out_groups):
            if gid == "sonstiges":
                out_groups[i] = (gid, gname, sorted(set(spells) | missing))
                found = True
                break
        if not found:
            out_groups.append(("sonstiges", "Sonstiges", sorted(missing)))
    written = set()
    for _, _, s in out_groups:
        written.update(s)
    assert written == all_spells
    out = CRAFT / f"{prof_key}_complete_v3.lua"
    out.write_text(emit_lua(prof_key, out_groups), encoding="utf-8")
    sonst_after = 0
    for gid, gname, spells in out_groups:
        if gid == "sonstiges":
            sonst_after = len(spells)
    return {
        "profession": prof_key,
        "spells": len(all_spells),
        "sonstiges_before": sonst_before,
        "sonstiges_after": sonst_after,
        "out": out.name,
    }


def copy_v3(prof_key):
    groups, all_spells = parse_groups(CRAFT / PROF_FILES[prof_key])
    out = CRAFT / f"{prof_key}_complete_v3.lua"
    out.write_text(emit_lua(prof_key, groups), encoding="utf-8")
    sonst = 0
    for gid, gname, spells in groups:
        if gid == "sonstiges" or gname == "Sonstiges":
            sonst = len(spells)
    return {"profession": prof_key, "spells": len(all_spells), "sonstiges_before": sonst, "sonstiges_after": sonst, "out": out.name, "mode": "copy"}


def main():
    item_meta = load_item_meta()
    names = load_spell_names()
    pdb = load_pdb_and_creates()
    report = {"pdb_with_creates": len(pdb), "professions": []}
    report["professions"].append(rebuild_bs(item_meta, names, pdb))

    def alc_class(meta, name, ids):
        n = (name or "").lower()
        if any(k in n for k in ("flask", "fläsch", "flaesch")) and "flaeschchen" in ids:
            return "flaeschchen"
        if "mana" in n and "manatraenke" in ids:
            return "manatraenke"
        if any(k in n for k in ("heal", "heil", "rejuven")) and "heiltraenke" in ids:
            return "heiltraenke"
        if any(k in n for k in ("resist", "protection", "schutz")) and "schutztraenke" in ids:
            return "schutztraenke"
        if any(k in n for k in ("elixir", "elixier")) and "elixiere" in ids:
            return "elixiere"
        if any(k in n for k in ("oil", "öl", "oel", "transmute", "transmut")) and ("oele_und_sonstiges" in ids or "oele" in ids):
            return "oele_und_sonstiges" if "oele_und_sonstiges" in ids else "sonstiges"
        if any(k in n for k in ("potion", "trank")) and "nutztraenke" in ids:
            return "nutztraenke"
        return "sonstiges"

    def cook_class(meta, name, ids):
        n = (name or "").lower()
        if any(k in n for k in ("bread", "brot", "cake", "muffin", "pie")) and "backwaren" in ids:
            return "backwaren"
        if any(k in n for k in ("fish", "fisch", "clam", "crab")) and "fischgerichte" in ids:
            return "fischgerichte"
        if any(k in n for k in ("feast", "festmahl")) and "festmahle" in ids:
            return "festmahle"
        if any(k in n for k in ("meat", "fleisch", "steak", "ribs", "wolf", "boar", "bear", "raptor", "kodo")) and "fleischgerichte" in ids:
            return "fleischgerichte"
        return "sonstiges"

    def fa_class(meta, name, ids):
        n = (name or "").lower()
        if "bandage" in n or "verband" in n:
            return "verbaende" if "verbaende" in ids else "sonstiges"
        if "venom" in n or "gegengift" in n or "serum" in n:
            return "gegengifte" if "gegengifte" in ids else "sonstiges"
        return "sonstiges"

    def armor_class(meta, name, ids):
        class_id, subclass, inv = meta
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
                "cloak": "ruestung_umhang",
            }
            if slot in mapping and mapping[slot] in ids:
                return mapping[slot]
        return classify_armor_name(name, "ruestung_umhang" in ids)

    report["professions"].append(rebuild_reclass_sonstiges_only("Alchemy", alc_class, item_meta, names, pdb))
    report["professions"].append(rebuild_reclass_sonstiges_only("Cooking", cook_class, item_meta, names, pdb))
    report["professions"].append(
        rebuild_reclass_sonstiges_only(
            "FirstAid",
            fa_class,
            item_meta,
            names,
            pdb,
            ensure_groups=[("verbaende", "Verbände"), ("gegengifte", "Gegengifte")],
        )
    )
    report["professions"].append(rebuild_reclass_sonstiges_only("Leatherworking", armor_class, item_meta, names, pdb))
    report["professions"].append(rebuild_reclass_sonstiges_only("Tailoring", armor_class, item_meta, names, pdb))
    for key in ("Enchanting", "Engineering", "Mining", "Herbalism", "Fishing", "Skinning", "RoguePoisons"):
        report["professions"].append(copy_v3(key))
    OUT_DOC.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")
    print(json.dumps(report, indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()
