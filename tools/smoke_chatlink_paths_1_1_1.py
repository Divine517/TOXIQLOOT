"""Offline checks for TOXIQLOOT 1.1.1 chat/profession click paths (TOC-loaded only)."""
from pathlib import Path
import re

root = Path(__file__).resolve().parents[1]
toc = (root / "TOXIQLOOT.toc").read_text(encoding="utf-8")
files = []
for line in toc.splitlines():
    line = line.strip()
    if not line or line.startswith("#"):
        continue
    files.append(line.replace("\\", "/"))

forge_active = []
chat_raw = []
for f in files:
    p = root / f
    if not p.exists():
        continue
    t = p.read_text(encoding="utf-8", errors="replace")
    if re.search(r"string\.format\([^\n]*::::::::80", t):
        forge_active.append(f)
    if "ChatEdit_InsertLink(link)" in t and "Items_ChatLink" not in f:
        chat_raw.append(f)

nav3 = (root / "UI/Main-nav3-dyn.lua").read_text(encoding="utf-8")
start = nav3.find('row:SetScript("OnClick"')
end = nav3.find("row.star:SetScript", start)
onclick = nav3[start:end]
assert "InsertRecipeChatLink" in onclick, "recipe chat insert missing"
assert onclick.find("CHATLINK") < onclick.find("ShowProfessionMats"), "CHATLINK must precede mats panel"
assert "InsertItemChatLink" in onclick

chat = (root / "Services/Items_ChatLink.lua").read_text(encoding="utf-8")
assert "SpellChatLink" in chat and "InsertRecipeChatLink" in chat
assert "::::::::80:::::::" not in chat or "string.format" not in chat.split("::::::::80")[0][-40:]

prof = (root / "Services/Profession.lua").read_text(encoding="utf-8")
assert "created <= 0" in prof

nav = (root / "Services/Nav.lua").read_text(encoding="utf-8")
assert "createdItemId" in nav

forever = (root / "Data/ProfessionDB_Forever.lua").read_text(encoding="utf-8", errors="replace")
item0 = len(re.findall(r"itemId\s*=\s*0\b", forever))

print("forge_active", forge_active or "none")
print("chat_raw_direct", chat_raw or "none")
print("forever_itemId_0", item0)
print("OK offline click-path checks")
