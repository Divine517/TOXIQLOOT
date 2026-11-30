# -*- coding: utf-8 -*-
"""Rewrite Spyglass verified bindings to use entryId\\0groupId keys matching Safe.lua."""
from __future__ import annotations

import json
import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
SRC = ROOT / "Data" / "BossNpcBindings_Verified_Spyglass_v2.lua"
DOC = ROOT / "docs" / "_spyglass_merge_v2_2026-11-22.json"

text = SRC.read_text(encoding="utf-8")
# Parse V["a/b"] = { npcId = N, ...}
rows = []
for m in re.finditer(
    r'V\["([^"/]+)/([^"]+)"\]\s*=\s*\{([^}]+)\}',
    text,
):
    entry, group, body = m.group(1), m.group(2), m.group(3)
    npc = int(re.search(r"npcId\s*=\s*(\d+)", body).group(1))
    gn = re.search(r'groupName\s*=\s*("(?:\\.|[^"])*")', body)
    gname = json.loads(gn.group(1)) if gn else group
    rows.append((entry, group, npc, gname))

lines = [
    "--[[",
    "  Verified Boss NPC bindings from Spyglass MIT (positive NPC ids only).",
    "  Key format: entryId .. \"\\0\" .. groupId (matches Services/BossNpcBindings_Safe.lua)",
    "  tools/fix_spyglass_bindings_keys_v2.py",
    "]]",
    "",
    "local _, ns = ...",
    "ns.BossNpcBindings = ns.BossNpcBindings or {}",
    "ns.BossNpcBindings.verified = ns.BossNpcBindings.verified or { byGroup = {} }",
    "local V = ns.BossNpcBindings.verified.byGroup",
    "",
]
for entry, group, npc, gname in rows:
    key_lua = f'{entry}\\0{group}'
    lines.append(f'V["{key_lua}"] = {{')
    lines.append(f"  npcId = {npc},")
    lines.append('  status = "verified",')
    lines.append('  trust = "forever_confirmed",')
    lines.append('  source = "spyglass",')
    lines.append(f"  groupName = {json.dumps(gname, ensure_ascii=False)},")
    lines.append("}")
lines.append("")
SRC.write_text("\n".join(lines), encoding="utf-8")
print("rewrote", len(rows), "bindings")
