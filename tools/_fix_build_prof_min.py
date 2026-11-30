from pathlib import Path

p = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT\tools\build_professiondb_forever.py")
t = p.read_text(encoding="utf-8")
old = """    # Fix min skill: prefer TrivialSkillLineRankLow as yellow, and use it as min when MinSkillLineRank==1
    for sid, row in rows.items():
        if row[\"min\"] == 1 and row[\"yellow\"] > 1:
            row[\"min\"] = max(1, row[\"yellow\"] - 40)  # approximate learn band; mark estimated below
"""
new = """    # Keep client MinSkillLineRank as-is. Trainer learn ranks are often 1 in DB2
    # (unknown / not stored); do not invent orange thresholds.
"""
if old not in t:
    raise SystemExit("block not found")
p.write_text(t.replace(old, new), encoding="utf-8")
print("ok")
