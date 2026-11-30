"""Inventory active profession modules + ProfessionRecipeSources_v1."""
from __future__ import annotations

import json
import re
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
CRAFT = ROOT / "Data" / "Crafting"
OUT = ROOT / "docs" / "_inventory_recipe_sources_2026-11-22.json"

TOC = (ROOT / "TOXIQLOOT.toc").read_text(encoding="utf-8", errors="replace")
active_craft = [
    line.strip()
    for line in TOC.splitlines()
    if line.strip().startswith("Data\\Crafting\\") and not line.strip().startswith("#")
]


def spell_ids_in(text: str) -> set[int]:
    return set(map(int, re.findall(r"spellId\s*=\s*(\d+)", text)))


def parse_sources(path: Path) -> dict:
    t = path.read_text(encoding="utf-8")
    by: dict[int, dict] = {}
    for m in re.finditer(r"S\[(\d+)\]\s*=\s*\{\s*([^}]*)\}", t):
        sid = int(m.group(1))
        body = m.group(2)
        kind = re.search(r'kind\s*=\s*"([^"]+)"', body)
        text_m = re.search(r'text\s*=\s*"([^"]*)"', body)
        ib = "isBorrowed=true" in body.replace(" ", "")
        prov = re.search(r'provenance\s*=\s*"([^"]+)"', body)
        vendors = [int(x) for x in re.findall(r"vendors\s*=\s*\{([^}]*)\}", body) for x in re.findall(r"\d+", x)] if "vendors=" in body.replace(" ", "") else []
        # better vendor parse
        vm = re.search(r"vendors\s*=\s*\{([^}]*)\}", body)
        vendors = [int(x) for x in re.findall(r"\d+", vm.group(1))] if vm else []
        tm = re.search(r"trainers\s*=\s*\{([^}]*)\}", body)
        trainers = [int(x) for x in re.findall(r"\d+", tm.group(1))] if tm else []
        dm = re.search(r"drops\s*=\s*\{([^}]*)\}", body)
        drops = [int(x) for x in re.findall(r"\d+", dm.group(1))] if dm else []
        by[sid] = {
            "kind": kind.group(1) if kind else "?",
            "text": text_m.group(1) if text_m else "",
            "isBorrowed": ib,
            "provenance": prov.group(1) if prov else "?",
            "vendors": vendors,
            "trainers": trainers,
            "drops": drops,
        }
    return by


prof_spells: dict[str, set[int]] = {}
for rel in active_craft:
    if "ProfessionRecipeSources" in rel or "ProfessionEffectTags" in rel:
        continue
    p = ROOT / rel.replace("\\", "/")
    if not p.exists():
        continue
    # stem profession id from R:Add
    t = p.read_text(encoding="utf-8")
    mid = re.search(r'id\s*=\s*"([^"]+)"', t)
    pid = mid.group(1) if mid else p.stem
    prof_spells[pid] = spell_ids_in(t)

src_path = CRAFT / "ProfessionRecipeSources_v1.lua"
sources = parse_sources(src_path) if src_path.exists() else {}

all_spells = set()
for s in prof_spells.values():
    all_spells |= s

kinds = Counter()
borrowed = 0
forever_vendor = 0
with_concrete_ids = 0  # has at least one trainer/vendor/drop id
unknown = 0
for sid, row in sources.items():
    kinds[row["kind"]] += 1
    if row["isBorrowed"]:
        borrowed += 1
    if row["provenance"] == "forever_vendor_checked" or row["kind"] == "vendor_forever":
        forever_vendor += 1
    if row["vendors"] or row["trainers"] or row["drops"]:
        with_concrete_ids += 1
    if row["kind"] in ("unknown", "?"):
        unknown += 1

overlap = all_spells & set(sources)
no_source = all_spells - set(sources)

# ProfessionDB forever recipe item map sample
pdb = (ROOT / "Data" / "ProfessionDB_Forever.lua").read_text(encoding="utf-8") if (ROOT / "Data" / "ProfessionDB_Forever.lua").exists() else ""
# F[spell] = { itemId = N, ...
forever_item = {}
for m in re.finditer(r"F\[(\d+)\]\s*=\s*\{([^}]*)\}", pdb):
    sid = int(m.group(1))
    im = re.search(r"itemId\s*=\s*(\d+)", m.group(2))
    if im:
        forever_item[sid] = int(im.group(1))

classic_pdb = (ROOT / "Data" / "ProfessionDB.lua").read_text(encoding="utf-8") if (ROOT / "Data" / "ProfessionDB.lua").exists() else ""
classic_item = {}
# classic may use different table shape
for m in re.finditer(r"\[(\d+)\]\s*=\s*\{([^}]*)\}", classic_pdb[:500000]):
    im = re.search(r"itemId\s*=\s*(\d+)", m.group(2))
    if im:
        classic_item[int(m.group(1))] = int(im.group(1))

per_prof = {}
for pid, spells in sorted(prof_spells.items()):
    has = spells & set(sources)
    kinds_p = Counter(sources[s]["kind"] for s in has if s in sources)
    concrete = sum(1 for s in has if sources[s]["vendors"] or sources[s]["trainers"] or sources[s]["drops"])
    forever_v = sum(1 for s in has if sources[s].get("kind") == "vendor_forever" or sources[s].get("provenance") == "forever_vendor_checked")
    borrowed_p = sum(1 for s in has if sources[s].get("isBorrowed"))
    per_prof[pid] = {
        "recipes": len(spells),
        "with_source_row": len(has),
        "no_source_row": len(spells - set(sources)),
        "concrete_npc_ids_in_row": concrete,
        "forever_vendor_kind": forever_v,
        "borrowed": borrowed_p,
        "kinds": dict(kinds_p),
    }

out = {
    "active_toc_crafting_files": active_craft,
    "profession_recipe_counts": {k: len(v) for k, v in sorted(prof_spells.items())},
    "total_unique_profession_spells": len(all_spells),
    "source_file_rows": len(sources),
    "overlap_spells_with_source_row": len(overlap),
    "spells_without_source_row": len(no_source),
    "source_kinds": dict(kinds),
    "source_isBorrowed_rows": borrowed,
    "source_forever_vendor_related": forever_vendor,
    "source_rows_with_any_npc_id_list": with_concrete_ids,
    "source_unknown_kind": unknown,
    "forever_pdb_itemId_entries": len(forever_item),
    "classic_pdb_itemId_sample_entries": len(classic_item),
    "per_profession": per_prof,
    "notes": [
        "ProfessionRecipeSources_v1 currently stores kind/text + optional trainer/vendor/drop ID lists, not NPC names/zones.",
        "UI Fundort currently prefers loot/drop fundort then falls back to source text labels.",
        "Priority for table A should be defined in final report.",
    ],
}
OUT.write_text(json.dumps(out, indent=2, ensure_ascii=False), encoding="utf-8")
print(json.dumps({k: out[k] for k in (
    "total_unique_profession_spells", "source_file_rows", "overlap_spells_with_source_row",
    "spells_without_source_row", "source_kinds", "source_isBorrowed_rows",
    "source_forever_vendor_related", "source_rows_with_any_npc_id_list",
)}, indent=2, ensure_ascii=False))
print("--- per profession recipes ---")
for k, v in per_prof.items():
    print(f"{k}: recipes={v['recipes']} src={v['with_source_row']} concrete={v['concrete_npc_ids_in_row']} forever_v={v['forever_vendor_kind']}")
