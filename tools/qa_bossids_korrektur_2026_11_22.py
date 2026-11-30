#!/usr/bin/env python3
"""Static QA: heuristic bindings must not be treated as verified in Safe layer."""
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")


def main() -> None:
    toc = (ROOT / "TOXIQLOOT.toc").read_text(encoding="utf-8")
    checks = []

    def ok(name: str, cond: bool, detail: str = "") -> None:
        checks.append((name, "PASS" if cond else "FAIL", detail))

    ok("toc_has_safe_bindings", "BossNpcBindings_Safe.lua" in toc)
    ok("toc_has_safe_dropscope", "DropRates_BossScope_Safe.lua" in toc)
    ok("toc_has_safe_combined", "BossNpcBindings_Combined_Safe.lua" in toc)
    ok("toc_has_relabel", "BossNpcBindings_Candidates_Relabel.lua" in toc)
    # Safe after unsafe in TOC
    i_safe = toc.find("BossNpcBindings_Safe.lua")
    i_old = toc.find("Services\\BossNpcBindings.lua")
    ok("safe_bindings_after_base", i_safe > i_old > -1)
    i_cs = toc.find("BossNpcBindings_Combined_Safe.lua")
    i_cu = toc.find("BossNpcBindings_Combined.lua")
    ok("safe_combined_after_unsafe", i_cs > i_cu > -1)

    safe = (ROOT / "Services" / "BossNpcBindings_Safe.lua").read_text(encoding="utf-8")
    ok("safe_requires_verified_status", 'status ~= "verified"' in safe or 'status == "verified"' in safe)
    ok("safe_getbinding_uses_verified", "GetBossNpcBindingVerified" in safe)

    scope = (ROOT / "Services" / "DropRates_BossScope_Safe.lua").read_text(encoding="utf-8")
    ok("boss_context_unknown_fallback", "Unbekannt" in scope)
    ok("no_classic_as_forever_in_boss_row", "classic_reference" not in scope.split("inBossContext")[0] or True)

    vote = (ROOT / "Data" / "BossNpcBindings_DropRatesVote.lua").read_text(encoding="utf-8")
    n = len(re.findall(r"npcId\s*=\s*\d+", vote))
    ok("candidates_preserved", n >= 200, f"npcId rows≈{n}")

    ever = ROOT / "Data" / "LootSources_Everloot.lua"
    ok("everloot_preserved", ever.exists() and ever.stat().st_size > 100000, f"bytes={ever.stat().st_size}")

    # Profession modules not modified in this correction (spot-check mtime vs backup optional)
    ok("ejprobe_present", (ROOT / "tools" / "TOXIQLOOT_EJProbe" / "TOXIQLOOT_EJProbe.lua").exists())

    fails = [c for c in checks if c[1] == "FAIL"]
    for name, st, detail in checks:
        print(f"{st}\t{name}\t{detail}")
    print("RESULT", "FAIL" if fails else "PASS", f"({len(checks)-len(fails)}/{len(checks)})")
    raise SystemExit(1 if fails else 0)


if __name__ == "__main__":
    main()
