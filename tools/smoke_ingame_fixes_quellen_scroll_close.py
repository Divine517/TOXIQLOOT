"""Offline smoke for the three 1.1.2 ingame fixes in UI/Main-nav3-dyn.lua.

Bug 1: Quellen-Aufklapper on every item + recipe row (expandBtn, expandedSpellId).
Bug 2: Mats frame mouse wheel, dynamic height, scroll reset, no word wrap.
Bug 3: Mats frame closes with the main window.

Usage: py tools/smoke_ingame_fixes_quellen_scroll_close.py [addon_root] [lupa_dir]
"""
import os
import pathlib
import re
import sys

ROOT = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else pathlib.Path(__file__).resolve().parents[1])
LUPA_DIR = sys.argv[2] if len(sys.argv) > 2 else os.path.join(os.environ.get("TEMP", ""), "tlq_lupa")
MAIN = ROOT / "UI" / "Main-nav3-dyn.lua"

results = []


def check(name, ok, detail=""):
    results.append((name, bool(ok), detail))


def func_body(src, header):
    """Return text from `header` up to the next top-level `function `/`local function ` line."""
    i = src.find(header)
    if i < 0:
        return ""
    m = re.compile(r"^(?:local )?function |^local [A-Za-z_]+ = UI\.", re.M).search(src, i + len(header))
    return src[i : m.start() if m else len(src)]


src = MAIN.read_text(encoding="utf-8")

# --- TOC: edited file is the loaded UI ---------------------------------------------------------
for toc in ("TOXIQLOOT.toc", "TOXIQLOOT_Forever.toc"):
    p = ROOT / toc
    if p.exists():
        lines = [ln.strip() for ln in p.read_text(encoding="utf-8").splitlines()]
        check(f"toc {toc}: loads UI\\Main-nav3-dyn.lua", "UI\\Main-nav3-dyn.lua" in lines)
        check(f"toc {toc}: version 1.1.2", "## Version: 1.1.2" in lines)

# --- Lua 5.1 compile ---------------------------------------------------------------------------
try:
    sys.path.insert(0, LUPA_DIR)
    import lupa.lua51 as lupa_mod  # noqa: E402

    rt = lupa_mod.LuaRuntime(unpack_returned_tuples=True)
    loader = rt.eval("function(s) local f, e = loadstring(s, 'Main-nav3-dyn.lua'); return f ~= nil, e end")
    ok, err = loader(src)
    check("lua51 compile Main-nav3-dyn.lua", ok, err or "")
except ImportError as e:
    check("lua51 compile Main-nav3-dyn.lua (lupa missing)", False, str(e))

# --- Bug 1: expand button + spell expand -------------------------------------------------------
attach = func_body(src, "local function attachExpandBtn(row)")
ensure = func_body(src, "local function ensureItemRow(i)")
check("B1 attachExpandBtn exists", bool(attach))
check("B1 expandBtn left of ring", 'b:SetPoint("LEFT", 6, 0)' in attach and 'row.ring:SetPoint("LEFT", 28, 0)' in ensure)
check("B1 ensureItemRow attaches expandBtn (new + recycled rows)", ensure.count("attachExpandBtn(") >= 2)
check("B1 expandBtn tooltip 'Quellen aufklappen'", "Quellen aufklappen" in attach)
check("B1 expandBtn toggles via UI:ToggleRowExpand", "UI:ToggleRowExpand(row)" in attach)
check("B1 expandBtn keeps CHATLINK first", attach.find("IsModifiedClick(\"CHATLINK\")") < attach.find("UI:ToggleRowExpand"))
glyph = func_body(src, "local function setExpandGlyph(b, open)")
# 1.1.2 UI polish: always WoW Plus/Minus textures via constants (no Forever-font glyphs)
check(
    "B1 expand Plus/Minus textures",
    "UI-PlusButton-Up" in src
    and "UI-MinusButton-Up" in src
    and "EXPAND_TEX_PLUS" in glyph
    and "EXPAND_TEX_MINUS" in glyph
    and "▶" not in glyph
    and "▼" not in glyph,
)

onclick = ensure[ensure.find('row:SetScript("OnClick"') :]
i_chat = onclick.find('IsModifiedClick("CHATLINK")')
i_mats = onclick.find("UI:ShowProfessionMats(self.spellId")
i_toggle = onclick.find("UI:ToggleRowExpand(self)")
check("B1 row click: CHATLINK before mats panel", 0 <= i_chat < i_mats)
check("B1 recipe left-click still opens ShowProfessionMats", i_mats > 0)
check("B1 item left-click toggles expand", i_toggle > i_mats)

check("B1 state.expandedSpellId declared", re.search(r"expandedSpellId = nil, --", src) is not None)
toggle = func_body(src, "function UI:ToggleRowExpand(row)")
check("B1 ToggleRowExpand: spell clears item", "state.expandedSpellId = row.spellId\n      state.expandedItemId = nil" in toggle)
check("B1 ToggleRowExpand: item clears spell", "state.expandedItemId = row.itemId\n      state.expandedSpellId = nil" in toggle)
check("B1 ToggleRowExpand scrolls into view then paints", toggle.find("ScrollExpandedIntoView") < toggle.find("PaintItems") and "ScrollExpandedIntoView" in toggle)
siv = func_body(src, "function UI:ScrollExpandedIntoView()")
check("B1 ScrollExpandedIntoView adjusts state.itemOff", "state.itemOff = " in siv and "parentIdx - 1 < off" in siv)

recipe = func_body(src, "local function appendRecipeAcq(view, r)")
# UX kompakt: recipe sources via GetRecipeAcquisitionView; created drops only if hasDrops/hasVendor
check(
    "B1 recipe expand: GetRecipeAcquisitionView first",
    "GetRecipeAcquisitionView" in recipe and recipe.find("GetRecipeAcquisitionView") < recipe.find("GetItemAcquisitionView"),
)
check(
    "B1 recipe expand: created drops only when real data",
    "hasDrops" in recipe and "skipRegistry = true" in recipe and "Beute (hergestellt)" in recipe,
)
check("B1 recipe expand: no empty recipe-item dump", "Rezeptgegenstand" not in recipe)
acq = func_body(src, "local function appendItemAcq(view, itemId, opts)")
if not acq.strip():
    acq = func_body(src, "local function appendItemAcq(view, itemId)")
check("B1 acquisition via compact service", "GetItemAcquisitionView" in acq or "GetItemAcquisitionView" in src)
biv = func_body(src, "function UI:BuildItemView()")
check("B1 BuildItemView handles spell rows", "expS and r.spellId == expS" in biv and "appendRecipeAcq(view, r)" in biv)
check("B1 BuildItemView item rows unchanged path", "appendItemAcq(view, r.itemId)" in biv)

for fn in ("function UI:RefreshItems()", "function UI:SelectCategory(cat)"):
    body = func_body(src, fn)
    check(f"B1 {fn} clears both expand states", "state.expandedItemId = nil" in body and "state.expandedSpellId = nil" in body)

paint_core = func_body(src, "function UI:PaintItems()")
check("B1 paint: acq rows hide expandBtn", "row.expandBtn:Hide()" in paint_core and "acqText" in paint_core)
check("B1 paint: spell rows show expandBtn by expandedSpellId", "setExpandGlyph(row.expandBtn, state.expandedSpellId == data.spellId)" in paint_core)
check("B1 paint: item rows show expandBtn by expandedItemId", "setExpandGlyph(row.expandBtn, state.expandedItemId == data.itemId)" in paint_core)
check("B1 paint: faint name-prefix arrow removed", "|cff666666▶|r" not in src)
check("B1 paint: contentScroll updated", "contentScroll:SetScroll(state.itemOff, maxo" in paint_core)
check("B1 paint: compact acq row height", "ACQ_ROW_H" in src and "countFitSlots" in src)

# --- Bug 2: mats frame scroll/height -----------------------------------------------------------
ensure_mats = func_body(src, "function UI:EnsureMatsFrame()")
show_mats = func_body(src, "function UI:ShowProfessionMats(spellId, quiet, fallbackCreatedItemId)")
check("B2 mousewheel on matsFrame", "matsFrame:EnableMouseWheel(true)" in ensure_mats and 'matsFrame:SetScript("OnMouseWheel", matsOnWheel)' in ensure_mats)
check("B2 mousewheel on matsFrame.scroll", "matsFrame.scroll:EnableMouseWheel(true)" in ensure_mats and 'matsFrame.scroll:SetScript("OnMouseWheel", matsOnWheel)' in ensure_mats)
check("B2 wheel step 28px", "MATS_WHEEL_STEP = 28" in src)
scroll_to = func_body(src, "local function matsScrollTo(f, v)")
check("B2 scroll clamped to GetVerticalScrollRange", "GetVerticalScrollRange()" in scroll_to and "SetVerticalScroll(math.max(0, math.min(range" in scroll_to)
maxh = func_body(src, "local function matsMaxHeight(f)")
check("B2 max height = 75% screen, min 220, scale-aware", "UIParent:GetHeight()" in maxh and "GetEffectiveScale" in maxh and "0.75" in maxh and "220" in maxh)
check("B2 hard 420 cap removed", "math.min(420" not in show_mats)
check("B2 dynamic SetHeight(wantH)", "matsMaxHeight(f)" in show_mats and "f:SetHeight(wantH)" in show_mats)
check("B2 scroll reset on recipe change/open", "recipeChanged or not quiet" in show_mats and "matsScrollTo(f, 0)" in show_mats)
check("B2 recipeChanged detected before spellId overwrite", show_mats.find("recipeChanged = (f.spellId ~= spellId)") < show_mats.find("f.spellId = spellId"))
check("B2 mats line names SetWordWrap(false)", "row.name:SetWordWrap(false)" in func_body(src, "local function matsAcquireLine(f)"))
check("B2 drag + saved position kept", "saveMatsFramePos()" in ensure_mats and "applyMatsFramePos(matsFrame)" in ensure_mats)
check("B2 ClampedToScreen kept", "matsFrame:SetClampedToScreen(true)" in ensure_mats)
check("B2 still parented to UIParent", 'CreateFrame("Frame", "TOXIQLOOTMatsFrame", UIParent' in ensure_mats)

# --- Bug 3: close mats with main ---------------------------------------------------------------
create = func_body(src, "function UI:Create()")
check("B3 main OnHide hook hides mats", 'frame:HookScript("OnHide", function()\n    if matsFrame then matsFrame:Hide() end' in create)
check("B3 main still in UISpecialFrames (Esc)", 'tinsert(UISpecialFrames, "TOXIQLOOTFrame")' in create)
wrap = src[src.find("local toggleCore = UI.Toggle") :]
wrap = wrap[: wrap.find("\nend") + 4]
check("B3 Toggle wrapper hides mats when main hidden", "if frame and not frame:IsShown() and matsFrame then matsFrame:Hide() end" in wrap)
check("B3 mats X hides only mats", 'matsFrame.close:SetScript("OnClick", function() matsFrame:Hide() end)' in ensure_mats)

# --- Preservation ------------------------------------------------------------------------------
check("keep: buy price paint hook", "local paintItemsCore = UI.PaintItems" in src and "paintBuyPrices()" in src)
check("keep: recipe chat link", "ns:InsertRecipeChatLink(self.spellId, self.createdItemId)" in src)
check("keep: Nav3 tree", "local function isTreeEntry(e)" in src and "state.expandedEntryId" in src)

fails = [r for r in results if not r[1]]
for name, ok, detail in results:
    print(("PASS " if ok else "FAIL ") + name + (f"  [{detail}]" if detail and not ok else ""))
print(f"\n{len(results) - len(fails)}/{len(results)} passed")
sys.exit(1 if fails else 0)
