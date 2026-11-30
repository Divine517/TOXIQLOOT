from pathlib import Path
import re
t = Path(r"E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\ForeverDungeonJournal\Data\Dungeons.lua").read_text(encoding="utf-8", errors="replace")
a = re.findall(r'^\s{4}\["([^"]+)"\]\s*=\s*\{', t, re.M)
b = re.findall(r'^DB\["([^"]+)"\]\s*=\s*\{', t, re.M)
c = re.findall(r'DB\["([^"]+)"\]\s*=\s*\{', t)
print("indent4", len(a), a)
print("DB line", len(b), b[:20], "... total", len(b))
print("DB any", len(c))
print("unique DB", len(set(c)))
for name in sorted(set(c)):
    print(" ", name)
