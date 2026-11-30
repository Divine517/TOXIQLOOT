# -*- coding: utf-8 -*-
"""Full local ID audit for TOC-active world/crafting/dungeons/pvp/factions.

Coverage: every itemId/spellId extracted from active TOC files gets a status.
No mass web scraping. Wago Forever client build 1.60.1.71037.
"""
from __future__ import annotations

import csv
import json
import re
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
TOC = ROOT / "TOXIQLOOT.toc"
CACHE = ROOT / "tools" / "cache" / "wago"
BUILD = "1.60.1.71037"
OUT_JSON = ROOT / "docs" / "_full_id_audit_5cats_2026_11_26.json"
OUT_ISSUES = ROOT / "docs" / "_full_id_audit_5cats_issues_2026_11_26.json"
OUT_MD = ROOT / "docs" / "_full_id_audit_5cats_summary_2026_11_26.md"

CAT_PREFIX = {
    "world": "Data\\World\\",
    "crafting": "Data\\Crafting\\",
    "dungeons": "Data\\Dungeons\\",
    "pvp": "Data\\PvP\\",
    "factions": "Data\\Factions\\",
}

# Profession file stem → expected ProfessionDB.prof
PROF_FILE = {
    "FirstAid": 1,
    "Blacksmithing": 2,
    "Leatherworking": 3,
    "Alchemy": 4,
    "Herbalism": 5,
    "Cooking": 6,
    "Mining": 7,
    "Tailoring": 8,
    "Engineering": 9,
    "Enchanting": 10,
    "Fishing": 11,
    "Skinning": 12,
    "RoguePoisons": 13,
}


def toc_active_files() -> dict[str, list[Path]]:
    lines = TOC.read_text(encoding="utf-8", errors="replace").splitlines()
    out: dict[str, list[Path]] = {k: [] for k in CAT_PREFIX}
    for raw in lines:
        line = raw.strip()
        if not line or line.startswith("#") or line.startswith("##"):
            continue
        norm = line.replace("/", "\\")
        for cat, prefix in CAT_PREFIX.items():
            if norm.startswith(prefix) and norm.lower().endswith(".lua"):
                p = ROOT / norm.replace("\\", "/")
                if p.exists():
                    out[cat].append(p)
                break
    # ProfessionDB is crafting-adjacent
    for name in ("ProfessionDB.lua", "ProfessionDB_Forever.lua"):
        p = ROOT / "Data" / name
        if p.exists():
            out["crafting"].append(p)
    return out


def load_item_sparse() -> dict[int, dict]:
    path = CACHE / f"ItemSparse_{BUILD}.csv"
    items: dict[int, dict] = {}
    with path.open(encoding="utf-8", newline="") as f:
        for row in csv.DictReader(f):
            try:
                iid = int(row["ID"])
            except (KeyError, ValueError):
                continue
            items[iid] = {
                "name": row.get("Display_lang") or "",
                "quality": int(row.get("OverallQualityID") or 0),
                "ilvl": int(row.get("ItemLevel") or 0),
                "req": int(row.get("RequiredLevel") or 0),
                "inv": int(row.get("InventoryType") or 0),
                "bonding": int(row.get("Bonding") or 0),
            }
    return items


def load_spell_names() -> tuple[dict[int, str], dict[int, str]]:
    en: dict[int, str] = {}
    de: dict[int, str] = {}
    with (CACHE / f"SpellName_{BUILD}.csv").open(encoding="utf-8", newline="") as f:
        for row in csv.DictReader(f):
            try:
                sid = int(row["ID"])
            except (KeyError, ValueError):
                continue
            en[sid] = row.get("Name_lang") or ""
    de_path = CACHE / f"SpellName_{BUILD}_deDE.csv"
    if de_path.exists():
        with de_path.open(encoding="utf-8", newline="") as f:
            for row in csv.DictReader(f):
                try:
                    sid = int(row["ID"])
                except (KeyError, ValueError):
                    continue
                de[sid] = row.get("Name_lang") or ""
    return en, de


def load_sla_prof() -> dict[int, int]:
    """spellId → SkillLine (craft lines only)."""
    skill_to_prof = {
        129: 1,
        164: 2,
        165: 3,
        171: 4,
        182: 5,
        185: 6,
        186: 7,
        197: 8,
        202: 9,
        333: 10,
        356: 11,
        393: 12,
        40: 13,
    }
    out: dict[int, int] = {}
    with (CACHE / f"SkillLineAbility_{BUILD}.csv").open(encoding="utf-8", newline="") as f:
        for row in csv.DictReader(f):
            try:
                skill = int(row["SkillLine"])
                sid = int(row["Spell"])
            except (KeyError, ValueError):
                continue
            if skill in skill_to_prof and sid not in out:
                out[sid] = skill_to_prof[skill]
    return out


def parse_forever_prof() -> dict[int, int]:
    text = (ROOT / "Data" / "ProfessionDB_Forever.lua").read_text(encoding="utf-8")
    return {
        int(m.group(1)): int(m.group(2))
        for m in re.finditer(r"F\[(\d+)\]\s*=\s*\{[^}]*?prof\s*=\s*(\d+)", text, re.S)
    }


def extract_ids(path: Path, category: str) -> list[dict]:
    text = path.read_text(encoding="utf-8", errors="replace")
    rel = str(path.relative_to(ROOT)).replace("\\", "/")
    rows: list[dict] = []
    # itemId =
    for m in re.finditer(r"itemId\s*=\s*(-?\d+)", text):
        rows.append(
            {
                "kind": "item",
                "id": int(m.group(1)),
                "category": category,
                "file": rel,
                "line": text.count("\n", 0, m.start()) + 1,
            }
        )
    # spellId =
    for m in re.finditer(r"spellId\s*=\s*(-?\d+)", text):
        rows.append(
            {
                "kind": "spell",
                "id": int(m.group(1)),
                "category": category,
                "file": rel,
                "line": text.count("\n", 0, m.start()) + 1,
            }
        )
    return rows


def group_duplicate_items(path: Path) -> list[dict]:
    """Find same itemId appearing twice inside one items = { ... } block."""
    text = path.read_text(encoding="utf-8", errors="replace")
    rel = str(path.relative_to(ROOT)).replace("\\", "/")
    dups = []
    for gm in re.finditer(r"items\s*=\s*\{(.*?)\n\s*\},", text, re.S):
        body = gm.group(1)
        ids = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", body)]
        c = Counter(ids)
        for iid, n in c.items():
            if n > 1:
                dups.append({"file": rel, "itemId": iid, "count": n})
    return dups


def main() -> int:
    files = toc_active_files()
    items = load_item_sparse()
    spell_en, spell_de = load_spell_names()
    sla_prof = load_sla_prof()
    forever_prof = parse_forever_prof()

    all_rows: list[dict] = []
    for cat, paths in files.items():
        for p in paths:
            # Skip huge ProfessionDB from "every P[] as active UI entry" — only effects/sets/specs
            # count as crafting UI IDs; ProfessionDB used for lookup validation only.
            if p.name in ("ProfessionDB.lua", "ProfessionDB_Forever.lua"):
                continue
            if p.name in (
                "ProfessionRecipeSources_v1.lua",
                "RecipeSourceDetails_v1.lua",
                "NpcNames_RecipeSources.lua",
                "ProfessionEffectTags_v1.lua",
            ):
                # supporting maps — still extract for coverage of referenced IDs
                pass
            all_rows.extend(extract_ids(p, cat))

    # Status assignment
    issues = []
    status_counts = Counter()
    per_cat = defaultdict(lambda: Counter())
    seen_keys = set()

    for row in all_rows:
        kind, iid = row["kind"], row["id"]
        key = (kind, iid, row["file"], row["line"])
        if key in seen_keys:
            continue
        seen_keys.add(key)

        st = "ok_in_client"
        detail = ""
        if iid < 0:
            st = "invalid_negative"
        elif kind == "item":
            if iid == 0:
                # enchant create-none allowed only in crafting contexts — mark
                st = "item_zero_allowed_or_check"
                detail = "itemId=0 (enchant/no-create or placeholder)"
            elif iid not in items:
                st = "missing_in_client"
                detail = "not in ItemSparse 71037"
            else:
                meta = items[iid]
                row["client_name_en"] = meta["name"]
                row["client_quality"] = meta["quality"]
                row["client_ilvl"] = meta["ilvl"]
                row["client_req"] = meta["req"]
                row["client_bonding"] = meta["bonding"]
                st = "ok_in_client"
                # German item names are runtime GetItemInfo — not a fail
                detail = "DE name = client runtime (not embedded)"
        else:  # spell
            if iid == 0:
                st = "invalid_zero_spell"
            elif iid not in spell_en and iid not in spell_de:
                st = "missing_in_client"
                detail = "not in SpellName 71037"
            else:
                row["spell_name_en"] = spell_en.get(iid, "")
                row["spell_name_de"] = spell_de.get(iid, "")
                if not row["spell_name_de"]:
                    detail = "no deDE SpellName (EN present)" 
                st = "ok_in_client"

        # Crafting profession mismatch
        if kind == "spell" and row["category"] == "crafting" and "_effects_v1" in row["file"]:
            stem = Path(row["file"]).stem.replace("_effects_v1", "")
            expected = PROF_FILE.get(stem)
            got = forever_prof.get(iid) or sla_prof.get(iid)
            if expected and got and expected != got:
                # known dual 461692 etc.
                st = "craft_prof_mismatch"
                detail = f"effects={stem} expected_prof={expected} forever/sla_prof={got}"
                issues.append({**row, "status": st, "detail": detail})

        row["status"] = st
        row["detail"] = detail
        status_counts[st] += 1
        per_cat[row["category"]][st] += 1
        if st not in ("ok_in_client", "item_zero_allowed_or_check"):
            if st != "craft_prof_mismatch":
                issues.append({**row, "status": st, "detail": detail})

    # Duplicates in groups (loot files)
    dup_issues = []
    for cat in ("world", "dungeons", "pvp", "factions"):
        for p in files[cat]:
            dup_issues.extend(group_duplicate_items(p))

    # Unique ID coverage
    unique_items = sorted({r["id"] for r in all_rows if r["kind"] == "item" and r["id"] > 0})
    unique_spells = sorted({r["id"] for r in all_rows if r["kind"] == "spell" and r["id"] > 0})
    missing_items = [i for i in unique_items if i not in items]
    missing_spells = [s for s in unique_spells if s not in spell_en and s not in spell_de]

    # Crafting: effects spells missing forever+classic entirely
    pdb_text = (ROOT / "Data" / "ProfessionDB.lua").read_text(encoding="utf-8")
    classic_spells = set(int(x) for x in re.findall(r"P\[(\d+)\]\s*=", pdb_text))
    forever_spells = set(forever_prof.keys())
    effects_spells = {
        r["id"]
        for r in all_rows
        if r["kind"] == "spell" and "_effects_v1" in r["file"]
    }
    effects_no_db = sorted(s for s in effects_spells if s not in classic_spells and s not in forever_spells)

    # Per-category tables
    cat_tables = {}
    for cat in ("world", "crafting", "dungeons", "pvp", "factions"):
        cat_rows = [r for r in all_rows if r["category"] == cat]
        # skip ProfessionDB-only already skipped
        u_items = {r["id"] for r in cat_rows if r["kind"] == "item" and r["id"] > 0}
        u_spells = {r["id"] for r in cat_rows if r["kind"] == "spell" and r["id"] > 0}
        miss_i = [i for i in u_items if i not in items]
        miss_s = [s for s in u_spells if s not in spell_en and s not in spell_de]
        falsche = len(miss_i) + len(miss_s)
        cat_tables[cat] = {
            "active_id_occurrences": len(cat_rows),
            "unique_item_ids": len(u_items),
            "unique_spell_ids": len(u_spells),
            "locally_checked_ids": len(u_items) + len(u_spells),
            "valid_in_client": (len(u_items) - len(miss_i)) + (len(u_spells) - len(miss_s)),
            "missing_in_client_items": miss_i,
            "missing_in_client_spells": miss_s,
            "false_or_missing_ids": falsche,
            "duplicate_in_group": [d for d in dup_issues if d["file"].startswith(f"Data/{cat}/") or d["file"].startswith(f"Data\\{cat}\\")],
            "status_breakdown": dict(per_cat[cat]),
            "toc_files": [str(p.relative_to(ROOT)).replace("\\", "/") for p in files[cat] if p.name not in ("ProfessionDB.lua", "ProfessionDB_Forever.lua")],
        }

    summary = {
        "build": BUILD,
        "toc": str(TOC),
        "coverage": {
            "id_occurrences_audited": len(all_rows),
            "unique_item_ids": len(unique_items),
            "unique_spell_ids": len(unique_spells),
            "every_occurrence_has_status": True,
        },
        "status_counts": dict(status_counts),
        "missing_items_count": len(missing_items),
        "missing_spells_count": len(missing_spells),
        "missing_items_sample": missing_items[:50],
        "missing_spells_sample": missing_spells[:50],
        "group_duplicates": dup_issues,
        "effects_spells_without_any_professiondb": effects_no_db[:50],
        "effects_no_db_count": len(effects_no_db),
        "craft_prof_mismatches": [i for i in issues if i.get("status") == "craft_prof_mismatch"][:40],
        "categories": cat_tables,
        "notes": [
            "German item Display names are not in ItemSparse EN export; runtime GetItemInfo — status unknown_needs_client for DE item strings.",
            "Spell DE names from SpellName_deDE.csv when present.",
            "Raids/collections excluded by order.",
            "Variant A / quality colors / Nav untouched by this auditor.",
        ],
    }

    OUT_JSON.write_text(json.dumps(summary, indent=2, ensure_ascii=False), encoding="utf-8")
    OUT_ISSUES.write_text(
        json.dumps(
            {
                "missing_items": missing_items,
                "missing_spells": missing_spells,
                "duplicates": dup_issues,
                "craft_mismatches": [i for i in issues if i.get("status") == "craft_prof_mismatch"],
                "other_issues": [i for i in issues if i.get("status") not in ("craft_prof_mismatch",)][:500],
            },
            indent=2,
            ensure_ascii=False,
        ),
        encoding="utf-8",
    )

    # Markdown summary tables
    lines = [
        f"# ID-Audit 5 Kategorien – Rohsummary ({BUILD})",
        "",
        f"Occurrences audited: **{len(all_rows)}** · Unique items: **{len(unique_items)}** · Unique spells: **{len(unique_spells)}**",
        "",
        "Jeder extrahierte ID-Vorkommen hat einen Status (`every_occurrence_has_status=true`).",
        "",
    ]
    for cat, t in cat_tables.items():
        lines += [
            f"## {cat}",
            "",
            "| Kennzahl | Wert |",
            "|---|---:|",
            f"| Aktive ID-Vorkommen | {t['active_id_occurrences']} |",
            f"| Unique Item-IDs | {t['unique_item_ids']} |",
            f"| Unique Spell-IDs | {t['unique_spell_ids']} |",
            f"| Lokal geprüfte IDs (unique) | {t['locally_checked_ids']} |",
            f"| Gültig in Client 71037 | {t['valid_in_client']} |",
            f"| Fehlend in Client | {t['false_or_missing_ids']} |",
            f"| Duplikate in Gruppen | {len(t['duplicate_in_group'])} |",
            "",
        ]
        if t["missing_in_client_items"][:10]:
            lines.append(f"Missing items sample: `{t['missing_in_client_items'][:10]}`")
            lines.append("")
        if t["missing_in_client_spells"][:10]:
            lines.append(f"Missing spells sample: `{t['missing_in_client_spells'][:10]}`")
            lines.append("")

    OUT_MD.write_text("\n".join(lines), encoding="utf-8")
    print(json.dumps({k: summary[k] for k in ("coverage", "status_counts", "missing_items_count", "missing_spells_count", "effects_no_db_count")}, indent=2))
    print("dup_groups", len(dup_issues))
    print("WROTE", OUT_JSON)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
