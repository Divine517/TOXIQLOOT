"""Rebuild Data/Crafting/*_effects_v1.lua (TOC names kept) – v2.

Changes vs rebuild_professions_spyglass_effects_v1_2026_11_22.py:
  - Exactly one profession per spellId. Spyglass recipe skillLine wins; otherwise the
    Wago SkillLineAbility (1.60.1.71037) SkillLine. Fixes e.g. the 6 LW mail recipes that
    v1 also left in Blacksmithing "Wirkung unbekannt".
  - Spells missing from Spyglass are categorised by their SkillLineAbility
    TradeSkillCategoryID (the same Wago column Spyglass generates its categories from).
    Category names come from Spyglass, else from Wago TradeSkillCategory (enUS + deDE).
    No category is invented.
  - Spyglass NYI/PH spells already listed by TOXIQLOOT stay visible under their own
    "NYI / Platzhalter" group instead of the residual group.
  - Residual "Wirkung unbekannt" only for spells with no category anywhere
    (SLA TradeSkillCategoryID 0 or no SLA row).
  - German labels: builder table → Services/ProfessionGroupLabels_deDE.lua →
    Data/CraftingGroupLabels_deDE.lua → Wago TradeSkillCategory deDE → English.
  - itemId / minSkill for non-Spyglass spells from Data/ProfessionDB_Forever.lua F[] rows.
  - Spyglass category order (UNCATEGORIZED / NYI last).
  - Does not rewrite ProfessionEffectTags_v1.lua.

QA: docs/_qa_profession_effects_rebuild_v2_2026_11_26.json
"""
from __future__ import annotations

import csv
import json
import re
from collections import defaultdict
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
SG_RECIPES = (
    ROOT / "tools" / "_external_data_2026-11-22" / "WoW-Spyglass" / "Spyglass"
    / "db" / "generated" / "recipes"
)
WAGO = ROOT / "tools" / "cache" / "wago"
BUILD = "1.60.1.71037"
OUT_DIR = ROOT / "Data" / "Crafting"
OUT_JSON = ROOT / "docs" / "_qa_profession_effects_rebuild_v2_2026_11_26.json"
FOREVER_DB = ROOT / "Data" / "ProfessionDB_Forever.lua"
LABELS_SERVICE = ROOT / "Services" / "ProfessionGroupLabels_deDE.lua"
LABELS_DATA = ROOT / "Data" / "CraftingGroupLabels_deDE.lua"
# Copy of the v1 effects files taken before the first v2 run (before/after QA + no-loss universe).
BEFORE_DIR = ROOT / "tools" / "_snapshot_effects_v1_before_2026_11_26"

# Spyglass file stem → (TOXIQLOOT entry id, German name, SkillLine)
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
SKILL_TO_TOX = {v[2]: v[0] for v in PROF_MAP.values()}
TOX_TO_SKILL = {v[0]: v[2] for v in PROF_MAP.values()}

RESIDUAL_ID = "unbekannt_wirkung"
RESIDUAL_NAME = "Wirkung unbekannt"
NYI_ID = "nyi_platzhalter"
NYI_NAME = "NYI / Platzhalter"

# Builder-owned German labels (v1 table + Wago-only category names).
DE_LABEL = {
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
    # Wago TradeSkillCategory names not exported by Spyglass (client deDE is all caps)
    "SEASON OF DISCOVERY": "Saison der Entdeckungen",
    "Embroideries": "Bestickungen",
    "Crossbows": "Armbrüste",
    "Arrows": "Pfeile",
    "Poultices": "Umschläge",
}


def slug(en: str) -> str:
    s = re.sub(r"[^a-z0-9]+", "_", en.lower()).strip("_")
    return s[:48] or "group"


def lua_str(s: str) -> str:
    return s.replace("\\", "\\\\").replace('"', '\\"')


def load_lua_label_map(path: Path) -> dict[str, str]:
    out = {}
    if not path.exists():
        return out
    for m in re.finditer(r'\["([^"]+)"\]\s*=\s*"([^"]+)"', path.read_text(encoding="utf-8")):
        out.setdefault(m.group(1), m.group(2))
    return out


def load_csv(name: str) -> list[dict]:
    with (WAGO / name).open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f))


def parse_spyglass(path: Path):
    text = path.read_text(encoding="utf-8")
    head = text.split("Data:AddRecipes")[0]
    cats = {}
    for m in re.finditer(
        r"\[(\d+)\]\s*=\s*\{\s*skillLineID\s*=\s*(\d+)\s*,\s*order\s*=\s*(\d+)\s*\}\s*,?\s*--\s*([^\n]+)",
        head,
    ):
        cats[int(m.group(1))] = {"skill": int(m.group(2)), "order": int(m.group(3)), "en": m.group(4).strip()}
    recipes = []
    body = text[len(head):]
    for line in body.splitlines():
        m = re.match(
            r"\s*\[(\d+)\]\s*=\s*\{\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*\d+\s*,\s*\d+\s*,\s*\d+\s*,\s*(\d+)",
            line,
        )
        if not m:
            continue
        recipes.append(
            {
                "spellId": int(m.group(1)),
                "skillLine": int(m.group(2)),
                "itemId": int(m.group(3)),
                "minSkill": int(m.group(5)),
                "categoryId": int(m.group(6)),
            }
        )
    return cats, recipes


def forever_rows() -> dict[int, dict]:
    out = {}
    text = FOREVER_DB.read_text(encoding="utf-8")
    for m in re.finditer(r"F\[(\d+)\]\s*=\s*\{\s*itemId\s*=\s*(\d+),\s*prof\s*=\s*(\d+),\s*minSkill\s*=\s*(\d+)", text):
        out[int(m.group(1))] = {"itemId": int(m.group(2)), "prof": int(m.group(3)), "minSkill": int(m.group(4))}
    return out


def current_effects() -> dict[str, list[dict]]:
    """prof → list of {gid, en, spells} from the pre-v2 snapshot (else the files on disk)."""
    out = {}
    src_dir = BEFORE_DIR if BEFORE_DIR.exists() else OUT_DIR
    for tox in TOX_TO_SKILL:
        p = src_dir / f"{tox}_effects_v1.lua"
        groups = []
        if p.exists():
            text = p.read_text(encoding="utf-8")
            for block in re.split(r"\n    \{\n", text)[1:]:
                gid = re.search(r'id = "([^"]+)"', block)
                en = re.search(r'effectLabelEn = "([^"]*)"', block)
                groups.append(
                    {
                        "id": gid.group(1) if gid else "?",
                        "en": en.group(1) if en else "",
                        "spells": [int(x) for x in re.findall(r"spellId = (\d+)", block)],
                    }
                )
        out[tox] = groups
    return out


def complete_v3_spells(tox: str) -> set[int]:
    p = OUT_DIR / f"{tox}_complete_v3.lua"
    if not p.exists():
        return set()
    return {int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", p.read_text(encoding="utf-8"))}


def is_catchall(gid: str, en: str) -> bool:
    return gid == RESIDUAL_ID or "UNCATEGORIZED" in en


def main() -> int:
    # --- sources -------------------------------------------------------------
    sg_cats: dict[int, dict] = {}
    sg_recipe: dict[int, dict] = {}
    for stem in PROF_MAP:
        path = SG_RECIPES / f"{stem}.lua"
        if not path.exists():
            continue
        cats, recipes = parse_spyglass(path)
        sg_cats.update(cats)
        for r in recipes:
            sg_recipe.setdefault(r["spellId"], r)

    tsc_en = {int(r["ID"]): r["Name_lang"] for r in load_csv(f"TradeSkillCategory_{BUILD}.csv")}
    tsc_de = {int(r["ID"]): r["Name_lang"] for r in load_csv(f"TradeSkillCategory_{BUILD}_deDE.csv")}
    sla: dict[int, list[tuple[int, int, int]]] = defaultdict(list)
    for r in load_csv(f"SkillLineAbility_{BUILD}.csv"):
        try:
            sla[int(r["Spell"])].append(
                (int(r["SkillLine"]), int(r["TradeSkillCategoryID"] or 0), int(r["MinSkillLineRank"] or 0))
            )
        except (KeyError, ValueError):
            continue
    spell_names = {int(r["ID"]) for r in load_csv(f"SpellName_{BUILD}.csv") if r.get("ID")}
    frows = forever_rows()

    labels_service = load_lua_label_map(LABELS_SERVICE)
    labels_data = load_lua_label_map(LABELS_DATA)

    def de_label(cid: int | None, en: str) -> tuple[str, str]:
        if "UNCATEGORIZED" in en:
            return "Unkategorisiert", "builder"
        if "NYI" in en:
            return NYI_NAME, "builder"
        for src, table in (("builder", DE_LABEL), ("ProfessionGroupLabels_deDE", labels_service),
                           ("CraftingGroupLabels_deDE", labels_data)):
            if en in table:
                return table[en], src
        if cid and tsc_de.get(cid):
            return tsc_de[cid], "wago_TradeSkillCategory_deDE"
        return en, "en_fallback"

    before = current_effects()
    before_where: dict[int, set[str]] = defaultdict(set)
    for tox, groups in before.items():
        for g in groups:
            for s in g["spells"]:
                before_where[s].add(tox)

    # Universe of spells TOXIQLOOT lists today (must not lose any).
    universe: set[int] = set(before_where)
    for tox in TOX_TO_SKILL:
        for s in complete_v3_spells(tox):
            universe.add(s)
            before_where[s].add(tox)

    # --- profession + category assignment -----------------------------------
    # spellId → rows (one per profession). Several rows only when Wago SkillLineAbility
    # itself lists the spell on several craft SkillLines (e.g. SoD dual LW/Tailoring recipes).
    assign: dict[int, list[dict]] = {}
    reassigned = []
    for s in sorted(universe | set(sg_recipe)):
        r = sg_recipe.get(s)
        held = sorted(before_where.get(s, set()))
        rows_s: list[dict] = []
        if r and r["skillLine"] in SKILL_TO_TOX:
            cid = r["categoryId"]
            en = sg_cats.get(cid, {}).get("en") or tsc_en.get(cid) or f"Category {cid}"
            if "NYI" in en and s not in universe:
                continue  # Spyglass placeholder that TOXIQLOOT never listed
            rows_s.append({"tox": SKILL_TO_TOX[r["skillLine"]], "cid": cid, "en": en, "itemId": r["itemId"],
                           "minSkill": r["minSkill"], "via": "spyglass"})
            # Spyglass keeps one record per spell; Wago may list further craft SkillLines.
            seen_skill = {r["skillLine"]}
            for skill, sla_cid, sla_min in sla.get(s, []):
                if skill not in SKILL_TO_TOX or skill in seen_skill:
                    continue
                seen_skill.add(skill)
                en2 = (sg_cats.get(sla_cid, {}).get("en") or tsc_en.get(sla_cid)) if sla_cid else None
                rows_s.append({"tox": SKILL_TO_TOX[skill], "cid": sla_cid if en2 else None, "en": en2,
                               "itemId": r["itemId"], "minSkill": sla_min or r["minSkill"],
                               "via": "sla_extra_skillline"})
        else:
            fr = frows.get(s, {})
            craft = [x for x in sla.get(s, []) if x[0] in SKILL_TO_TOX]
            held_skills = {TOX_TO_SKILL[t] for t in held}
            picks = [x for x in craft if x[0] in held_skills] or craft
            seen_skill = set()
            for skill, cid, sla_min in picks:
                if skill in seen_skill:
                    continue
                seen_skill.add(skill)
                en = (sg_cats.get(cid, {}).get("en") or tsc_en.get(cid)) if cid else None
                rows_s.append({"tox": SKILL_TO_TOX[skill], "cid": cid if en else None, "en": en,
                               "itemId": fr.get("itemId", 0), "minSkill": fr.get("minSkill") or sla_min,
                               "via": "sla_category" if en else "sla_no_category"})
            if not rows_s and held:
                rows_s.append({"tox": held[0], "cid": None, "en": None, "itemId": fr.get("itemId", 0),
                               "minSkill": fr.get("minSkill", 0), "via": "no_sla"})
        if not rows_s:
            continue
        for row in rows_s:
            if s not in spell_names:
                row["noSpellName71037"] = True
        assign[s] = rows_s
        to = sorted(x["tox"] for x in rows_s)
        if held and held != to:
            reassigned.append({"spellId": s, "from": held, "to": to, "via": rows_s[0]["via"]})

    # --- emit ----------------------------------------------------------------
    report = {
        "builder": "rebuild_professions_spyglass_effects_v2_2026_11_26.py",
        "sources": {
            "spyglass": "db/generated/recipes (wago 1.60.1.70938)",
            "wago": f"SkillLineAbility / TradeSkillCategory (enUS+deDE) / SpellName {BUILD}",
            "items": "Data/ProfessionDB_Forever.lua F[] (non-Spyglass spells)",
        },
        "professions": {},
        "reassigned_profession": reassigned,
        "label_sources": defaultdict(int),
    }
    lost_total: list[int] = []
    for stem, (tox, de_name, skill) in PROF_MAP.items():
        rows = {s: a for s, lst in assign.items() for a in lst if a["tox"] == tox}
        by_group: dict[str, dict] = {}
        for s, a in rows.items():
            if a["en"] is None:
                key = RESIDUAL_ID
                g = by_group.setdefault(key, {"id": RESIDUAL_ID, "name": RESIDUAL_NAME, "en": "Unknown",
                                              "cid": None, "sort": (3, 0), "items": []})
            elif "NYI" in a["en"]:
                key = NYI_ID
                g = by_group.setdefault(key, {"id": NYI_ID, "name": NYI_NAME, "en": a["en"], "cid": a["cid"],
                                              "sort": (2, 1), "items": []})
            else:
                key = f"c{a['cid']}"
                if key not in by_group:
                    name, src = de_label(a["cid"], a["en"])
                    report["label_sources"][src] += 1
                    meta = sg_cats.get(a["cid"])
                    if "UNCATEGORIZED" in a["en"]:
                        sort = (2, 0)
                    elif meta:
                        sort = (0, meta["order"])
                    else:
                        sort = (1, a["cid"])
                    by_group[key] = {"id": slug(a["en"]), "name": name, "en": a["en"], "cid": a["cid"],
                                     "sort": sort, "items": [], "wagoOnly": meta is None}
                g = by_group[key]
            g["items"].append({"spellId": s, **a})

        groups = sorted(by_group.values(), key=lambda g: g["sort"])
        seen_ids: dict[str, int] = {}
        for g in groups:
            if g["id"] in seen_ids:
                g["id"] = f"{g['id']}_{g['cid']}"
            seen_ids[g["id"]] = 1
            g["items"].sort(key=lambda it: (it["minSkill"] or 0, it["spellId"]))

        lines = [
            f"--[[ TOXIQLOOT {de_name} – Forever SkillLine categories (v2 rebuild, 2026-11-26).",
            "  Spyglass db/generated/recipes (MIT, wago 1.60.1.70938) + Wago SkillLineAbility/",
            f"  TradeSkillCategory {BUILD} for spells Spyglass does not export.",
            "  tools/rebuild_professions_spyglass_effects_v2_2026_11_26.py",
            "  One profession per spellId (Spyglass/SkillLineAbility SkillLine).",
            "  Multi-stat tags: ProfessionEffectTags_v1.lua",
            "]]",
            "",
            "local R = TOXIQLOOT.Registry",
            "R:Add({",
            f'  id = "{tox}",',
            '  category = "crafting",',
            f'  name = "{de_name}",',
            '  status = "confirmed",',
            '  source = "Spyglass Forever SkillLine categories + Wago SkillLineAbility/TradeSkillCategory",',
            "  groups = {",
        ]
        for g in groups:
            lines.append("    {")
            lines.append(f'      id = "{g["id"]}",')
            lines.append(f'      name = "{lua_str(g["name"])}",')
            lines.append('      status = "confirmed",')
            if g["cid"] is not None:
                lines.append(f"      spyglassCategoryId = {g['cid']},")
                lines.append(f'      effectLabelEn = "{lua_str(g["en"])}",')
                if g.get("wagoOnly"):
                    lines.append('      categorySource = "wago:TradeSkillCategory",')
            else:
                lines.append('      effectLabelEn = "Unknown",')
            lines.append("      items = {")
            for it in g["items"]:
                extra = ""
                if it.get("itemId"):
                    extra += f", itemId = {it['itemId']}"
                if it.get("minSkill"):
                    extra += f", minSkill = {it['minSkill']}"
                if it.get("cid"):
                    extra += f", effectCategoryId = {it['cid']}"
                lines.append(f'        {{ spellId = {it["spellId"]}, status = "confirmed"{extra} }},')
            lines.append("      },")
            lines.append("    },")
        lines += ["  },", "})", ""]
        out = OUT_DIR / f"{tox}_effects_v1.lua"
        out.write_text("\n".join(lines), encoding="utf-8")

        before_groups = before.get(tox, [])
        before_spells = {s for g in before_groups for s in g["spells"]}
        after_spells = set(rows)
        moved_out = sorted(s for s in before_spells - after_spells if s in assign)
        lost = sorted(s for s in before_spells - after_spells if s not in assign)
        lost_total += lost
        report["professions"][tox] = {
            "file": out.name,
            "groups_before": len(before_groups),
            "groups_after": len(groups),
            "spells_before": len(before_spells),
            "spells_after": len(after_spells),
            "catchall_before": {g["id"]: len(g["spells"]) for g in before_groups if is_catchall(g["id"], g["en"])},
            "catchall_after": {g["id"]: len(g["items"]) for g in groups if is_catchall(g["id"], g["en"])},
            "nyi_after": sum(len(g["items"]) for g in groups if g["id"] == NYI_ID),
            "wago_only_groups": [
                {"id": g["id"], "cid": g["cid"], "en": g["en"], "de": g["name"], "n": len(g["items"])}
                for g in groups if g.get("wagoOnly")
            ],
            "moved_to_other_profession": moved_out,
            "lost": lost,
            "no_spellname_71037": sorted(s for s in after_spells if rows[s].get("noSpellName71037")),
        }

    report["label_sources"] = dict(report["label_sources"])
    report["universe_before"] = len(universe)
    report["spells_after"] = len(assign)
    report["lost_total"] = lost_total
    OUT_JSON.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")

    for tox, v in report["professions"].items():
        print(
            f"{tox:15s} spells {v['spells_before']:4d}->{v['spells_after']:4d} "
            f"groups {v['groups_before']:2d}->{v['groups_after']:2d} "
            f"catchall {sum(v['catchall_before'].values()):3d}->{sum(v['catchall_after'].values()):3d} "
            f"nyi={v['nyi_after']} lost={len(v['lost'])}"
        )
    print(f"universe={len(universe)} after={len(assign)} reassigned={len(reassigned)} lost={len(lost_total)}")
    return 1 if lost_total else 0


if __name__ == "__main__":
    raise SystemExit(main())
