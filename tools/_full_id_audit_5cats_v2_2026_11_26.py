# -*- coding: utf-8 -*-
"""Full local ID audit v2 – Item table (existence) + ItemSparse (meta when present).

TOC-active: world, crafting (effects/sets/specs/support), dungeons, pvp, factions.
Build 1.60.1.71037. 100% of extracted IDs get a status.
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
OUT_JSON = ROOT / "docs" / "_full_id_audit_5cats_v2_2026_11_26.json"
OUT_ISSUES = ROOT / "docs" / "_full_id_audit_5cats_v2_issues_2026_11_26.json"
OUT_MD = ROOT / "docs" / "_full_id_audit_5cats_v2_summary_2026_11_26.md"

CAT_PREFIX = {
    "world": "Data\\World\\",
    "crafting": "Data\\Crafting\\",
    "dungeons": "Data\\Dungeons\\",
    "pvp": "Data\\PvP\\",
    "factions": "Data\\Factions\\",
}

SKIP_CRAFT_SUPPORT_ONLY = set()  # include all crafting TOC files except ProfessionDB bodies as UI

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

ARMOR_SUB = {0: "cloth", 1: "leather", 2: "mail", 3: "plate"}


def toc_files() -> dict[str, list[Path]]:
    out = {k: [] for k in CAT_PREFIX}
    for raw in TOC.read_text(encoding="utf-8", errors="replace").splitlines():
        line = raw.strip()
        if not line or line.startswith("#"):
            continue
        norm = line.replace("/", "\\")
        for cat, prefix in CAT_PREFIX.items():
            if norm.startswith(prefix) and norm.lower().endswith(".lua"):
                p = ROOT / Path(*norm.split("\\"))
                if p.exists():
                    out[cat].append(p)
                break
    return out


def load_item() -> dict[int, dict]:
    path = CACHE / f"Item_{BUILD}.csv"
    d = {}
    with path.open(encoding="utf-8", newline="") as f:
        for row in csv.DictReader(f):
            try:
                iid = int(row["ID"])
            except (KeyError, ValueError):
                continue
            d[iid] = {
                "class": int(row.get("ClassID") or -1),
                "subclass": int(row.get("SubclassID") or -1),
                "inv": int(row.get("InventoryType") or 0),
                "icon": int(row.get("IconFileDataID") or 0),
            }
    return d


def load_sparse() -> dict[int, dict]:
    path = CACHE / f"ItemSparse_{BUILD}.csv"
    d = {}
    with path.open(encoding="utf-8", newline="") as f:
        for row in csv.DictReader(f):
            try:
                iid = int(row["ID"])
            except (KeyError, ValueError):
                continue
            d[iid] = {
                "name": row.get("Display_lang") or "",
                "quality": int(row.get("OverallQualityID") or 0),
                "ilvl": int(row.get("ItemLevel") or 0),
                "req": int(row.get("RequiredLevel") or 0),
                "bonding": int(row.get("Bonding") or 0),
            }
    return d


def load_spells() -> tuple[set[int], dict[int, str]]:
    en_ids = set()
    de = {}
    with (CACHE / f"SpellName_{BUILD}.csv").open(encoding="utf-8", newline="") as f:
        for row in csv.DictReader(f):
            try:
                sid = int(row["ID"])
            except (KeyError, ValueError):
                continue
            en_ids.add(sid)
    de_path = CACHE / f"SpellName_{BUILD}_deDE.csv"
    if de_path.exists():
        with de_path.open(encoding="utf-8", newline="") as f:
            for row in csv.DictReader(f):
                try:
                    sid = int(row["ID"])
                except (KeyError, ValueError):
                    continue
                de[sid] = row.get("Name_lang") or ""
    return en_ids, de


def load_sla_prof() -> dict[int, int]:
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
    out = {}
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


def forever_prof() -> dict[int, int]:
    text = (ROOT / "Data" / "ProfessionDB_Forever.lua").read_text(encoding="utf-8")
    return {
        int(m.group(1)): int(m.group(2))
        for m in re.finditer(r"F\[(\d+)\]\s*=\s*\{[^}]*?prof\s*=\s*(\d+)", text, re.S)
    }


def extract(path: Path, category: str) -> list[dict]:
    text = path.read_text(encoding="utf-8", errors="replace")
    rel = str(path.relative_to(ROOT)).replace("\\", "/")
    rows = []
    for kind, pat in (("item", r"itemId\s*=\s*(-?\d+)"), ("spell", r"spellId\s*=\s*(-?\d+)")):
        for m in re.finditer(pat, text):
            rows.append(
                {
                    "kind": kind,
                    "id": int(m.group(1)),
                    "category": category,
                    "file": rel,
                    "line": text.count("\n", 0, m.start()) + 1,
                }
            )
    return rows


def group_dups(path: Path) -> list[dict]:
    text = path.read_text(encoding="utf-8", errors="replace")
    rel = str(path.relative_to(ROOT)).replace("\\", "/")
    out = []
    for gm in re.finditer(r"items\s*=\s*\{(.*?)\n\s*\},", text, re.S):
        ids = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", gm.group(1))]
        for iid, n in Counter(ids).items():
            if n > 1:
                out.append({"file": rel, "itemId": iid, "count": n})
    return out


def main() -> int:
    files = toc_files()
    item_tbl = load_item()
    sparse = load_sparse()
    spell_ids, spell_de = load_spells()
    sla = load_sla_prof()
    fprof = forever_prof()

    all_rows = []
    for cat, paths in files.items():
        for p in paths:
            all_rows.extend(extract(p, cat))

    status_counts = Counter()
    per_cat_status = defaultdict(Counter)
    issues = []
    mismatches = []

    for row in all_rows:
        kind, iid = row["kind"], row["id"]
        st = "ok"
        detail = ""

        if kind == "item":
            if iid < 0:
                st = "invalid_negative"
            elif iid == 0:
                st = "item_zero"  # allowed for some enchant rows
                detail = "itemId=0"
            elif iid not in item_tbl:
                st = "missing_in_client"
                detail = "not in Item_71037"
            else:
                meta = item_tbl[iid]
                row["class"] = meta["class"]
                row["subclass"] = meta["subclass"]
                row["inv"] = meta["inv"]
                if meta["class"] == 4 and meta["subclass"] in ARMOR_SUB:
                    row["armor_kind"] = ARMOR_SUB[meta["subclass"]]
                if iid in sparse:
                    sp = sparse[iid]
                    row["name_en"] = sp["name"]
                    row["quality"] = sp["quality"]
                    row["ilvl"] = sp["ilvl"]
                    row["req"] = sp["req"]
                    row["bonding"] = sp["bonding"]
                    st = "ok_sparse"
                    detail = "Item+ItemSparse; DE name = runtime client"
                else:
                    st = "ok_item_no_sparse"
                    detail = "in Item table; ItemSparse gap (meta partial)"
        else:
            if iid <= 0:
                st = "invalid_zero_spell"
            elif iid not in spell_ids:
                st = "missing_in_client"
                detail = "not in SpellName_71037"
            else:
                row["spell_de"] = spell_de.get(iid, "")
                st = "ok_spell"
                if not row["spell_de"]:
                    detail = "spell OK; no deDE SpellName row"
                else:
                    detail = "spell OK with deDE name"

            if (
                st.startswith("ok")
                and row["category"] == "crafting"
                and "_effects_v1" in row["file"]
            ):
                stem = Path(row["file"]).stem.replace("_effects_v1", "")
                expected = PROF_FILE.get(stem)
                got = fprof.get(iid) or sla.get(iid)
                if expected and got and expected != got:
                    st = "craft_prof_mismatch"
                    detail = f"{stem} expected={expected} got={got}"
                    mismatches.append({**row, "status": st, "detail": detail})

        row["status"] = st
        row["detail"] = detail
        status_counts[st] += 1
        per_cat_status[row["category"]][st] += 1
        if st in ("missing_in_client", "invalid_negative", "invalid_zero_spell", "craft_prof_mismatch"):
            issues.append({**row})

    dups = []
    for cat in ("world", "dungeons", "pvp", "factions"):
        for p in files[cat]:
            dups.extend(group_dups(p))

    # unique coverage
    def uniq(kind, cat=None):
        s = set()
        for r in all_rows:
            if r["kind"] != kind:
                continue
            if cat and r["category"] != cat:
                continue
            if r["id"] > 0:
                s.add(r["id"])
        return s

    cat_tables = {}
    for cat in ("world", "crafting", "dungeons", "pvp", "factions"):
        u_i = uniq("item", cat)
        u_s = uniq("spell", cat)
        miss_i = sorted(i for i in u_i if i not in item_tbl)
        miss_s = sorted(s for s in u_s if s not in spell_ids)
        ok_i = len(u_i) - len(miss_i)
        ok_s = len(u_s) - len(miss_s)
        cat_tables[cat] = {
            "toc_files": len(files[cat]),
            "id_occurrences": sum(1 for r in all_rows if r["category"] == cat),
            "unique_item_ids": len(u_i),
            "unique_spell_ids": len(u_s),
            "locally_checked_unique_ids": len(u_i) + len(u_s),
            "valid_in_client": ok_i + ok_s,
            "missing_in_client": len(miss_i) + len(miss_s),
            "missing_items": miss_i,
            "missing_spells": miss_s,
            "duplicates_in_group": [d for d in dups if f"Data/{cat}/" in d["file"].replace("\\", "/") or f"Data\\{cat}\\" in d["file"]],
            "status_breakdown": dict(per_cat_status[cat]),
            "craft_mismatches": [m for m in mismatches if m["category"] == cat],
        }

    # World BoE hint: bonding==2 often BoE when sparse present
    world_items = uniq("item", "world")
    world_sparse_boe = sum(1 for i in world_items if sparse.get(i, {}).get("bonding") == 2)
    world_sparse_known = sum(1 for i in world_items if i in sparse)

    summary = {
        "build": BUILD,
        "coverage_rule": "100% of extracted TOC ID occurrences assigned a status",
        "id_occurrences": len(all_rows),
        "unique_items": len(uniq("item")),
        "unique_spells": len(uniq("spell")),
        "status_counts": dict(status_counts),
        "truly_missing_items": sorted(i for i in uniq("item") if i not in item_tbl),
        "truly_missing_spells": sorted(s for s in uniq("spell") if s not in spell_ids),
        "item_sparse_gap_but_in_item_table": sorted(
            i for i in uniq("item") if i in item_tbl and i not in sparse
        )[:100],
        "sparse_gap_count": sum(1 for i in uniq("item") if i in item_tbl and i not in sparse),
        "group_duplicates": dups,
        "craft_prof_mismatches": mismatches,
        "world_boe_sparse": {"items_with_sparse": world_sparse_known, "bonding_boe": world_sparse_boe},
        "categories": cat_tables,
        "notes": [
            "Existence = Item_71037.csv (32009 rows). ItemSparse is incomplete (~19k) — gap ≠ false ID.",
            "DE item names: runtime GetItemInfo; Spell DE from SpellName_deDE when present.",
            "Raids/collections excluded.",
            "External: Wowhead Forever / Talent for spot checks only — no mass scrape.",
        ],
    }

    OUT_JSON.write_text(json.dumps(summary, indent=2, ensure_ascii=False), encoding="utf-8")
    OUT_ISSUES.write_text(
        json.dumps(
            {
                "truly_missing_items": summary["truly_missing_items"],
                "truly_missing_spells": summary["truly_missing_spells"],
                "duplicates": dups,
                "mismatches": mismatches,
                "issue_occurrences": issues[:1000],
            },
            indent=2,
            ensure_ascii=False,
        ),
        encoding="utf-8",
    )

    lines = [
        f"# ID-Audit v2 – 5 Kategorien (Item-Tabelle + Sparse) · {BUILD}",
        "",
        f"- Occurrences: **{len(all_rows)}** (100% mit Status)",
        f"- Unique items: **{len(uniq('item'))}** · Unique spells: **{len(uniq('spell'))}**",
        f"- Wirklich fehlend in Item_71037: **{len(summary['truly_missing_items'])}**",
        f"- Wirklich fehlend in SpellName: **{len(summary['truly_missing_spells'])}**",
        f"- ItemSparse-Lücke (aber in Item): **{summary['sparse_gap_count']}** (kein Fehler)",
        f"- Gruppen-Duplikate: **{len(dups)}**",
        f"- Craft prof mismatches: **{len(mismatches)}**",
        "",
    ]
    for cat, t in cat_tables.items():
        lines += [
            f"## {cat}",
            "",
            "| Kennzahl | Wert |",
            "|---|---:|",
            f"| TOC-Dateien | {t['toc_files']} |",
            f"| ID-Vorkommen | {t['id_occurrences']} |",
            f"| Unique Items | {t['unique_item_ids']} |",
            f"| Unique Spells | {t['unique_spell_ids']} |",
            f"| Lokal geprüfte IDs | {t['locally_checked_unique_ids']} |",
            f"| Gültig in Client (Item/Spell) | {t['valid_in_client']} |",
            f"| Fehlend in Client | {t['missing_in_client']} |",
            f"| Duplikate in Gruppen | {len(t['duplicates_in_group'])} |",
            "",
        ]
        if t["missing_items"]:
            lines.append(f"Missing items: `{t['missing_items'][:20]}`")
            lines.append("")
        if t["craft_mismatches"]:
            lines.append(f"Mismatches sample: `{t['craft_mismatches'][:5]}`")
            lines.append("")

    OUT_MD.write_text("\n".join(lines), encoding="utf-8")
    print(json.dumps({
        "occurrences": len(all_rows),
        "unique_items": len(uniq("item")),
        "unique_spells": len(uniq("spell")),
        "truly_missing_items": len(summary["truly_missing_items"]),
        "truly_missing_spells": len(summary["truly_missing_spells"]),
        "sparse_gap": summary["sparse_gap_count"],
        "dups": len(dups),
        "mismatches": len(mismatches),
        "missing_items": summary["truly_missing_items"][:30],
        "mismatches_detail": mismatches[:10],
    }, indent=2, ensure_ascii=False))
    print("WROTE", OUT_JSON)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
