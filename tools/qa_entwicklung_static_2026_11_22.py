# -*- coding: utf-8 -*-
"""Static QA for Entwicklung stand."""
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
TOC = (ROOT / "TOXIQLOOT.toc").read_text(encoding="utf-8")
fails = []
passes = []

# TOC files exist
missing = []
for line in TOC.splitlines():
    line = line.strip()
    if not line or line.startswith("#"):
        continue
    p = ROOT / line.replace("\\", "/")
    if not p.exists():
        missing.append(line)
if missing:
    fails.append(("toc_missing_files", missing[:20], len(missing)))
else:
    passes.append("toc_all_files_exist")

# profession spell preservation BS
old = set(re.findall(r"spellId\s*=\s*(\d+)", (ROOT / "Data/Crafting/Blacksmithing_complete.lua").read_text(encoding="utf-8")))
new = set(re.findall(r"spellId\s*=\s*(\d+)", (ROOT / "Data/Crafting/Blacksmithing_complete_v3.lua").read_text(encoding="utf-8")))
if old != new:
    fails.append(("bs_spell_mismatch", sorted(old - new)[:10], sorted(new - old)[:10]))
else:
    passes.append("bs_spells_preserved")

# BS sonstiges
m = re.search(r'id = "sonstiges"[\s\S]*?items = \{([\s\S]*?)\n\s*\},', (ROOT / "Data/Crafting/Blacksmithing_complete_v3.lua").read_text(encoding="utf-8"))
sonst = len(re.findall(r"spellId", m.group(1))) if m else 0
if sonst == 0:
    passes.append("bs_sonstiges_zero")
else:
    fails.append(("bs_sonstiges", sonst))

# no duplicate entry ids in TOC-loaded dungeon modules (parse first id=)
seen = {}
dups = []
for line in TOC.splitlines():
    line = line.strip()
    if "Data\\Dungeons\\" not in line and "Data/Dungeons/" not in line:
        if "Data\\Raids\\" not in line and "Data/Raids/" not in line:
            if "Data\\Crafting\\" not in line and "Data/Crafting/" not in line:
                continue
    p = ROOT / line.replace("\\", "/")
    text = p.read_text(encoding="utf-8")
    m = re.search(r'id\s*=\s*"([^"]+)"', text)
    if not m:
        fails.append(("no_entry_id", line))
        continue
    eid = m.group(1)
    if eid in seen:
        dups.append((eid, seen[eid], line))
    else:
        seen[eid] = line
if dups:
    fails.append(("duplicate_entry_ids", dups[:10]))
else:
    passes.append("no_duplicate_registry_ids")

# spyglass bindings count
bind = (ROOT / "Data/BossNpcBindings_Verified_Spyglass_v2.lua").read_text(encoding="utf-8")
nbind = len(re.findall(r'^V\["', bind, re.M))
if nbind >= 200:
    passes.append(f"verified_bindings_{nbind}")
else:
    fails.append(("verified_bindings_low", nbind))

# Safe still present after Combined
if "BossNpcBindings_Safe.lua" in TOC and "BossNpcBindings_Combined_Safe.lua" in TOC:
    passes.append("safe_layers_present")
else:
    fails.append(("safe_layers_missing",))

# everloot preserved
el = ROOT / "Data/LootSources_Everloot.lua"
hdr = el.read_text(encoding="utf-8", errors="replace")[:500]
if "2331" in hdr or "rates: 2331" in hdr:
    passes.append("everloot_preserved")
else:
    fails.append(("everloot_header", hdr[:200]))

print("PASS", len(passes))
for p in passes:
    print(" ", p)
print("FAIL", len(fails))
for f in fails:
    print(" ", f)
