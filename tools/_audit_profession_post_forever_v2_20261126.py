# -*- coding: utf-8 -*-
"""Read-only post-Forever-overlay profession audit (v2, 2026-11-26).

Parses Data/ProfessionDB.lua (P[]), Data/ProfessionDB_Forever.lua (F[]),
and Data/Crafting/*_effects_v1.lua with nested-brace-safe row extraction.

Writes:
  docs/_profession_audit_post_forever_v2_20261126.json
  docs/TOXIQLOOT-BERUF-AUDIT-NACH-FOREVER-V2-2026-11-26.md

Does not modify ProfessionDB*.lua or Services.
"""
from __future__ import annotations

import json
import re
from collections import defaultdict
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
CLASSIC_PATH = ROOT / "Data" / "ProfessionDB.lua"
FOREVER_PATH = ROOT / "Data" / "ProfessionDB_Forever.lua"
EFFECTS_DIR = ROOT / "Data" / "Crafting"
OUT_JSON = ROOT / "docs" / "_profession_audit_post_forever_v2_20261126.json"
OUT_MD = ROOT / "docs" / "TOXIQLOOT-BERUF-AUDIT-NACH-FOREVER-V2-2026-11-26.md"

PROF_META = {
    1: {"name_de": "Erste Hilfe", "entry": "FirstAid", "file": "FirstAid_effects_v1.lua"},
    2: {"name_de": "Schmiedekunst", "entry": "Blacksmithing", "file": "Blacksmithing_effects_v1.lua"},
    3: {"name_de": "Lederverarbeitung", "entry": "Leatherworking", "file": "Leatherworking_effects_v1.lua"},
    4: {"name_de": "Alchemie", "entry": "Alchemy", "file": "Alchemy_effects_v1.lua"},
    5: {"name_de": "Kräuterkunde", "entry": "Herbalism", "file": "Herbalism_effects_v1.lua"},
    6: {"name_de": "Kochkunst", "entry": "Cooking", "file": "Cooking_effects_v1.lua"},
    7: {"name_de": "Bergbau", "entry": "Mining", "file": "Mining_effects_v1.lua"},
    8: {"name_de": "Schneiderei", "entry": "Tailoring", "file": "Tailoring_effects_v1.lua"},
    9: {"name_de": "Ingenieurskunst", "entry": "Engineering", "file": "Engineering_effects_v1.lua"},
    10: {"name_de": "Verzauberkunst", "entry": "Enchanting", "file": "Enchanting_effects_v1.lua"},
    11: {"name_de": "Angeln", "entry": "Fishing", "file": "Fishing_effects_v1.lua"},
    12: {"name_de": "Kürschnerei", "entry": "Skinning", "file": "Skinning_effects_v1.lua"},
    13: {"name_de": "Schurken-Gifte", "entry": "RoguePoisons", "file": "RoguePoisons_effects_v1.lua"},
}

ENTRY_TO_PROF = {m["entry"]: pid for pid, m in PROF_META.items()}

# Known metal bars / ingots that should not be primary mats for LW Forever rows.
METAL_PRIMARY_IDS = {
    2840,  # Copper Bar
    2841,  # Bronze Bar
    2842,  # Silver Bar
    3575,  # Iron Bar
    3576,  # Tin Bar
    3577,  # Gold Bar
    3859,  # Steel Bar
    3860,  # Mithril Bar
    12359,  # Thorium Bar
    12360,  # Arcanite Bar
    12655,  # Enchanted Thorium Bar
    11371,  # Dark Iron Bar
    17771,  # Elementium Bar
    22203,  # Large Obsidian Shard (edge)
}

LW_FOCUS_SPELLS = (16650, 16661, 16728, 16746, 23628, 23629)
THORIUM_BAR = 12359


def extract_balanced_table(text: str, open_brace_idx: int) -> str | None:
    """Return full `{...}` slice starting at open_brace_idx, nested-brace safe."""
    if open_brace_idx < 0 or open_brace_idx >= len(text) or text[open_brace_idx] != "{":
        return None
    depth = 0
    i = open_brace_idx
    n = len(text)
    in_str = False
    str_ch = ""
    while i < n:
        ch = text[i]
        if in_str:
            if ch == "\\" and i + 1 < n:
                i += 2
                continue
            if ch == str_ch:
                in_str = False
            i += 1
            continue
        if ch in ("'", '"'):
            in_str = True
            str_ch = ch
            i += 1
            continue
        if ch == "{":
            depth += 1
        elif ch == "}":
            depth -= 1
            if depth == 0:
                return text[open_brace_idx : i + 1]
        i += 1
    return None


def parse_int_list(body: str, key: str) -> list[int]:
    m = re.search(rf"{key}\s*=\s*\{{", body)
    if not m:
        return []
    tbl = extract_balanced_table(body, m.end() - 1)
    if not tbl:
        return []
    return [int(x) for x in re.findall(r"\d+", tbl)]


def parse_spell_table(text: str, prefix: str) -> dict[int, dict]:
    """Parse P[id] or F[id] rows with nested mats/counts braces."""
    out: dict[int, dict] = {}
    pat = re.compile(rf"{re.escape(prefix)}\[(\d+)\]\s*=\s*\{{")
    for m in pat.finditer(text):
        sid = int(m.group(1))
        tbl = extract_balanced_table(text, m.end() - 1)
        if not tbl:
            continue
        body = tbl[1:-1]
        prof_m = re.search(r"prof\s*=\s*(\d+)", body)
        item_m = re.search(r"itemId\s*=\s*(-?\d+)", body)
        min_m = re.search(r"minSkill\s*=\s*(-?\d+)", body)
        qty_m = re.search(r"qty\s*=\s*(-?\d+)", body)
        out[sid] = {
            "itemId": int(item_m.group(1)) if item_m else None,
            "prof": int(prof_m.group(1)) if prof_m else None,
            "minSkill": int(min_m.group(1)) if min_m else None,
            "qty": int(qty_m.group(1)) if qty_m else None,
            "mats": parse_int_list(body, "mats"),
            "counts": parse_int_list(body, "counts"),
        }
    return out


def parse_effects_file(path: Path) -> list[dict]:
    text = path.read_text(encoding="utf-8", errors="replace")
    entry_m = re.search(r'id\s*=\s*"([^"]+)"', text)
    entry_id = entry_m.group(1) if entry_m else path.stem.replace("_effects_v1", "")
    rows: list[dict] = []
    group_id = None
    group_name = None
    for line in text.splitlines():
        if "spellId" not in line and "itemId" not in line:
            id_m = re.search(r'id\s*=\s*"([^"]+)"', line)
            if id_m and id_m.group(1) != entry_id:
                group_id = id_m.group(1)
            nm = re.search(r'name\s*=\s*"([^"]+)"', line)
            if nm:
                group_name = nm.group(1)
        sm = re.search(r"spellId\s*=\s*(\d+)", line)
        if not sm:
            continue
        spell_id = int(sm.group(1))
        im = re.search(r"itemId\s*=\s*(-?\d+)", line)
        rows.append(
            {
                "entryId": entry_id,
                "groupId": group_id,
                "groupName": group_name,
                "spellId": spell_id,
                "itemId": int(im.group(1)) if im else None,
            }
        )
    return rows


def primary_mat(mats: list[int]) -> int | None:
    return mats[0] if mats else None


def verify_lw_focus(forever: dict[int, dict], classic: dict[int, dict]) -> list[dict]:
    checks = []
    for sid in LW_FOCUS_SPELLS:
        f = forever.get(sid)
        c = classic.get(sid)
        f_mats = f["mats"] if f else []
        primary = primary_mat(f_mats)
        metal_in_mats = [m for m in f_mats if m in METAL_PRIMARY_IDS]
        checks.append(
            {
                "spellId": sid,
                "classic_prof": c["prof"] if c else None,
                "classic_mats": c["mats"] if c else [],
                "forever_prof": f["prof"] if f else None,
                "forever_mats": f_mats,
                "forever_itemId": f["itemId"] if f else None,
                "forever_prof_is_3": (f["prof"] == 3) if f else False,
                "primary_mat": primary,
                "primary_is_thorium_12359": primary == THORIUM_BAR,
                "primary_is_metal": primary in METAL_PRIMARY_IDS if primary is not None else False,
                "metal_mats_present": metal_in_mats,
                "pass_prof3": (f is not None and f["prof"] == 3),
                "pass_non_metal_primary": (
                    f is not None and primary is not None and primary not in METAL_PRIMARY_IDS
                ),
                "pass": (
                    f is not None
                    and f["prof"] == 3
                    and primary is not None
                    and primary != THORIUM_BAR
                    and primary not in METAL_PRIMARY_IDS
                ),
            }
        )
    return checks


def build_audit() -> dict:
    classic_text = CLASSIC_PATH.read_text(encoding="utf-8", errors="replace")
    forever_text = FOREVER_PATH.read_text(encoding="utf-8", errors="replace")
    classic = parse_spell_table(classic_text, "P")
    forever = parse_spell_table(forever_text, "F")

    effects_by_entry: dict[str, list[dict]] = {}
    all_effect_rows: list[dict] = []
    for pid, meta in PROF_META.items():
        path = EFFECTS_DIR / meta["file"]
        rows = parse_effects_file(path) if path.exists() else []
        effects_by_entry[meta["entry"]] = rows
        all_effect_rows.extend(rows)

    # Unique spells per expected profession (entry)
    spells_by_prof: dict[int, set[int]] = {pid: set() for pid in PROF_META}
    for entry, rows in effects_by_entry.items():
        pid = ENTRY_TO_PROF[entry]
        for r in rows:
            spells_by_prof[pid].add(r["spellId"])

    classic_prof_mismatches: list[dict] = []
    forever_vs_file_mismatches: list[dict] = []
    matrix = []

    for pid in range(1, 14):
        meta = PROF_META[pid]
        entry = meta["entry"]
        spells = sorted(spells_by_prof[pid])
        with_forever = []
        only_classic = []
        neither = []
        for sid in spells:
            has_f = sid in forever
            has_c = sid in classic
            if has_f:
                with_forever.append(sid)
            elif has_c:
                only_classic.append(sid)
            else:
                neither.append(sid)

            c = classic.get(sid)
            f = forever.get(sid)
            if c and f and c["prof"] != f["prof"]:
                classic_prof_mismatches.append(
                    {
                        "spellId": sid,
                        "effects_entry": entry,
                        "effects_expected_prof": pid,
                        "classic_prof": c["prof"],
                        "forever_prof": f["prof"],
                        "classic_itemId": c["itemId"],
                        "forever_itemId": f["itemId"],
                        "classic_mats": c["mats"],
                        "forever_mats": f["mats"],
                        "is_lw": pid == 3,
                        "non_lw": pid != 3,
                    }
                )
            if f and f["prof"] is not None and f["prof"] != pid:
                forever_vs_file_mismatches.append(
                    {
                        "spellId": sid,
                        "effects_file": meta["file"],
                        "effects_entry": entry,
                        "expected_prof": pid,
                        "forever_prof": f["prof"],
                        "forever_itemId": f["itemId"],
                        "forever_mats": f["mats"],
                        "classic_prof": c["prof"] if c else None,
                    }
                )

        matrix.append(
            {
                "prof": pid,
                "name_de": meta["name_de"],
                "entry": entry,
                "effects_file": meta["file"],
                "effects_spell_count": len(spells),
                "effects_row_count": len(effects_by_entry[entry]),
                "with_forever": len(with_forever),
                "only_classic": len(only_classic),
                "neither": len(neither),
                "only_classic_spellIds": only_classic,
                "neither_spellIds": neither,
            }
        )

    # Also list classic≠forever across ALL overlapping spells (not only effects),
    # but primary list above is effects-scoped; keep full overlap for completeness.
    full_prof_mismatches = []
    for sid in sorted(set(classic) & set(forever)):
        c, f = classic[sid], forever[sid]
        if c["prof"] != f["prof"]:
            full_prof_mismatches.append(
                {
                    "spellId": sid,
                    "classic_prof": c["prof"],
                    "forever_prof": f["prof"],
                    "classic_itemId": c["itemId"],
                    "forever_itemId": f["itemId"],
                    "in_effects": any(
                        sid in spells_by_prof[p] for p in spells_by_prof
                    ),
                    "effects_entries": [
                        PROF_META[p]["entry"]
                        for p in spells_by_prof
                        if sid in spells_by_prof[p]
                    ],
                }
            )

    lw_checks = verify_lw_focus(forever, classic)

    # Group mismatch summaries (unique spellIds per pair)
    mismatch_by_pair = defaultdict(list)
    for m in classic_prof_mismatches:
        key = f"classic{m['classic_prof']}->forever{m['forever_prof']}"
        if m["spellId"] not in mismatch_by_pair[key]:
            mismatch_by_pair[key].append(m["spellId"])

    non_lw_mismatches = [m for m in classic_prof_mismatches if m["non_lw"]]
    lw_mismatches = [m for m in classic_prof_mismatches if m["is_lw"]]
    unique_classic_ne_forever = sorted({m["spellId"] for m in classic_prof_mismatches})
    unique_forever_ne_file = sorted({m["spellId"] for m in forever_vs_file_mismatches})
    unique_non_lw = sorted({m["spellId"] for m in non_lw_mismatches})

    report = {
        "audit": "post_forever_overlay_v2",
        "date": "2026-11-26",
        "sources": {
            "classic": str(CLASSIC_PATH.relative_to(ROOT)).replace("\\", "/"),
            "forever": str(FOREVER_PATH.relative_to(ROOT)).replace("\\", "/"),
            "effects_glob": "Data/Crafting/*_effects_v1.lua",
            "parser": "nested-brace-safe extract_balanced_table",
        },
        "counts": {
            "classic_rows": len(classic),
            "forever_rows": len(forever),
            "effects_rows": len(all_effect_rows),
            "effects_unique_spells": len({r["spellId"] for r in all_effect_rows}),
            "classic_forever_overlap": len(set(classic) & set(forever)),
            "effects_classic_prof_ne_forever_prof_rows": len(classic_prof_mismatches),
            "effects_classic_prof_ne_forever_prof_unique": len(unique_classic_ne_forever),
            "effects_forever_prof_ne_file_prof_rows": len(forever_vs_file_mismatches),
            "effects_forever_prof_ne_file_prof_unique": len(unique_forever_ne_file),
            "effects_classic_prof_ne_forever_prof_non_lw_unique": len(unique_non_lw),
            "full_classic_prof_ne_forever_prof": len(full_prof_mismatches),
        },
        "matrix": matrix,
        "classic_vs_forever_prof_mismatches_in_effects": classic_prof_mismatches,
        "classic_vs_forever_prof_mismatches_in_effects_non_lw": non_lw_mismatches,
        "classic_vs_forever_prof_mismatches_in_effects_lw": lw_mismatches,
        "classic_vs_forever_prof_mismatch_pairs": {
            k: {"count": len(v), "spellIds": v} for k, v in sorted(mismatch_by_pair.items())
        },
        "forever_prof_vs_effects_file_mismatches": forever_vs_file_mismatches,
        "full_db_classic_vs_forever_prof_mismatches": full_prof_mismatches,
        "lw_focus_spells": lw_checks,
        "lw_focus_all_pass": all(c["pass"] for c in lw_checks),
        "notes": [
            "The 6 LW mail spells appear in both Blacksmithing and Leatherworking effects; "
            "occurrence rows can be 2x unique spell counts.",
            "classic.prof≠forever.prof for those 6 is intentional Forever correction (BS→LW).",
            "forever.prof≠Blacksmithing file expected_prof for those 6 is the same dual-list issue.",
            "461692 is listed under Leatherworking effects but Forever assigns Tailoring (prof 8).",
            "LW only_classic spell 1294289 has Classic P[] but no Forever F[] row.",
        ],
    }
    return report


def write_markdown(report: dict) -> str:
    lines: list[str] = []
    lines.append("# TOXIQLOOT – Beruf-Audit nach Forever-Overlay v2 (2026-11-26)")
    lines.append("")
    lines.append("Read-only Audit nach Rebuild von `ProfessionDB_Forever.lua` (Wago 1.60.1.71037 v2).")
    lines.append("Parser: nested-brace-safe für `P[]` / `F[]` (mats/counts-Tabellen).")
    lines.append("")
    c = report["counts"]
    lines.append("## Kurzfazit")
    lines.append("")
    lines.append(
        f"- Classic `P[]`: **{c['classic_rows']}**, Forever `F[]`: **{c['forever_rows']}**, "
        f"Effects-Zeilen: **{c['effects_rows']}** (unique spells: **{c['effects_unique_spells']}**)."
    )
    lines.append(
        f"- Effects-Spells mit `classic.prof ≠ forever.prof`: "
        f"**{c['effects_classic_prof_ne_forever_prof_unique']}** unique "
        f"({c['effects_classic_prof_ne_forever_prof_rows']} occurrence-rows wegen Dual-Listing); "
        f"non-LW unique: **{c['effects_classic_prof_ne_forever_prof_non_lw_unique']}** "
        f"(dieselben 6 LW-Mail-Spells unter Blacksmithing-Effects)."
    )
    lines.append(
        f"- Forever.prof ≠ erwarteter Effects-Datei-Beruf: "
        f"**{c['effects_forever_prof_ne_file_prof_unique']}** unique "
        f"({c['effects_forever_prof_ne_file_prof_rows']} rows)."
    )
    lw_ok = report["lw_focus_all_pass"]
    lines.append(
        f"- 6 LW-Fokus-Spells (16650/16661/16728/16746/23628/23629): "
        f"**{'PASS' if lw_ok else 'FAIL'}** (forever.prof==3, primary mat kein Metall/Thorium)."
    )
    lines.append("")
    lines.append("## Berufscodes")
    lines.append("")
    lines.append("| prof | Name | Entry |")
    lines.append("|---:|---|---|")
    for pid in range(1, 14):
        m = PROF_META[pid]
        lines.append(f"| {pid} | {m['name_de']} | {m['entry']} |")
    lines.append("")
    lines.append("## Per-Profession-Matrix")
    lines.append("")
    lines.append(
        "| prof | Entry | Effects spells | mit Forever | nur Classic | weder |"
    )
    lines.append("|---:|---|---:|---:|---:|---:|")
    for row in report["matrix"]:
        lines.append(
            f"| {row['prof']} | {row['entry']} | {row['effects_spell_count']} | "
            f"{row['with_forever']} | {row['only_classic']} | {row['neither']} |"
        )
    lines.append("")

    # Detail neither / only_classic if small
    lines.append("### Nur Classic / weder (Spell-IDs)")
    lines.append("")
    for row in report["matrix"]:
        if row["only_classic"] or row["neither"]:
            lines.append(
                f"- **{row['entry']}**: only_classic={row['only_classic_spellIds'] or '[]'}; "
                f"neither={row['neither_spellIds'] or '[]'}"
            )
    if not any(r["only_classic"] or r["neither"] for r in report["matrix"]):
        lines.append("- (keine)")
    lines.append("")

    lines.append("## classic.prof ≠ forever.prof (Effects-Spells)")
    lines.append("")
    pairs = report["classic_vs_forever_prof_mismatch_pairs"]
    if pairs:
        lines.append("| Pair | Count | SpellIds |")
        lines.append("|---|---:|---|")
        for k, v in pairs.items():
            ids = ", ".join(str(x) for x in v["spellIds"][:40])
            more = "" if v["count"] <= 40 else f" … (+{v['count'] - 40})"
            lines.append(f"| `{k}` | {v['count']} | {ids}{more} |")
    else:
        lines.append("Keine.")
    lines.append("")

    non_lw = report["classic_vs_forever_prof_mismatches_in_effects_non_lw"]
    lines.append("### Non-LW entry mismatches (vollständig)")
    lines.append("")
    lines.append(
        "Alle Treffer sind die 6 korrigierten LW-Mail-Spells, die weiterhin auch in "
        "`Blacksmithing_effects_v1` stehen (Forever.prof=3, Classic.prof=2)."
    )
    lines.append("")
    if non_lw:
        lines.append("| spellId | Entry | classic.prof | forever.prof |")
        lines.append("|---:|---|---:|---:|")
        for m in non_lw:
            lines.append(
                f"| {m['spellId']} | {m['effects_entry']} | {m['classic_prof']} | {m['forever_prof']} |"
            )
    else:
        lines.append("Keine non-LW `classic.prof ≠ forever.prof` unter Effects-Spells.")
    lines.append("")
    for note in report.get("notes") or []:
        lines.append(f"- {note}")
    lines.append("")

    lines.append("## Forever.prof ≠ Effects-Datei-Beruf")
    lines.append("")
    fvf = report["forever_prof_vs_effects_file_mismatches"]
    if fvf:
        lines.append("| spellId | Effects file / Entry | expected | forever.prof | classic.prof |")
        lines.append("|---:|---|---:|---:|---:|")
        for m in fvf:
            lines.append(
                f"| {m['spellId']} | {m['effects_entry']} | {m['expected_prof']} | "
                f"{m['forever_prof']} | {m['classic_prof']} |"
            )
    else:
        lines.append("Keine – jeder Forever-Row-Beruf passt zur Effects-Datei.")
    lines.append("")

    lines.append("## LW-Fokus-Spells (16650, 16661, 16728, 16746, 23628, 23629)")
    lines.append("")
    lines.append(
        "| spellId | classic.prof | forever.prof | forever primary mat | thorium primary? | metal primary? | PASS |"
    )
    lines.append("|---:|---:|---:|---:|:---:|:---:|:---:|")
    for ch in report["lw_focus_spells"]:
        lines.append(
            f"| {ch['spellId']} | {ch['classic_prof']} | {ch['forever_prof']} | "
            f"{ch['primary_mat']} | {'yes' if ch['primary_is_thorium_12359'] else 'no'} | "
            f"{'yes' if ch['primary_is_metal'] else 'no'} | {'yes' if ch['pass'] else 'NO'} |"
        )
    lines.append("")
    lines.append(
        f"**Gesamt: {'alle 6 PASS' if report['lw_focus_all_pass'] else 'NICHT alle PASS'}.**"
    )
    lines.append("")
    lines.append("## Artefakte")
    lines.append("")
    lines.append("- JSON: `docs/_profession_audit_post_forever_v2_20261126.json`")
    lines.append("- Script: `tools/_audit_profession_post_forever_v2_20261126.py`")
    lines.append("")
    return "\n".join(lines) + "\n"


def main() -> int:
    report = build_audit()
    OUT_JSON.write_text(
        json.dumps(report, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )
    OUT_MD.write_text(write_markdown(report), encoding="utf-8")
    print(
        json.dumps(
            {
                "wrote_json": str(OUT_JSON),
                "wrote_md": str(OUT_MD),
                "counts": report["counts"],
                "lw_focus_all_pass": report["lw_focus_all_pass"],
                "matrix": [
                    {
                        "prof": r["prof"],
                        "entry": r["entry"],
                        "effects": r["effects_spell_count"],
                        "forever": r["with_forever"],
                        "only_classic": r["only_classic"],
                        "neither": r["neither"],
                    }
                    for r in report["matrix"]
                ],
                "classic_ne_forever_unique": report["counts"][
                    "effects_classic_prof_ne_forever_prof_unique"
                ],
                "forever_ne_file_unique": report["counts"][
                    "effects_forever_prof_ne_file_prof_unique"
                ],
                "non_lw_unique": report["counts"][
                    "effects_classic_prof_ne_forever_prof_non_lw_unique"
                ],
            },
            indent=2,
            ensure_ascii=False,
        )
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
