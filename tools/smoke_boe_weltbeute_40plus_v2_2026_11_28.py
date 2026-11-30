# -*- coding: utf-8 -*-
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
    lua = ROOT / "Data" / "World" / "BoEWeltbeute_40plus_v2.lua"
    text = lua.read_text(encoding="utf-8")
    wb = set(
        int(x)
        for x in re.findall(
            r"itemId\s*=\s*(\d+)",
            (ROOT / "Data" / "World" / "WorldBosses.lua").read_text(encoding="utf-8"),
        )
    )

    check("file exists", lua.exists())
    check("entry BoEEpisch", 'id = "BoEEpisch"' in text and 'name = "BoE Episch"' in text)
    check("entry BoESelten", 'id = "BoESelten"' in text and 'name = "BoE Selten"' in text)
    check("no single BoEWeltbeute id", 'id = "BoEWeltbeute"' not in text)

    epic_ids = set()
    rare_ids = set()
    cur = None
    for line in text.splitlines():
        if 'id = "BoEEpisch"' in line:
            cur = "epic"
        elif 'id = "BoESelten"' in line:
            cur = "rare"
        m = re.search(r"itemId = (\d+)", line)
        if m and cur == "epic":
            epic_ids.add(int(m.group(1)))
        elif m and cur == "rare":
            rare_ids.add(int(m.group(1)))

    check("epic count 43", len(epic_ids) == 43, str(len(epic_ids)))
    check("rare count 97", len(rare_ids) == 97, str(len(rare_ids)))
    check("no epic/rare overlap", len(epic_ids & rare_ids) == 0)
    check("no WB overlap", len((epic_ids | rare_ids) & wb) == 0)
    check("total 140", len(epic_ids | rare_ids) == 140)

    for name in (
        "Einhandwaffen",
        "Zweihandwaffen",
        "Distanzwaffen & Schilde",
        "Schmuck · Finger · Hals",
        "Ausrüstung",
    ):
        check(f"group name {name} x2", text.count(f'name = "{name}"') == 2)

    for toc_name in ("TOXIQLOOT.toc", "TOXIQLOOT_Forever.toc"):
        t = (ROOT / toc_name).read_text(encoding="utf-8")
        check(f"{toc_name} loads v2", "Data\\World\\BoEWeltbeute_40plus_v2.lua" in t)
        active_v1 = [
            ln
            for ln in t.splitlines()
            if "BoEWeltbeute_40plus_v1.lua" in ln and not ln.strip().startswith("#")
        ]
        check(f"{toc_name} v1 inactive", active_v1 == [])

    print(f"\nRESULT  pass={PASS} fail={FAIL}")
    return 1 if FAIL else 0


if __name__ == "__main__":
    sys.exit(main())
