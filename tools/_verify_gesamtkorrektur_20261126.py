# -*- coding: utf-8 -*-
import json
import re
from collections import Counter
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
craft = ROOT / "Data" / "Crafting"


def catch_counts():
    out = Counter()
    for p in craft.glob("*_effects_v1.lua"):
        t = p.read_text(encoding="utf-8")
        for gm in re.finditer(
            r'name\s*=\s*"([^"]*(?:unbekannt|Weitere Rezepte|ohne Kategorie)[^"]*)"(.*?)(?=\n\s*\{\s*id\s*=|\n\s*\},\s*\n\s*\})',
            t,
            re.S | re.I,
        ):
            body = gm.group(2)
            out[p.stem.replace("_effects_v1", "")] += len(re.findall(r"spellId\s*=\s*\d+", body))
    return out


def find_spells(sids):
    hits = {s: [] for s in sids}
    for p in craft.glob("*_effects_v1.lua"):
        t = p.read_text(encoding="utf-8")
        for s in sids:
            if re.search(rf"spellId\s*=\s*{s}\b", t):
                hits[s].append(p.name)
    return hits


def forever_rows(sids):
    t = (ROOT / "Data" / "ProfessionDB_Forever.lua").read_text(encoding="utf-8")
    out = {}
    for s in sids:
        m = re.search(rf"F\[{s}\]\s*=\s*\{{([^}}]*)\}}", t)
        out[s] = m.group(0) if m else None
    return out


def main():
    catch = catch_counts()
    lw6 = [16650, 16661, 16728, 16746, 23628, 23629]
    report = {
        "catchall": dict(catch),
        "catchall_sum": sum(catch.values()),
        "lw6_files": find_spells(lw6),
        "lw6_forever": forever_rows(lw6),
        "specs_data": (craft / "ProfessionSpecs_v1.lua").exists(),
        "specs_service": (ROOT / "Services" / "ProfessionSpecs.lua").exists(),
        "toc_has_specs": "ProfessionSpecs" in (ROOT / "TOXIQLOOT.toc").read_text(encoding="utf-8"),
        "forever_first": "forever then" in (ROOT / "Services" / "Profession.lua").read_text(encoding="utf-8").lower()
        or "if forever then return forever" in (ROOT / "Services" / "Profession.lua").read_text(encoding="utf-8"),
        "total_effect_spells": sum(
            len(re.findall(r"spellId\s*=\s*\d+", p.read_text(encoding="utf-8")))
            for p in craft.glob("*_effects_v1.lua")
        ),
        "forever_F_count": len(re.findall(r"^F\[\d+\]\s*=", (ROOT / "Data" / "ProfessionDB_Forever.lua").read_text(encoding="utf-8"), re.M)),
    }
    prof = (ROOT / "Services" / "Profession.lua").read_text(encoding="utf-8")
    report["forever_first"] = "if forever then return forever" in prof
    path = ROOT / "docs" / "_verify_gesamtkorrektur_20261126.json"
    path.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")
    print(json.dumps(report, indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()
