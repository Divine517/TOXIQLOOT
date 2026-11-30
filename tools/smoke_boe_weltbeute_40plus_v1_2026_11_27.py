# -*- coding: utf-8 -*-
"""Offline smoke for BoEWeltbeute_40plus_v1 wiring."""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
PASS = FAIL = 0


def check(name: str, ok: bool, detail: str = "") -> None:
    global PASS, FAIL
    if ok:
        PASS += 1
        print(f"PASS  {name}" + (f" — {detail}" if detail else ""))
    else:
        FAIL += 1
        print(f"FAIL  {name}" + (f" — {detail}" if detail else ""))


def main() -> int:
    lua = ROOT / "Data" / "World" / "BoEWeltbeute_40plus_v1.lua"
    wb = ROOT / "Data" / "World" / "WorldBosses.lua"
    old = ROOT / "Data" / "World" / "BoEWeltbeute.lua"
    text = lua.read_text(encoding="utf-8")
    ids = [int(x) for x in re.findall(r"itemId = (\d+)", text)]
    uniq = set(ids)
    wb_ids = set(int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", wb.read_text(encoding="utf-8")))

    check("file exists", lua.exists())
    check("old file kept on disk", old.exists())
    check("unique 140", len(uniq) == 140, str(len(uniq)))
    check("no dupes", len(ids) == len(uniq))
    check("no WB overlap", len(uniq & wb_ids) == 0)
    check("WB still 62", len(wb_ids) == 62)
    check("id BoEWeltbeute", 'id = "BoEWeltbeute"' in text)
    check("category world", 'category = "world"' in text)
    check("level { 2 }", "level = { 2 }" in text)

    for name in (
        "Einhandwaffen",
        "Zweihandwaffen",
        "Distanzwaffen & Schilde",
        "Schmuck · Finger · Hals",
        "Ausrüstung",
    ):
        check(f"group {name}", f'name = "{name}"' in text)

    # sorted by req within first group: parse comments -- req N
    def group_reqs(gid: str) -> list[int]:
        m = re.search(
            rf'id = "{gid}",.*?items = \{{(.*?)\n      \}},',
            text,
            re.S,
        )
        if not m:
            return []
        return [int(x) for x in re.findall(r"-- req (\d+)", m.group(1))]

    for gid in ("einhand", "zweihand", "distanz_schild", "schmuck", "ausruestung"):
        reqs = group_reqs(gid)
        check(f"sorted {gid}", reqs == sorted(reqs) and len(reqs) > 0, f"n={len(reqs)}")

    # counts
    check("einhand 29", len(group_reqs("einhand")) == 29)
    check("zweihand 23", len(group_reqs("zweihand")) == 23)
    check("distanz 18", len(group_reqs("distanz_schild")) == 18)
    check("schmuck 18", len(group_reqs("schmuck")) == 18)
    check("ausruestung 52", len(group_reqs("ausruestung")) == 52)

    for toc_name in ("TOXIQLOOT.toc", "TOXIQLOOT_Forever.toc"):
        t = (ROOT / toc_name).read_text(encoding="utf-8")
        check(f"{toc_name} loads v1", "Data\\World\\BoEWeltbeute_40plus_v1.lua" in t)
        active_old = [
            ln
            for ln in t.splitlines()
            if re.search(r"Data\\World\\BoEWeltbeute\.lua\s*$", ln)
            and not ln.strip().startswith("#")
        ]
        check(f"{toc_name} old inactive", active_old == [], str(active_old))
        check(f"{toc_name} WB active", "Data\\World\\WorldBosses.lua" in t)

    nav = (ROOT / "UI" / "Main-nav3-dyn.lua").read_text(encoding="utf-8")
    check("Nav3 world tree", 'e.category == "world"' in nav)

    print()
    print(f"RESULT  pass={PASS} fail={FAIL}")
    return 1 if FAIL else 0


if __name__ == "__main__":
    sys.exit(main())
