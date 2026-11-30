"""Probe CommunityVendors costs (offline, read-only)."""
import collections
import pathlib
import re

root = pathlib.Path(__file__).resolve().parents[1]
tb = root / "tools/_external_data_2026-11-22/Tradebook-Data"
t = (tb / "CommunityVendors.lua").read_text(encoding="utf-8")
print("233998:", re.findall(r"\[233998\]=\{[^{}]*\}", t)[:3])
print("274393:", re.findall(r"\[274393\]=\{[^{}]*\}", t)[:3])
print("currencies:", collections.Counter(re.findall(r'c="([a-z]+:\d+)', t)))
print("item-cost:", re.findall(r'c="item[^"]*"', t)[:5])
print("p+c:", re.findall(r"\[\d+\]=\{p=\d+[^{}]*c=[^{}]*\}", t)[:5])
for f in tb.glob("*.lua"):
    s = f.read_text(encoding="utf-8", errors="ignore")
    for m in re.finditer(r"3402", s):
        print(f.name, s[max(0, m.start() - 120): m.start() + 80].replace("\n", " "))
        break
