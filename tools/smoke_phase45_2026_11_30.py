# Smoke Phase 4+5: aside, AH browse wrap, created index, nav3 wiring, TOC
from pathlib import Path
import re

root = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT")
checks = []

def has(path, *needles):
    t = Path(path).read_text(encoding="utf-8", errors="replace")
    return all(n in t for n in needles)

aside = root / "Services" / "ItemRowAside_v1.lua"
checks.append(("p4_aside", aside.is_file() and has(aside, "GetItemRowAsideDisplay", "inBossContext")))

ah = root / "Services" / "Items_AuctionBrowse_v1.lua"
checks.append(("p5_ah_file", ah.is_file() and has(ah, "TryInsertItemAuctionBrowse", "BrowseName", "InsertItemChatLink")))
ah_t = ah.read_text(encoding="utf-8", errors="replace") if ah.is_file() else ""
# Mentions in comments OK; must not call Auctionator APIs
checks.append(("p5_ah_no_auctionator_api", "Auctionator." not in ah_t and "Auctionator:" not in ah_t))

idx = root / "Services" / "Profession_CreatedIndex_v1.lua"
checks.append(("p5_created_index", idx.is_file() and has(idx, "GetSpellIdForCreatedItem", "forever.spells")))

nav = (root / "UI" / "Main-nav3-dyn.lua").read_text(encoding="utf-8", errors="replace")
checks.append(("p4_nav_aside", "GetItemRowAsideDisplay" in nav))
checks.append(("p5_show_search_item", "ShowSearchForItem" in nav))
checks.append(("p5_mats_for_created", "ShowProfessionMatsForCreatedItem" in nav))
checks.append(("p5_mats_plain_click_search", "ShowSearchForItem(self.itemId)" in nav))
checks.append(("p5_ctrl_item_mats", "IsControlKeyDown" in nav and "ShowProfessionMatsForCreatedItem" in nav))
checks.append(("p5_hint", "PROF_CLICK_HINT" in nav or "Klick: Suche" in nav))

for toc_name in ("TOXIQLOOT_Forever.toc", "TOXIQLOOT.toc"):
    toc = (root / toc_name).read_text(encoding="utf-8", errors="replace")
    checks.append((f"toc_ah_{toc_name}", "Items_AuctionBrowse_v1.lua" in toc))
    checks.append((f"toc_idx_{toc_name}", "Profession_CreatedIndex_v1.lua" in toc))
    checks.append((f"toc_aside_{toc_name}", "ItemRowAside_v1.lua" in toc))
    # AuctionBrowse after ChatLink
    if "Items_ChatLink.lua" in toc and "Items_AuctionBrowse_v1.lua" in toc:
        checks.append((f"toc_order_ah_{toc_name}", toc.index("Items_ChatLink.lua") < toc.index("Items_AuctionBrowse_v1.lua")))

# anti-patterns in new/changed surfaces
for label, p in [
    ("ah", ah),
    ("aside", aside),
    ("idx", idx),
]:
    t = p.read_text(encoding="utf-8", errors="replace").lower()
    checks.append((f"no_wowhead_{label}", "wowhead.com" not in t))

# ChatLink must not synthesize forged chat payloads (docs may mention the old bug)
cl = (root / "Services" / "Items_ChatLink.lua").read_text(encoding="utf-8", errors="replace")
forge_assign = re.search(r'format\s*\(.*Hitem:|link\s*=\s*["\'].*Hitem:', cl)
checks.append(("no_forge_item_assign", forge_assign is None))
checks.append(("insert_uses_chatedit", "ChatEdit_InsertLink" in cl and "ItemChatLink" in cl))

ok = all(v for _, v in checks)
for name, v in checks:
    print(("PASS" if v else "FAIL"), name)
print("OVERALL", "PASS" if ok else "FAIL")
raise SystemExit(0 if ok else 1)
