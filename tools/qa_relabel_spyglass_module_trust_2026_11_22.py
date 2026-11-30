# -*- coding: utf-8 -*-
"""Downgrade npcTrust in all *_spyglass_v2.lua modules from forever_confirmed → candidate."""
from __future__ import annotations

from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT\Data\Dungeons")
n = 0
for p in ROOT.glob("*spyglass_v2.lua"):
    text = p.read_text(encoding="utf-8")
    new = text.replace('npcTrust = "forever_confirmed"', 'npcTrust = "candidate"')
    new = new.replace('npcProvenance = "spyglass"', 'npcProvenance = "spyglass",\n      npcNote = "name-match only; not independently verified",')
    # avoid double npcNote if re-run
    while 'npcNote = "name-match only; not independently verified",\n      npcNote =' in new:
        new = new.replace(
            'npcNote = "name-match only; not independently verified",\n      npcNote = "name-match only; not independently verified",',
            'npcNote = "name-match only; not independently verified",',
        )
    if new != text:
        p.write_text(new, encoding="utf-8")
        n += 1
print("relabeled_files", n)
