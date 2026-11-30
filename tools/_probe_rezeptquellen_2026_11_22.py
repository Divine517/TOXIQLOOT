"""Probe: top-level keys of ForeverDB_Locales per locale + sizes (read-only)."""
import re
from pathlib import Path

P = Path(r"C:\Users\Divin\WoW Addon\_research\forever-db\ForeverDB_Locales\ForeverDB_Locales.lua")
t = P.read_text(encoding="utf-8")


def top_keys(loc: str):
    s = t.find('t["%s"]={' % loc)
    i = s + len('t["%s"]={' % loc)
    depth = 1
    keys = []
    n = len(t)
    while depth > 0 and i < n:
        c = t[i]
        if c == "{":
            if depth == 1:
                m = re.search(r"(\w+)=$", t[max(0, i - 30):i])
                keys.append((m.group(1) if m else "?", i))
            depth += 1
        elif c == "}":
            depth -= 1
        elif c == '"':
            j = i + 1
            while t[j] != '"':
                j += 2 if t[j] == "\\" else 1
            i = j
        i += 1
    return keys


for loc in ("deDE", "enUS"):
    ks = top_keys(loc)
    print(loc, [k for k, _ in ks])
    for k, pos in ks:
        if k == "npc":
            print("  npc sample:", t[pos:pos + 300])
print("tail:", t[-600:])
