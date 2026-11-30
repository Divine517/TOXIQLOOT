#!/usr/bin/env python3
"""Convert AtlasLoot droprate.lua → TOXIQLOOT Data/DropRates.lua (item → rates)."""
from __future__ import annotations

import re
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SRC = Path(
    r"E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns"
    r"\AtlasLootClassic_DungeonsAndRaids\droprate.lua"
)
OUT = ROOT / "Data" / "DropRates.lua"

NPC_BLOCK = re.compile(r"\[(\d+)\]\s*=\s*\{([^}]+)\}")


def main() -> int:
    text = SRC.read_text(encoding="utf-8", errors="replace")
    by_item: dict[int, list[tuple[int, float]]] = defaultdict(list)
    for m in NPC_BLOCK.finditer(text):
        npc = int(m.group(1))
        body = m.group(2)
        for im in re.finditer(r"\[(\d+)\]\s*=\s*([0-9.]+)", body):
            item = int(im.group(1))
            rate = float(im.group(2))
            by_item[item].append((npc, rate))

    lines = [
        "--[[ Auto-converted from AtlasLoot Classic Forever droprate.lua (GPLv2). ]]",
        "-- Rates are per NPC source; UI shows source-aware values when possible.",
        "local _, ns = ...",
        "ns.DropRates = ns.DropRates or {}",
        "local D = {}",
        "ns.DropRates.byItem = D",
        "",
    ]
    for item, rows in sorted(by_item.items()):
        parts = ", ".join(f"{{{npc}, {rate}}}" for npc, rate in rows)
        lines.append(f"D[{item}] = {{ {parts} }}")
    lines.append("")
    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"wrote {OUT.name}: {len(by_item)} items")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
