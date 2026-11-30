#!/usr/bin/env python3
"""Static P0 navigation checks on Main.lua / Slash.lua (no WoW client)."""
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
main = (ROOT / "UI" / "Main.lua").read_text(encoding="utf-8")
slash = (ROOT / "Core" / "Slash.lua").read_text(encoding="utf-8")
errors = []

def need(cond, msg):
    if not cond:
        errors.append(msg)

need("self.cat" in main and "UI:SelectCategory(self.cat)" in main, "left click must use self.cat")
need("function() UI:SelectCategory(cat) end" not in main, "loop-closure OnClick still present")
need("function UI:GoBack()" in main, "GoBack missing")
need("function UI:ShowEntryList()" in main, "ShowEntryList missing")
# ShowEntryList must NOT call SelectEntry
show = re.search(r"function UI:ShowEntryList\(\)(.*?)function UI:", main, re.S)
need(show is not None, "ShowEntryList block not found")
if show:
    body = show.group(1)
    need("SelectEntry" not in body, "ShowEntryList still auto-SelectEntry")
    need("entryId = nil" in body or "state.entryId = nil" in body, "ShowEntryList must clear entryId")

need("RegisterSlashCommands" in slash, "RegisterSlashCommands missing")
need('SLASH_TOXIQLOOT1 = "/tox"' in slash, "/tox not registered")
need("PLAYER_LOGIN" in slash, "slash rebind on login missing")
need("Nav-Guard" in main, "category guard missing")

# Alchemy potions must not contain Ragefire oggleflint id
alc = (ROOT / "Data" / "Crafting" / "Alchemy.lua").read_text(encoding="utf-8")
need("272996" not in alc, "Alchemy data contains Ragefire item 272996")
rf = (ROOT / "Data" / "Dungeons" / "Ragefire.lua").read_text(encoding="utf-8")
need("272996" in rf, "Ragefire missing 272996 reference")

print("P0 static checks:", "PASS" if not errors else "FAIL")
for e in errors:
    print(" -", e)
sys.exit(1 if errors else 0)
