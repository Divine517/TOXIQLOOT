# -*- coding: utf-8 -*-
"""Revert misleading PvP v2 activation; fix build_toc for Forever profession overlay."""
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")

# 1) Rebuild TOC via patched build_toc
bt = ROOT / "tools" / "build_toc.py"
text = bt.read_text(encoding="utf-8")
if "ProfessionDB_Forever.lua" not in text:
    text = text.replace(
        "Data\\ProfessionDB.lua\nData\\DropRates.lua\n",
        "Data\\ProfessionDB.lua\nData\\ProfessionDB_Forever.lua\nData\\DropRates.lua\n",
    )
# Skip *_v2.lua and keep original Forever_* modules (v2 name-match was classic false positives)
if "endswith(\"_v2.lua\")" not in text:
    text = text.replace(
        """        for f in sorted(path.glob("*.lua")):
            lines.append(f"Data\\\\{folder}\\\\{f.name}")
""",
        """        for f in sorted(path.glob("*.lua")):
            if f.name.endswith("_v2.lua"):
                continue  # review-only candidates; not auto-loaded
            lines.append(f"Data\\\\{folder}\\\\{f.name}")
""",
    )
bt.write_text(text, encoding="utf-8")
print("patched build_toc.py")

# Run build_toc
import runpy
runpy.run_path(str(bt), run_name="__main__")

# Ensure ProfessionDB_Forever present
for toc in ROOT.glob("*.toc"):
    t = toc.read_text(encoding="utf-8")
    assert "ProfessionDB_Forever.lua" in t, toc
    assert "Forever_Theramore_v2.lua" not in t, toc
    assert "Forever_Darkspear_v2.lua" not in t, toc
    print("OK", toc.name)

# Amend PvP report honesty
rep = ROOT / "docs" / "PVP-FOREVER-ENRICH-2026-11-22.md"
r = rep.read_text(encoding="utf-8")
note = """

## Korrektur (kritisch)

Die Keyword-Treffer (`Medaille von Theramore`, `Armsplinte der Darkspear`, …) sind
**klassische** Theramore/Darkspear-Gegenstände (niedrige Item-IDs), **keine**
Forever-Insel-PvP-Belohnungen (Darkspear-Räuber / Expeditionskorps).

Daher:
- `*_v2.lua` bleibt nur als Review-Artefakt.
- TOC lädt weiterhin die bisherigen Forever-PvP-Module (manuelle high-ID Listen).
- ForeverArmor/Weapons/Mounts/Insignia bleiben **unvollständig**.
"""
if "Korrektur (kritisch)" not in r:
    rep.write_text(r + note, encoding="utf-8")
    print("amended PvP report")
