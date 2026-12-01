# Smoke: ItemRowAside helper presence + TOC wiring + Nav3 call site
from pathlib import Path

root = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
checks = []

aside = root / "Services" / "ItemRowAside_v1.lua"
checks.append(("aside_file", aside.is_file()))
if aside.is_file():
    t = aside.read_text(encoding="utf-8", errors="replace")
    checks.append(("fn_GetItemRowAsideDisplay", "GetItemRowAsideDisplay" in t))
    checks.append(("boss_unknown_guard", "inBossContext" in t and "Unbekannt" in t))
    checks.append(("no_wowhead_import", "wowhead.com" not in t.lower()))

for toc_name in ("TOXIQLOOT_Forever.toc", "TOXIQLOOT.toc"):
    toc = (root / toc_name).read_text(encoding="utf-8", errors="replace")
    checks.append((f"toc_{toc_name}", "ItemRowAside_v1.lua" in toc))

nav = (root / "UI" / "Main-nav3-dyn.lua").read_text(encoding="utf-8", errors="replace")
checks.append(("nav3_uses_aside", "GetItemRowAsideDisplay" in nav))
checks.append(("nav3_aside_width", "SetWidth(96)" in nav))

doc = root / "docs" / "WH-DE-EN-DROP-PCT-QUELLENVERGLEICH-2026-11-30.md"
checks.append(("wh_compare_doc", doc.is_file()))

ok = all(v for _, v in checks)
for name, v in checks:
    print(("PASS" if v else "FAIL"), name)
print("OVERALL", "PASS" if ok else "FAIL")
raise SystemExit(0 if ok else 1)
