# -*- coding: utf-8 -*-
from pathlib import Path
import re

p = Path(r"C:\Users\Divin\WoW Addon\_research\forever-db\ForeverDB\ForeverDB_3.lua")
text = p.read_text(encoding="utf-8", errors="replace")

# Find table section headers / assignments
for m in re.finditer(r'^t\["([A-Za-z0-9_]+)"\]\s*=', text, re.M):
    print("KEY", m.group(1), "at", m.start())

# Also keys without quotes
for m in re.finditer(r"^--\s*([A-Za-z0-9_]+)", text, re.M):
    if m.group(1).lower() in ("sla", "ieff", "seff", "item", "skill"):
        print("COMMENT", m.group(0), "at", m.start())

# Context around first occurrence of known forever spell as sla-like
i = text.find("t[1248500]={{333")
print("\nCONTEXT sla-like:")
print(text[max(0, i - 400) : i + 200])

# Find where table switches - look for patterns before t[1248500]
# Find assignment that owns this - walk backwards for t["sla"] or similar
chunk = text[max(0, i - 5000) : i]
keys = list(re.finditer(r't\["([^"]+)"\]\s*=\s*\{', chunk))
print("\nNearby keys before 1248500:")
for k in keys[-5:]:
    print(" ", k.group(1), "at relative", k.start())

# Spell reagents? Search SpellReagents pattern
for needle in ["SpellReagents", "reagents", "mats", 't["reag"]', 't["sr"]']:
    j = text.find(needle)
    print("needle", needle, j)

# Sample seff / ieff for 1248500
for sid in (1248500, 1259349):
    print(f"\n=== all refs to {sid} ===")
    for m in re.finditer(rf".{{0,60}}{sid}.{{0,80}}", text):
        print(m.group(0))
