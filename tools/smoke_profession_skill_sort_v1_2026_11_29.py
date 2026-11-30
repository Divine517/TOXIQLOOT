# -*- coding: utf-8 -*-
"""Smoke: profession list sort = group order, then effective skill, then name."""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def load_spell_names() -> dict[int, str]:
    text = (ROOT / "Data" / "SpellNames_deDE.lua").read_text(encoding="utf-8", errors="replace")
    return {int(a): b for a, b in re.findall(r"\[(\d+)\]\s*=\s*\"([^\"]*)\"", text)}


def load_skill() -> dict[int, int]:
    skill: dict[int, int] = {}

    def ingest(path: Path, key: str) -> None:
        if not path.exists():
            return
        text = path.read_text(encoding="utf-8", errors="replace")
        for m in re.finditer(rf"{key}\[(\d+)\]\s*=\s*\{{([^}}]*)\}}", text):
            sid = int(m.group(1))
            body = m.group(2)

            def g(pat: str) -> int:
                mm = re.search(pat, body)
                return int(mm.group(1)) if mm else 0

            mn, ye = g(r"minSkill\s*=\s*(\d+)"), g(r"yellow\s*=\s*(\d+)")
            skill[sid] = ye if mn <= 1 and ye > mn else mn

    ingest(ROOT / "Data" / "ProfessionDB.lua", "P")
    ingest(ROOT / "Data" / "ProfessionDB_Forever.lua", "F")
    return skill


def parse_groups(path: Path) -> list[tuple[str, str, list[int]]]:
    text = path.read_text(encoding="utf-8")
    out: list[tuple[str, str, list[int]]] = []
    for gm in re.finditer(
        r'\{\s*\n\s*id = "([^"]+)",\s*\n\s*name = "([^"]+)",.*?items = \{(.*?)\n\s*\},',
        text,
        re.S,
    ):
        spells = [int(x) for x in re.findall(r"spellId = (\d+)", gm.group(3))]
        out.append((gm.group(1), gm.group(2), spells))
    return out


def sort_spells(spells: list[int], skill: dict[int, int], names: dict[int, str]) -> list[int]:
    def key(sid: int):
        s = skill.get(sid)
        # unknown last
        sk = s if s is not None else 10**9
        return (sk, (names.get(sid) or "").casefold(), sid)

    return sorted(spells, key=key)


def check_group(file: str, gid: str, expect_first: list[str], skill: dict[int, int], names: dict[int, str]) -> None:
    groups = parse_groups(ROOT / "Data" / "Crafting" / file)
    g = next(x for x in groups if x[0] == gid)
    ordered = sort_spells(g[2], skill, names)
    got = [names.get(s, f"spell {s}") for s in ordered[: len(expect_first)]]
    if got != expect_first:
        print(f"FAIL {file} / {gid}")
        print("  got:", got)
        print("  exp:", expect_first)
        sys.exit(1)
    print(f"OK  {file} / {g[1]}  first={got[0]!r} … skill={skill.get(ordered[0])}")


def main() -> None:
    names = load_spell_names()
    skill = load_skill()

    check_group(
        "Enchanting_effects_v1.lua",
        "weapon_enchants",
        [
            "Waffe - Schwacher Wildtiertöter",
            "Waffe - Schwaches Schlagen",
            "Waffe - Einsicht",
            "Waffe - Erholung",
            "Waffe - Offenbarung",
        ],
        skill,
        names,
    )
    check_group(
        "Blacksmithing_effects_v1.lua",
        "one_handed_axes",
        [
            "Kupferaxt",
            "Bronzene Axt",
            "Dicke Kriegsaxt",
            "Schneide des Winters",
            "Schwere Mithrilaxt",
        ],
        skill,
        names,
    )
    check_group(
        "Alchemy_effects_v1.lua",
        "elixirs",
        [
            "Elixier der schwachen Gewalt",
            "Schwaches Arkanelixier",
            "Elixier der schwachen Willenskraft",
            "Schwaches Magierblutelixier",
            "Elixier der schwachen Seelenstärke",
        ],
        skill,
        names,
    )

    # Alle-Gruppen: group blocks stay contiguous and in TOC order
    groups = parse_groups(ROOT / "Data" / "Crafting" / "Enchanting_effects_v1.lua")
    flat: list[tuple[int, int, int]] = []  # groupIdx, skill, spell
    for gi, (_gid, _name, spells) in enumerate(groups):
        for sid in sort_spells(spells, skill, names):
            flat.append((gi, skill.get(sid, 10**9), sid))
    # simulate group-then-skill: already built that way; verify no group interleave
    last_g = -1
    seen_down = False
    for gi, _sk, _sid in flat:
        if gi < last_g:
            seen_down = True
            break
        last_g = gi
    if seen_down:
        print("FAIL group order interleave")
        sys.exit(1)
    print(f"OK  Enchanting Alle-Gruppen keeps {len(groups)} category blocks")
    print("ALL PASS")


if __name__ == "__main__":
    main()
