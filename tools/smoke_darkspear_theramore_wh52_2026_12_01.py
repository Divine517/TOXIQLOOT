from pathlib import Path
import re

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
checks = []

for name, n_expect, junk in [
    ("Forever_Darkspear_wh52_2026_12_01.lua", 52, [4132, 4133, 18146, 20495]),
    ("Forever_Theramore_wh52_2026_12_01.lua", 52, [5078, 5896, 279825]),
]:
    p = ROOT / "Data" / "PvP" / name
    t = p.read_text(encoding="utf-8")
    ids = [int(x) for x in re.findall(r"itemId\s*=\s*(\d+)", t)]
    checks.append((f"{name}_exists", p.is_file()))
    checks.append((f"{name}_count", len(ids) == n_expect and len(set(ids)) == n_expect))
    checks.append((f"{name}_no_junk", not any(j in ids for j in junk)))
    checks.append((f"{name}_groups", all(g in t for g in ("Freundlich", "Wohlwollend", "Respektvoll", "Ehrfürchtig"))))
    checks.append((f"{name}_confirmed", 'status = "confirmed"' in t))

for toc_name in ("TOXIQLOOT_Forever.toc", "TOXIQLOOT.toc"):
    toc = (ROOT / toc_name).read_text(encoding="utf-8")
    checks.append((f"toc_ds_{toc_name}", "Forever_Darkspear_wh52_2026_12_01.lua" in toc))
    checks.append((f"toc_th_{toc_name}", "Forever_Theramore_wh52_2026_12_01.lua" in toc))
    # last-wins: wh52 after complete
    if "Forever_Darkspear_complete.lua" in toc and "Forever_Darkspear_wh52_2026_12_01.lua" in toc:
        checks.append(
            (
                f"order_ds_{toc_name}",
                toc.index("Forever_Darkspear_complete.lua") < toc.index("Forever_Darkspear_wh52_2026_12_01.lua"),
            )
        )

ok = all(v for _, v in checks)
for name, v in checks:
    print(("PASS" if v else "FAIL"), name)
print("OVERALL", "PASS" if ok else "FAIL")
raise SystemExit(0 if ok else 1)
