"""Remap dungeon *_spyglass_v2.lua group npcId from Spyglass boss-id → contribute npc.
Creates *_spyglass_v3.lua modules (does not overwrite v2). Still candidate trust.
"""
from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
SG = ROOT / "tools" / "_external_data_2026-11-22" / "WoW-Spyglass" / ".contribute" / "data" / "dungeons"
DUN = ROOT / "Data" / "Dungeons"
OUT_JSON = ROOT / "docs" / "_qa_spyglass_module_npc_remap_2026-11-22.json"


def id_to_npc() -> dict[int, int]:
    m: dict[int, int] = {}
    for p in SG.glob("*.json"):
        data = json.loads(p.read_text(encoding="utf-8"))

        def walk(o):
            if isinstance(o, dict):
                if "id" in o and "npc" in o and o["npc"] is not None:
                    m[int(o["id"])] = int(o["npc"])
                for v in o.values():
                    walk(v)
            elif isinstance(o, list):
                for it in o:
                    walk(it)

        walk(data)
    return m


def main() -> None:
    mapping = id_to_npc()
    stats = {"files": [], "mapped": 0, "unmapped": 0, "mapping_size": len(mapping)}
    toc_lines = []
    for p in sorted(DUN.glob("*_spyglass_v2.lua")):
        text = p.read_text(encoding="utf-8")
        mapped_here = 0
        unmapped_here = 0

        def repl(mm: re.Match) -> str:
            nonlocal mapped_here, unmapped_here
            sid = int(mm.group(1))
            real = mapping.get(sid)
            if real is None:
                unmapped_here += 1
                return (
                    f"npcId = {sid},\n"
                    f"      spyglassBossId = {sid},\n"
                    f'      idKind = "spyglass_boss_id_not_npc",'
                )
            mapped_here += 1
            return (
                f"npcId = {real},\n"
                f"      spyglassBossId = {sid},\n"
                f'      idKind = "npc_from_spyglass_contribute",'
            )

        new = re.sub(r"npcId\s*=\s*(\d+)\s*,", repl, text)
        # ensure trust remains candidate
        new = new.replace('npcTrust = "forever_confirmed"', 'npcTrust = "candidate"')
        new = new.replace('npcTrust = "verified"', 'npcTrust = "candidate"')
        # header note
        if "spyglass_v3" not in new[:400]:
            new = (
                "-- Remapped npcId from Spyglass contribute (v3). "
                "npcId=creature when known; spyglassBossId=internal. Still candidate.\n"
                + new
            )
        out = DUN / (p.name.replace("_spyglass_v2.lua", "_spyglass_v3.lua"))
        out.write_text(new, encoding="utf-8")
        toc_lines.append(f"Data\\Dungeons\\{out.name}")
        stats["files"].append(
            {"src": p.name, "dst": out.name, "mapped": mapped_here, "unmapped": unmapped_here}
        )
        stats["mapped"] += mapped_here
        stats["unmapped"] += unmapped_here

    OUT_JSON.write_text(json.dumps(stats, indent=2), encoding="utf-8")
    print(json.dumps({k: stats[k] for k in ("mapping_size", "mapped", "unmapped")}, indent=2))
    print("files", len(stats["files"]))
    # write toc replacement helper list
    (ROOT / "docs" / "_toc_spyglass_v3_lines.txt").write_text("\n".join(toc_lines) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
