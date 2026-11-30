"""Import recipe source facts from Tradebook (LibProfessionDB MIT adapted) into TOXIQLOOT."""
from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
EXT = ROOT / "tools" / "_external_data_2026-11-22" / "Tradebook-Data"
OUT_LUA = ROOT / "Data" / "Crafting" / "ProfessionRecipeSources_v1.lua"
OUT_JSON = ROOT / "docs" / "_qa_profession_sources_import_2026-11-22.json"


def extract_bracket_entries(text: str, marker: str) -> dict[int, str]:
    m = re.search(re.escape(marker) + r"\s*=\s*\{", text)
    if not m:
        raise SystemExit(f"marker not found: {marker}")
    i = m.end()
    depth = 1
    entries: dict[int, str] = {}
    n = len(text)
    while i < n and depth > 0:
        # skip whitespace/comments
        if text.startswith("--", i):
            nl = text.find("\n", i)
            i = n if nl < 0 else nl + 1
            continue
        ch = text[i]
        if ch == "{":
            depth += 1
            i += 1
            continue
        if ch == "}":
            depth -= 1
            i += 1
            continue
        if depth == 1 and ch == "[":
            km = re.match(r"\[(\d+)\]\s*=\s*\{", text[i:])
            if km:
                rid = int(km.group(1))
                j = i + km.end()
                d2 = 1
                start = j
                while j < n and d2 > 0:
                    if text[j] == "{":
                        d2 += 1
                    elif text[j] == "}":
                        d2 -= 1
                    j += 1
                entries[rid] = text[start : j - 1]
                i = j
                continue
        i += 1
    return entries


def parse_id_list(raw: str, key: str) -> list[int]:
    m = re.search(rf"\b{key}\s*=\s*\{{([^}}]*)\}}", raw)
    if not m:
        return []
    return [int(x) for x in re.findall(r"\d+", m.group(1))]


def parse_source_rows(raw_map: dict[int, str]) -> dict[int, dict]:
    out = {}
    for rid, raw in raw_map.items():
        row: dict = {"recipeId": rid}
        if re.search(r"\bb\s*=\s*true\b", raw):
            row["isBorrowed"] = True
        if re.search(r"\ba\s*=\s*1\b", raw):
            row["acquire"] = "profession_default"
        for k, field in (
            ("t", "trainers"),
            ("v", "vendors"),
            ("d", "drops"),
            ("q", "quests"),
            ("c", "containers"),
        ):
            ids = parse_id_list(raw, k)
            if ids:
                row[field] = ids
        out[rid] = row
    return out


def parse_vendor_rows(raw_map: dict[int, str]) -> dict[int, dict]:
    out = {}
    for rid, raw in raw_map.items():
        row: dict = {}
        v = parse_id_list(raw, "v")
        u = parse_id_list(raw, "u")
        d = parse_id_list(raw, "d")
        q = parse_id_list(raw, "q")
        if v:
            row["vendorsConfirmed"] = v
        if u:
            row["vendorsUnconfirmed"] = u
        if d:
            row["dropsForever"] = d
        if q:
            row["questsForever"] = q
        xm = re.search(r"\bx\s*=\s*(\d+)", raw)
        if xm:
            x = int(xm.group(1))
            if x == 1:
                row["notInForever"] = True
            elif x == 2:
                row["sourcesDisagree"] = True
        out[rid] = row
    return out


def tox_spell_ids() -> set[int]:
    ids: set[int] = set()
    craft = ROOT / "Data" / "Crafting"
    for p in craft.glob("*_complete_v3.lua"):
        t = p.read_text(encoding="utf-8")
        ids.update(int(x) for x in re.findall(r"spellId\s*=\s*(\d+)", t))
    return ids


def label_for(row: dict, vendors: dict | None) -> tuple[str, str]:
    v = vendors or {}
    borrowed = bool(row.get("isBorrowed"))
    suffix = " (Vanilla-Quelle, unbestätigt)" if borrowed and not v.get("vendorsConfirmed") else ""
    if borrowed and v.get("vendorsConfirmed"):
        suffix = ""
    if v.get("notInForever"):
        return "unavailable", "Nicht in Forever"
    if v.get("vendorsConfirmed"):
        n = len(v["vendorsConfirmed"])
        return "vendor_forever", f"Händler ({n} Forever-geprüft)"
    if row.get("acquire") == "profession_default":
        return "trainer_default", f"Mit Beruf erlernt{suffix}"
    if row.get("trainers"):
        return "trainer", f"Lehrer ({len(row['trainers'])} NPCs){suffix}"
    if v.get("dropsForever") or row.get("drops"):
        n = len(v.get("dropsForever") or row.get("drops") or [])
        return "drop", f"Drop ({n} NPCs){suffix}"
    if v.get("questsForever") or row.get("quests"):
        n = len(v.get("questsForever") or row.get("quests") or [])
        return "quest", f"Quest ({n}){suffix}"
    if row.get("vendors"):
        return "vendor_classic", f"Händler ({len(row['vendors'])} NPCs){suffix}"
    if row.get("containers"):
        return "container", f"Behälter ({len(row['containers'])}){suffix}"
    return "unknown", "Unbekannt"


def main() -> None:
    src_raw = extract_bracket_entries(
        (EXT / "SourceData.lua").read_text(encoding="utf-8"), "ns.SourceData"
    )
    vend_raw = extract_bracket_entries(
        (EXT / "RecipeVendors.lua").read_text(encoding="utf-8"), "ns.RecipeVendors"
    )
    src = parse_source_rows(src_raw)
    vendors = parse_vendor_rows(vend_raw)
    spells = tox_spell_ids()

    matched = 0
    borrowed_n = 0
    forever_vendor_n = 0
    kinds: dict[str, int] = {}
    usable_new = 0  # overlapping tox spells with a non-unknown kind

    lines = [
        "--[[ Profession recipe sources (offline).",
        "  Adapted from LibProfessionDB via Tradebook SourceData (MIT, Pimptasty).",
        "  Forever vendor checks from Tradebook RecipeVendors.lua (MIT).",
        "  IsBorrowed = Vanilla-derived, not independently Forever-confirmed.",
        "  tools/import_profession_sources_tradebook_2026_11_22.py",
        "]]",
        "local _, ns = ...",
        "ns.ProfessionRecipeSources = ns.ProfessionRecipeSources or {}",
        "local S = {}",
        "ns.ProfessionRecipeSources.bySpell = S",
        "ns.ProfessionRecipeSources.attribution = {",
        '  credit = "LibProfessionDB (Pimptasty) via Tradebook; Forever vendors via Tradebook",',
        '  licence = "MIT",',
        '  note = "Borrowed Vanilla sources marked isBorrowed=true",',
        "}",
        "",
    ]

    for rid in sorted(src.keys()):
        row = src[rid]
        v = vendors.get(rid)
        kind, text = label_for(row, v)
        kinds[kind] = kinds.get(kind, 0) + 1
        if row.get("isBorrowed"):
            borrowed_n += 1
        if v and v.get("vendorsConfirmed"):
            forever_vendor_n += 1
        in_tox = rid in spells
        if in_tox:
            matched += 1
            if kind != "unknown":
                usable_new += 1
        ib = "true" if row.get("isBorrowed") else "false"
        parts = [f'kind="{kind}"', f'text="{text}"', f"isBorrowed={ib}"]
        if v and v.get("vendorsConfirmed"):
            ids = ",".join(str(x) for x in v["vendorsConfirmed"][:12])
            parts.append(f"vendors={{{ids}}}")
            parts.append('provenance="forever_vendor_checked"')
        elif row.get("trainers"):
            ids = ",".join(str(x) for x in row["trainers"][:12])
            parts.append(f"trainers={{{ids}}}")
            parts.append('provenance="classic_reference"')
        elif row.get("vendors"):
            ids = ",".join(str(x) for x in row["vendors"][:12])
            parts.append(f"vendors={{{ids}}}")
            parts.append('provenance="classic_reference"')
        elif row.get("drops") or (v and v.get("dropsForever")):
            ids_list = (v.get("dropsForever") if v else None) or row.get("drops") or []
            ids = ",".join(str(x) for x in ids_list[:12])
            parts.append(f"drops={{{ids}}}")
            parts.append(
                'provenance="forever_drop_checked"'
                if v and v.get("dropsForever")
                else 'provenance="classic_reference"'
            )
        else:
            parts.append('provenance="classic_reference"')
        lines.append(f"S[{rid}]={{ {', '.join(parts)} }}")

    # Also add vendor-only recipes not in SourceData
    for rid, v in vendors.items():
        if rid in src:
            continue
        kind, text = label_for({"recipeId": rid}, v)
        kinds[kind] = kinds.get(kind, 0) + 1
        if rid in spells:
            matched += 1
            if kind != "unknown":
                usable_new += 1
        parts = [f'kind="{kind}"', f'text="{text}"', "isBorrowed=false"]
        if v.get("vendorsConfirmed"):
            forever_vendor_n += 1
            ids = ",".join(str(x) for x in v["vendorsConfirmed"][:12])
            parts.append(f"vendors={{{ids}}}")
            parts.append('provenance="forever_vendor_checked"')
        else:
            parts.append('provenance="classic_reference"')
        lines.append(f"S[{rid}]={{ {', '.join(parts)} }}")

    total = len(src) + sum(1 for r in vendors if r not in src)
    lines.append("")
    lines.append(f"ns.ProfessionRecipeSources.count = {total}")
    OUT_LUA.write_text("\n".join(lines) + "\n", encoding="utf-8")

    stats = {
        "source_entries": len(src),
        "vendor_overlay_entries": len(vendors),
        "total_exported": total,
        "tox_complete_v3_spell_ids": len(spells),
        "overlap_with_tox_spells": matched,
        "usable_non_unknown_overlap": usable_new,
        "borrowed_entries": borrowed_n,
        "forever_vendor_checked_rows": forever_vendor_n,
        "kinds": kinds,
        "baseline_fundort_resolvable": 288,
        "out_lua": str(OUT_LUA.relative_to(ROOT)),
    }
    OUT_JSON.write_text(json.dumps(stats, indent=2), encoding="utf-8")
    print(json.dumps(stats, indent=2))


if __name__ == "__main__":
    main()
