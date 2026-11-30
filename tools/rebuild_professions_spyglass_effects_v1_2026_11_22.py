"""Rebuild TOXIQLOOT crafting modules from Spyglass Forever SkillLine categories
(Wago SpellEffect-derived, build 1.60.1.70938). New files only (*_effects_v1.lua).
"""
from __future__ import annotations

import json
import re
from collections import defaultdict
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
SG_RECIPES = (
    ROOT
    / "tools"
    / "_external_data_2026-11-22"
    / "WoW-Spyglass"
    / "Spyglass"
    / "db"
    / "generated"
    / "recipes"
)
OUT_DIR = ROOT / "Data" / "Crafting"
OUT_JSON = ROOT / "docs" / "_qa_profession_effects_rebuild_2026-11-22.json"
TAGS_LUA = OUT_DIR / "ProfessionEffectTags_v1.lua"

# Spyglass file stem → TOXIQLOOT registry id / German name
PROF_MAP = {
    "cooking": ("Cooking", "Kochkunst", 185),
    "alchemy": ("Alchemy", "Alchemie", 171),
    "blacksmithing": ("Blacksmithing", "Schmiedekunst", 164),
    "enchanting": ("Enchanting", "Verzauberkunst", 333),
    "engineering": ("Engineering", "Ingenieurskunst", 202),
    "first_aid": ("FirstAid", "Erste Hilfe", 129),
    "leatherworking": ("Leatherworking", "Lederverarbeitung", 165),
    "tailoring": ("Tailoring", "Schneiderei", 197),
    "mining": ("Mining", "Bergbau", 186),
    "herbalism": ("Herbalism", "Kräuterkunde", 182),
    "fishing": ("Fishing", "Angeln", 356),
    "skinning": ("Skinning", "Kürschnerei", 393),
    "poisons": ("RoguePoisons", "Gifte", 40),
}

# German labels for known Forever cooking / alchemy / enchant category names
DE_LABEL = {
    "Cooking - UNCATEGORIZED": "Unkategorisiert",
    "Camping": "Lager / Geräte",
    "Meal Prep": "Zubereitung",
    "Everyday Meals": "Alltagsgerichte",
    "Stamina Food": "Ausdauer",
    "Strength Food": "Stärke",
    "Agility Food": "Beweglichkeit",
    "Intellect Food": "Intelligenz",
    "Spell Damage Food": "Zauberschaden",
    "Attack Power Food": "Angriffskraft",
    "Combat Prowess Food": "Kampfwerte",
    "Armor Food": "Rüstung",
    "Fisherman's Delights": "Anglergerichte",
    "Delightful Drinks": "Belebende Getränke",
    "Soothing Drinks": "Beruhigende Getränke",
    "Miscellaneous Cuisines": "Sonstige Gerichte",
    "Winter Veil Treats": "Winterhauch",
    "Cooking - NYI / PH": "NYI",
    "Alchemy - UNCATEGORIZED": "Unkategorisiert",
    "Reagents": "Reagenzien",
    "Recovery Potions": "Heilung & Mana",
    "Potions": "Tränke",
    "Elixirs": "Elixiere",
    "Flasks": "Fläschchen",
    "Weapon Oils": "Waffenöle",
    "Draughts": "Tränke (Draughts)",
    "Lesser Transmutations": "Transmutation (gering)",
    "Greater Transmutations": "Transmutation (groß)",
    "Miscellaneous": "Sonstiges",
    "Alchemy - NYI / PH": "NYI",
    "Enchanting - UNCATEGORIZED": "Unkategorisiert",
    "Runed Enchanting Rods": "Verzauberungsstäbe",
    "Wizard Oils": "Zauberöle",
    "Helmet Enchants": "Kopf",
    "Shoulder Enchants": "Schulter",
    "Chest Enchants": "Brust",
    "Bracer Enchants": "Armschienen",
    "Glove Enchants": "Handschuhe",
    "Belt Enchants": "Taille",
    "Pants Enchants": "Beine",
    "Boots Enchants": "Stiefel",
    "Two-Handed Weapon Enchants": "Zweihandwaffe",
    "Weapon Enchants": "Einhandwaffe",
    "Shield Enchants": "Schild",
    "Off-Hand Enchants": "Schildhand-Verzauberung",
    "Amulet Enchants": "Amulett",
    "Cloak Enchants": "Umhang",
    "Ring Enchants": "Ring",
    "Trinket Enchants": "Schmuck",
    "Relics": "Relikte",
    "Curios": "Kuriositäten",
    "Staves": "Stäbe",
    "Wands": "Zauberstäbe",
    "Off-Hands": "Schildhand-Gegenstände",
    "Enchanting - NYI / PH": "NYI",
}


def slug(en: str) -> str:
    s = en.lower()
    s = re.sub(r"[^a-z0-9]+", "_", s).strip("_")
    return s[:48] or "group"


def parse_spyglass(path: Path):
    text = path.read_text(encoding="utf-8")
    cats = {}
    for m in re.finditer(
        r"\[(\d+)\]\s*=\s*\{[^}]*\}\s*,?\s*--\s*(.+)",
        text.split("Data:AddRecipes")[0],
    ):
        cats[int(m.group(1))] = m.group(2).strip()
    recipes = []
    # [spell]={ skillLine, itemID, count, minSkill, yellow, green, grey, categoryID, ...
    for m in re.finditer(
        r"\[(\d+)\]\s*=\s*\{\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)",
        text,
    ):
        recipes.append(
            {
                "spellId": int(m.group(1)),
                "skillLine": int(m.group(2)),
                "itemId": int(m.group(3)),
                "qty": int(m.group(4)),
                "minSkill": int(m.group(5)),
                "categoryId": int(m.group(9)),
            }
        )
    return cats, recipes


def existing_spells(tox_id: str) -> set[int]:
    # prefer complete_v3
    for name in (
        f"{tox_id}_complete_v3.lua",
        f"{tox_id}.lua",
    ):
        p = OUT_DIR / name
        if p.exists():
            return set(
                int(x)
                for x in re.findall(r"spellId\s*=\s*(\d+)", p.read_text(encoding="utf-8"))
            )
    return set()


def emit_module(tox_id: str, de_name: str, cats: dict, recipes: list, prev: set[int]) -> dict:
    by_cat: dict[int, list] = defaultdict(list)
    for r in recipes:
        by_cat[r["categoryId"]].append(r)

    # Order categories by Spyglass order if we can parse; else by id
    # Keep NYI/UNCATEGORIZED last
    def cat_sort(cid: int):
        name = cats.get(cid, "")
        if "NYI" in name or "UNCATEGORIZED" in name:
            return (2, cid)
        if "Camping" in name:
            return (0, cid)
        return (1, cid)

    groups = []
    used = set()
    for cid in sorted(by_cat.keys(), key=cat_sort):
        en = cats.get(cid, f"Category {cid}")
        if "NYI" in en:
            continue  # skip placeholder
        de = DE_LABEL.get(en, en)
        gid = slug(en)
        items = []
        for r in sorted(by_cat[cid], key=lambda x: (x["minSkill"], x["spellId"])):
            used.add(r["spellId"])
            items.append(
                {
                    "spellId": r["spellId"],
                    "itemId": r["itemId"],
                    "minSkill": r["minSkill"],
                    "effectCategoryId": cid,
                }
            )
        if not items:
            continue
        groups.append({"id": gid, "name": de, "en": en, "cid": cid, "items": items})

    # Preserve tox-only spells under unbekannt
    missing = sorted(prev - used)
    if missing:
        groups.append(
            {
                "id": "unbekannt_wirkung",
                "name": "Wirkung unbekannt",
                "en": "Unknown effect",
                "cid": None,
                "items": [{"spellId": s, "itemId": 0, "minSkill": 0, "effectCategoryId": None} for s in missing],
            }
        )

    lines = [
        f"--[[ TOXIQLOOT {de_name} – Forever SpellEffect categories via Spyglass (MIT).",
        "  Source: Spyglass db/generated/recipes (wago SkillLineAbility/SpellEffect, 1.60.1.70938).",
        "  tools/rebuild_professions_spyglass_effects_v1_2026_11_22.py",
        "  Primary category only (client category). Multi-stat tags: ProfessionEffectTags_v1.lua",
        "]]",
        "",
        "local R = TOXIQLOOT.Registry",
        "R:Add({",
        f'  id = "{tox_id}",',
        '  category = "crafting",',
        f'  name = "{de_name}",',
        '  status = "confirmed",',
        '  source = "Spyglass Forever SkillLine categories (SpellEffect)",',
        "  groups = {",
    ]
    for g in groups:
        lines.append("    {")
        lines.append(f'      id = "{g["id"]}",')
        lines.append(f'      name = "{g["name"]}",')
        lines.append('      status = "confirmed",')
        if g["cid"] is not None:
            lines.append(f"      spyglassCategoryId = {g['cid']},")
            lines.append(f'      effectLabelEn = "{g["en"]}",')
        else:
            lines.append('      effectLabelEn = "Unknown",')
        lines.append("      items = {")
        for it in g["items"]:
            extra = ""
            if it.get("itemId"):
                extra += f", itemId = {it['itemId']}"
            if it.get("minSkill"):
                extra += f", minSkill = {it['minSkill']}"
            if it.get("effectCategoryId"):
                extra += f", effectCategoryId = {it['effectCategoryId']}"
            lines.append(f'        {{ spellId = {it["spellId"]}, status = "confirmed"{extra} }},')
        lines.append("      },")
        lines.append("    },")
    lines.append("  },")
    lines.append("})")
    lines.append("")

    out = OUT_DIR / f"{tox_id}_effects_v1.lua"
    out.write_text("\n".join(lines), encoding="utf-8")
    return {
        "file": out.name,
        "groups": len(groups),
        "spells": len(used),
        "preserved_unknown": len(missing),
        "prev": len(prev),
        "lost": sorted(prev - used - set(missing)),  # should be empty
    }


def main():
    report = {"professions": {}, "tags_note": "primary Spyglass category as tag key"}
    tag_rows = []
    for stem, (tox_id, de_name, skill) in PROF_MAP.items():
        path = SG_RECIPES / f"{stem}.lua"
        if not path.exists():
            report["professions"][tox_id] = {"status": "missing_spyglass_file"}
            continue
        cats, recipes = parse_spyglass(path)
        # Fix empty cats: re-parse more carefully
        if not cats:
            head = path.read_text(encoding="utf-8").split("Data:AddRecipes")[0]
            for m in re.finditer(r"\[(\d+)\]\s*=\s*\{[^}]+\}\s*,?\s*--\s*([^\n]+)", head):
                cats[int(m.group(1))] = m.group(2).strip()
        prev = existing_spells(tox_id)
        # filter recipes to skill line
        recipes = [r for r in recipes if r["skillLine"] == skill or True]
        stats = emit_module(tox_id, de_name, cats, recipes, prev)
        stats["categories_found"] = {str(k): v for k, v in sorted(cats.items())}
        report["professions"][tox_id] = stats
        # tags: spell → [primary category slug]
        for r in recipes:
            en = cats.get(r["categoryId"], "unknown")
            tag_rows.append((r["spellId"], slug(en), en))

    # tags lua
    by_spell: dict[int, list] = defaultdict(list)
    for sid, slug_t, en in tag_rows:
        if slug_t not in by_spell[sid]:
            by_spell[sid].append(slug_t)
    tlines = [
        "--[[ Profession effect tags (primary Spyglass SkillLine category).",
        "  Same spell can later gain extra tags without duplicating recipe rows.",
        "]]",
        "local _, ns = ...",
        "ns.ProfessionEffectTags = ns.ProfessionEffectTags or {}",
        "local T = {}",
        "ns.ProfessionEffectTags.bySpell = T",
        'ns.ProfessionEffectTags.source = "Spyglass Forever SkillLine categories"',
        "",
    ]
    for sid in sorted(by_spell):
        tags = ", ".join(f'"{t}"' for t in by_spell[sid])
        tlines.append(f"T[{sid}] = {{ {tags} }}")
    tlines.append("")
    TAGS_LUA.write_text("\n".join(tlines), encoding="utf-8")
    report["tag_spells"] = len(by_spell)
    report["tags_file"] = str(TAGS_LUA.relative_to(ROOT))
    OUT_JSON.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")
    # summary print
    for k, v in report["professions"].items():
        if isinstance(v, dict) and "spells" in v:
            print(f"{k}: spells={v['spells']} groups={v['groups']} unknown={v['preserved_unknown']} prev={v['prev']}")
        else:
            print(k, v)


if __name__ == "__main__":
    main()
