# -*- coding: utf-8 -*-
"""Phase 1 v2: profession list state reset + mats popup dock right (robust)."""
from pathlib import Path
import re

PATH = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT\UI\Main-nav2.lua")
raw = PATH.read_bytes()
# normalize to LF for patching
text = raw.decode("utf-8").replace("\r\n", "\n").replace("\r", "\n")
orig = text
n = 0


def must_replace(old: str, new: str, label: str):
    global text, n
    if new.strip()[:40] in text and label.startswith("skip-if"):
        print(f"SKIP: {label}")
        return
    if old not in text:
        # try flexible whitespace
        pattern = re.escape(old)
        pattern = pattern.replace(r"\ ", r"\s+")
        m = re.search(pattern, text)
        if not m:
            raise SystemExit(f"FAIL: {label} — old block not found")
        text = text[: m.start()] + new + text[m.end() :]
    else:
        text = text.replace(old, new, 1)
    n += 1
    print(f"OK: {label}")


# 1) Helpers before SetRightMode
if "function UI:ClearItemWidgets()" not in text:
    helpers = '''
function UI:ClearItemWidgets()
  -- Hard-reset recycled item buttons so prior profession rows cannot leak.
  for i = 1, ROWS do
    local row = itemRows and itemRows[i]
    if row then
      row:Hide()
      row.itemId = nil
      row.spellId = nil
      if row.icon then row.icon:SetTexture("Interface\\\\Icons\\\\INV_Misc_QuestionMark") end
      if row.name then row.name:SetText("") end
      if row.src then row.src:SetText("") end
      if row.star and row.star.tex then row.star.tex:SetVertexColor(0.35, 0.35, 0.35) end
    end
  end
end

function UI:ResetItemListState()
  state.rows = {}
  state._rawCount = 0
  state.itemOff = 0
  state._listGen = (state._listGen or 0) + 1
  self:ClearItemWidgets()
  if matsFrame then
    matsFrame:Hide()
    matsFrame.spellId = nil
  end
  if frame and frame.count and state.rightMode ~= "groups" then
    frame.count:SetText("")
  end
end

'''
    # Fix over-escaped backslashes for Lua paths
    helpers = helpers.replace("Interface\\\\\\\\Icons\\\\\\\\", "Interface\\\\Icons\\\\")
    must_replace("function UI:SetRightMode(mode)", helpers + "function UI:SetRightMode(mode)", "insert helpers")
else:
    print("SKIP: helpers present")

# 2) SelectEntry
if "Drop previous profession/item list" not in text:
    must_replace(
        """  state.entryId = entryId
  state.groupId = nil
  state.groupOff = 0
  state.itemOff = 0
  state.groupList = self:BuildGroupList(entry)
  self:PaintMiddle()
""",
        """  -- Drop previous profession/item list before switching mid-entry.
  self:ResetItemListState()
  state.entryId = entryId
  state.groupId = nil
  state.groupOff = 0
  state.itemOff = 0
  state.groupList = self:BuildGroupList(entry)
  self:PaintMiddle()
""",
        "SelectEntry reset",
    )
else:
    print("SKIP: SelectEntry")

# 3) SelectGroup
if "Clear stale widgets/rows before binding" not in text:
    must_replace(
        """function UI:SelectGroup(groupId, quiet)
  if not state.entryId then return end
  local entry = ns:GetEntry(state.entryId)
  if not entry then return end
  state.groupId = groupId
  state.itemOff = 0
""",
        """function UI:SelectGroup(groupId, quiet)
  if not state.entryId then return end
  local entry = ns:GetEntry(state.entryId)
  if not entry then return end
  -- Clear stale widgets/rows before binding the new group contents.
  self:ResetItemListState()
  state.groupId = groupId
  state.itemOff = 0
""",
        "SelectGroup reset",
    )
else:
    print("SKIP: SelectGroup")

# 4) RefreshItems
if "local gen = (state._listGen or 0) + 1" not in text:
    must_replace(
        """function UI:RefreshItems()
  if ns.db then ns.db.filters = ns:SanitizeFilters(ns.db.filters) end
  local base = self:GetBaseRows()
  state._rawCount = #base
  state.rows = ns:FilterRows(base, ns.db and ns.db.filters)
  if state._rawCount > 0 and #state.rows == 0 and ns:FiltersActive(ns.db.filters) then
    ns.db.filters = ns:DefaultFilters()
    state.rows = base
    ns:Print("Filter hat alle Items ausgeblendet – Filter zurückgesetzt.")
  end
  -- Preload so first paint is not empty/magenta
  for i = 1, math.min(#state.rows, 40) do
    local r = state.rows[i]
    if r.spellId then ns:RequestSpell(r.spellId) else ns:RequestItem(r.itemId) end
  end
  state.itemOff = 0
  self:UpdateFilterLabel()
  if state.rightMode == "items" then self:PaintItems() end
end
""",
        """function UI:RefreshItems()
  if ns.db then ns.db.filters = ns:SanitizeFilters(ns.db.filters) end
  local gen = (state._listGen or 0) + 1
  state._listGen = gen
  self:ClearItemWidgets()
  local base = self:GetBaseRows()
  local filtered = ns:FilterRows(base, ns.db and ns.db.filters)
  state._rawCount = #base
  state.rows = filtered
  if state._rawCount > 0 and #state.rows == 0 and ns:FiltersActive(ns.db.filters) then
    ns.db.filters = ns:DefaultFilters()
    state.rows = {}
    for i = 1, #base do state.rows[i] = base[i] end
    ns:Print("Filter hat alle Items ausgeblendet – Filter zurückgesetzt.")
  end
  if state._listGen ~= gen then return end
  -- Preload so first paint is not empty/magenta
  for i = 1, math.min(#state.rows, 40) do
    local r = state.rows[i]
    if r.spellId then ns:RequestSpell(r.spellId) elseif r.itemId then ns:RequestItem(r.itemId) end
  end
  state.itemOff = 0
  self:UpdateFilterLabel()
  if state.rightMode == "items" and state._listGen == gen then self:PaintItems() end
end
""",
        "RefreshItems gen",
    )
else:
    print("SKIP: RefreshItems")

# 5) PaintItems exclusive bind — replace by markers
paint_pat = re.compile(
    r"(    if data then\n"
    r"      row:Show\(\)\n)"
    r"      row\.itemId = data\.itemId\n"
    r"      row\.spellId = data\.spellId\n"
    r"      if data\.spellId then\n"
    r".*?"
    r"      end\n"
    r"    else\n"
    r"      row:Hide\(\)\n"
    r"      row\.itemId = nil\n"
    r"      row\.spellId = nil\n"
    r"      row\.icon:SetTexture\(nil\)\n"
    r"      row\.name:SetText\(\"\"\)\n"
    r"      row\.src:SetText\(\"\"\)\n"
    r"    end\n",
    re.S,
)
NEW_PAINT = """    if data then
      row:Show()
      -- Exclusive bind: never keep a leftover spellId on an item row (or vice versa).
      if data.spellId then
        row.itemId = nil
        row.spellId = data.spellId
        ns:RequestSpell(data.spellId)
        local icon = ns:ProfessionSpellIcon(data.spellId)
        if not icon or icon == 0 or icon == "" then
          icon = "Interface\\\\Icons\\\\INV_Misc_QuestionMark"
        end
        row.icon:SetTexture(icon)
        row.ring:SetColorTexture(T.ACCENT[1], T.ACCENT[2], T.ACCENT[3], 0.85)
        local nm = ns:ProfessionSpellName(data.spellId)
        row.name:SetText("|cffffff00" .. nm .. "|r")
        local skill = ns:ProfessionSkillText(data.spellId)
        local src = (skill or (data.groupName or "")) .. string.format("  |cff666666#%d|r", data.spellId)
        row.src:SetText(src)
        row.star.tex:SetVertexColor(0.35, 0.35, 0.35)
      elseif data.itemId then
        row.spellId = nil
        row.itemId = data.itemId
        ns:RequestItem(data.itemId)
        local q = ns:ItemQuality(data.itemId)
        local qc = ns.QUALITY_COLORS[q] or ns.QUALITY_COLORS[1]
        row.ring:SetColorTexture(qc[1], qc[2], qc[3], 1)
        local icon = ns:ItemIcon(data.itemId)
        if not icon or icon == 0 or icon == "" then
          icon = "Interface\\\\Icons\\\\INV_Misc_QuestionMark"
        end
        row.icon:SetTexture(icon)
        local nm = ns:ItemName(data.itemId)
        if not nm or nm == "" then nm = "Item " .. tostring(data.itemId) end
        local hex = ns.QUALITY_HEX[q] or "|cffffffff"
        row.name:SetText(hex .. nm .. "|r")
        local drop = ns:GetDropRateText(data.itemId)
        local src = (data.groupName or "")
        if drop then src = src .. "  |cffaaaaaa" .. drop .. "|r" end
        src = src .. string.format("  |cff666666#%d|r", data.itemId)
        row.src:SetText(src)
        local fav = ns:IsFavourite(data.itemId)
        row.star.tex:SetVertexColor(fav and 1 or 0.35, fav and 0.82 or 0.35, fav and 0 or 0.35)
      else
        row:Hide()
        row.itemId = nil
        row.spellId = nil
        row.icon:SetTexture("Interface\\\\Icons\\\\INV_Misc_QuestionMark")
        row.name:SetText("")
        row.src:SetText("")
      end
    else
      row:Hide()
      row.itemId = nil
      row.spellId = nil
      row.icon:SetTexture("Interface\\\\Icons\\\\INV_Misc_QuestionMark")
      row.name:SetText("")
      row.src:SetText("")
    end
"""
# In the replacement string above we used \\\\ which in the final file should be \\ for Lua.
NEW_PAINT = NEW_PAINT.replace("Interface\\\\\\\\Icons\\\\\\\\", "Interface\\\\Icons\\\\")

if "Exclusive bind: never keep a leftover spellId" not in text:
    m = paint_pat.search(text)
    if not m:
        raise SystemExit("FAIL: PaintItems pattern not found")
    text = text[: m.start()] + NEW_PAINT + text[m.end() :]
    n += 1
    print("OK: PaintItems exclusive")
else:
    print("SKIP: PaintItems")

# 6) OnItemInfo
if "local gen = state._listGen or 0" not in text:
    must_replace(
        """function UI:OnItemInfo()
  if not frame or not frame:IsShown() then return end
  if state.rightMode ~= "items" then return end
  if self._paintPending then return end
  self._paintPending = true
  if C_Timer and C_Timer.After then
    C_Timer.After(0.05, function()
      self._paintPending = nil
      if frame and frame:IsShown() and state.rightMode == "items" then
        self:PaintItems()
        if matsFrame and matsFrame:IsShown() then UI:RefreshMatsFrame() end
      end
    end)
  else
    self._paintPending = nil
    self:PaintItems()
  end
end
""",
        """function UI:OnItemInfo()
  if not frame or not frame:IsShown() then return end
  if state.rightMode ~= "items" then return end
  if self._paintPending then return end
  self._paintPending = true
  local gen = state._listGen or 0
  if C_Timer and C_Timer.After then
    C_Timer.After(0.05, function()
      self._paintPending = nil
      if frame and frame:IsShown() and state.rightMode == "items" and (state._listGen or 0) == gen then
        self:PaintItems()
        if matsFrame and matsFrame:IsShown() then UI:RefreshMatsFrame() end
      end
    end)
  else
    self._paintPending = nil
    if (state._listGen or 0) == gen then
      self:PaintItems()
    end
  end
end
""",
        "OnItemInfo gen",
    )
else:
    print("SKIP: OnItemInfo")

# 7) Mats dock right
if "Dock to the right of the content pane" not in text:
    must_replace(
        """  matsFrame:SetSize(320, 160)
  matsFrame:SetPoint("CENTER", frame, "CENTER", 40, 10)
  matsFrame:SetFrameStrata("DIALOG")
""",
        """  matsFrame:SetSize(300, 180)
  -- Dock to the right of the content pane so the item list stays readable.
  matsFrame:ClearAllPoints()
  matsFrame:SetPoint("TOPLEFT", frame.content or frame, "TOPRIGHT", 8, -40)
  matsFrame:SetFrameStrata("DIALOG")
  matsFrame:SetClampedToScreen(true)
""",
        "mats dock right",
    )
else:
    print("SKIP: mats")

# 8) ShowCategoryRoot
if "self:ResetItemListState()\n  self:SetRightMode(\"empty\")" not in text:
    must_replace(
        """  state.rows = {}
  state._rawCount = 0
  self:SetRightMode("empty")
""",
        """  self:ResetItemListState()
  self:SetRightMode("empty")
""",
        "ShowCategoryRoot reset",
    )
else:
    print("SKIP: ShowCategoryRoot")

# state init listGen
if "_listGen" not in text.split("local state = {", 1)[1][:400]:
    must_replace(
        """  _rawCount = 0,
  memory = {},
}
""",
        """  _rawCount = 0,
  _listGen = 0,
  memory = {},
}
""",
        "state._listGen init",
    )

if text == orig:
    raise SystemExit("No changes applied")

# write CRLF for Windows/WoW
out = text.replace("\n", "\r\n")
PATH.write_bytes(out.encode("utf-8"))
print(f"Wrote {PATH} ({len(out)} bytes, {n} edits)")
