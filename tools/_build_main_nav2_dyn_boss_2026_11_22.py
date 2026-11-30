#!/usr/bin/env python3
"""Create UI/Main-nav2-dyn-boss.lua from Main-nav2-dyn-pct.lua with boss-scoped %."""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "UI" / "Main-nav2-dyn-pct.lua"
OUT = ROOT / "UI" / "Main-nav2-dyn-boss.lua"

OLD = """        local drop = ns.GetDropChanceDisplay and ns:GetDropChanceDisplay(data.itemId, { showUnknown = true, allowClassic = true })
          or ns:GetDropRateText(data.itemId)"""

NEW = """        local drop = ns.GetDropChanceDisplay and ns:GetDropChanceDisplay(data.itemId, {
          showUnknown = true,
          allowClassic = true,
          entryId = data.entryId or state.entryId,
          groupId = data.groupId or state.groupId,
          groupName = data.groupName,
        }) or ns:GetDropRateText(data.itemId)"""


def main() -> None:
    text = SRC.read_text(encoding="utf-8")
    if OLD not in text:
        raise SystemExit("drop block not found in pct UI")
    text = text.replace(OLD, NEW, 1)
    header = (
        "--[[\n"
        "  TOXIQLOOT UI – drop % with boss-scoped Everloot binding when entry/group known.\n"
        "  Generated from Main-nav2-dyn-pct.lua\n"
        "]]\n"
    )
    OUT.write_text(header + text, encoding="utf-8")
    print("Wrote", OUT)


if __name__ == "__main__":
    main()
