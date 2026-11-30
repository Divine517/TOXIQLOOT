# -*- coding: utf-8 -*-
"""Phase 1: profession list state reset + mats popup dock right."""
from pathlib import Path

PATH = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT\UI\Main-nav2.lua")
text = PATH.read_text(encoding="utf-8")
orig = text

# --- 1) Insert ClearItemWidgets + generation after SetRightMode ---
CLEAR_FN = r'''
function UI:ClearItemWidgets()
  -- Hard-reset recycled item buttons so prior profession rows cannot leak.
  for i = 1, ROWS do
    local row = itemRows and itemRows[i]
    if row then
      row:Hide()
      row.itemId = nil
      row.spellId = nil
      if row.icon then row.icon:SetTexture("Interface\\Icons\\INV_Misc_QuestionMark") end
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

if "function UI:ClearItemWidgets()" not in text:
    anchor = "function UI:SetRightMode(mode)"
    if anchor not in text:
        raise SystemExit("SetRightMode not found")
    text = text.replace(anchor, CLEAR_FN + anchor, 1)
    print("OK: inserted ClearItemWidgets/ResetItemListState")
else:
    print("SKIP: ClearItemWidgets already present")

# --- 2) SelectEntry: reset item list + hide mats ---
OLD_SELECT_ENTRY = """function UI:SelectEntry(entryId, quiet)
  local entry = ns:GetEntry(entryId)
  if not entry then return end
  if entry.category and entry.category ~= state.category
      and state.category ~= "favourites" and state.category ~= "search" then
    return
  end
  state.entryId = entryId
  state.groupId = nil
  state.groupOff = 0
  state.itemOff = 0
  state.groupList = self:BuildGroupList(entry)
  self:PaintMiddle()
"""

NEW_SELECT_ENTRY = """function UI:SelectEntry(entryId, quiet)
  local entry = ns:GetEntry(entryId)
  if not entry then return end
  if entry.category and entry.category ~= state.category
      and state.category ~= "favourites" and state.category ~= "search" then
    return
  end
  -- Drop previous profession/item list before switching mid-entry.
  self:ResetItemListState()
  state.entryId = entryId
  state.groupId = nil
  state.groupOff = 0
  state.itemOff = 0
  state.groupList = self:BuildGroupList(entry)
  self:PaintMiddle()
"""

if "self:ResetItemListState()\n  state.entryId = entryId" not in text:
    if OLD_SELECT_ENTRY not in text:
        raise SystemExit("SelectEntry block not found")
    text = text.replace(OLD_SELECT_ENTRY, NEW_SELECT_ENTRY, 1)
    print("OK: SelectEntry resets item list")
else:
    print("SKIP: SelectEntry already resets")

# --- 3) SelectGroup: reset then refresh ---
OLD_SELECT_GROUP = """function UI:SelectGroup(groupId, quiet)
  if not state.entryId then return end
  local entry = ns:GetEntry(state.entryId)
  if not entry then return end
  state.groupId = groupId
  state.itemOff = 0
"""

NEW_SELECT_GROUP = """function UI:SelectGroup(groupId, quiet)
  if not state.entryId then return end
  local entry = ns:GetEntry(state.entryId)
  if not entry then return end
  -- Clear stale widgets/rows before binding the new group contents.
  self:ResetItemListState()
  state.groupId = groupId
  state.itemOff = 0
"""

if "SelectGroup" in text and "Clear stale widgets/rows before binding" not in text:
    if OLD_SELECT_GROUP not in text:
        raise SystemExit("SelectGroup block not found")
    text = text.replace(OLD_SELECT_GROUP, NEW_SELECT_GROUP, 1)
    print("OK: SelectGroup resets item list")
else:
    print("SKIP: SelectGroup already resets or marker present")

# --- 4) RefreshItems: capture gen, clear widgets, then fill ---
OLD_REFRESH = """function UI:RefreshItems()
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
"""

NEW_REFRESH = """function UI:RefreshItems()
  if ns.db then ns.db.filters = ns:SanitizeFilters(ns.db.filters) end
  local gen = (state._listGen or 0) + 1
  state._listGen = gen
  self:ClearItemWidgets()
  local base = self:GetBaseRows()
  -- Defensive copy so recycled filters cannot keep a shared stale table.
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
"""

if "local gen = (state._listGen or 0) + 1" not in text:
    if OLD_REFRESH not in text:
        raise SystemExit("RefreshItems block not found")
    text = text.replace(OLD_REFRESH, NEW_REFRESH, 1)
    print("OK: RefreshItems generation + clear")
else:
    print("SKIP: RefreshItems already patched")

# --- 5) PaintItems: exclusive spell/item binding ---
OLD_PAINT_BRANCH = """    if data then
      row:Show()
      row.itemId = data.itemId
      row.spellId = data.spellId
      if data.spellId then
        ns:RequestSpell(data.spellId)
        local icon = ns:ProfessionSpellIcon(data.spellId)
        row.icon:SetTexture(icon)
        row.ring:SetColorTexture(T.ACCENT[1], T.ACCENT[2], T.ACCENT[3], 0.85)
        local nm = ns:ProfessionSpellName(data.spellId)
        row.name:SetText("|cffffff00" .. nm .. "|r")
        local skill = ns:ProfessionSkillText(data.spellId)
        local src = (skill or (data.groupName or "")) .. string.format("  |cff666666#%d|r", data.spellId)
        row.src:SetText(src)
        row.star.tex:SetVertexColor(0.35, 0.35, 0.35)
      else
        ns:RequestItem(data.itemId)
        local q = ns:ItemQuality(data.itemId)
        local qc = ns.QUALITY_COLORS[q] or ns.QUALITY_COLORS[1]
        row.ring:SetColorTexture(qc[1], qc[2], qc[3], 1)
        local icon = ns:ItemIcon(data.itemId)
        if not icon or icon == 0 or icon == "" then
          icon = "Interface\\Icons\\INV_Misc_QuestionMark"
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
      end
    else
      row:Hide()
      row.itemId = nil
      row.spellId = nil
      row.icon:SetTexture(nil)
      row.name:SetText("")
      row.src:SetText("")
    end
"""

NEW_PAINT_BRANCH = """    if data then
      row:Show()
      -- Exclusive bind: never keep a leftover spellId on an item row (or vice versa).
      if data.spellId then
        row.itemId = nil
        row.spellId = data.spellId
        ns:RequestSpell(data.spellId)
        local icon = ns:ProfessionSpellIcon(data.spellId)
        if not icon or icon == 0 or icon == "" then
          icon = "Interface\\Icons\\INV_Misc_QuestionMark"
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
          icon = "Interface\\Icons\\INV_Misc_QuestionMark"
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
        row.icon:SetTexture("Interface\\Icons\\INV_Misc_QuestionMark")
        row.name:SetText("")
        row.src:SetText("")
      end
    else
      row:Hide()
      row.itemId = nil
      row.spellId = nil
      row.icon:SetTexture("Interface\\Icons\\INV_Misc_QuestionMark")
      row.name:SetText("")
      row.src:SetText("")
    end
"""

if "Exclusive bind: never keep a leftover spellId" not in text:
    if OLD_PAINT_BRANCH not in text:
        raise SystemExit("PaintItems branch not found")
    text = text.replace(OLD_PAINT_BRANCH, NEW_PAINT_BRANCH, 1)
    print("OK: PaintItems exclusive bind")
else:
    print("SKIP: PaintItems already exclusive")

# --- 6) OnItemInfo: honor list generation ---
OLD_ONINFO = """function UI:OnItemInfo()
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
"""

NEW_ONINFO = """function UI:OnItemInfo()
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
"""

if "local gen = state._listGen or 0" not in text:
    if OLD_ONINFO not in text:
        raise SystemExit("OnItemInfo block not found")
    text = text.replace(OLD_ONINFO, NEW_ONINFO, 1)
    print("OK: OnItemInfo generation guard")
else:
    print("SKIP: OnItemInfo already guarded")

# --- 7) Mats popup: dock right of content ---
OLD_MATS_POS = """  matsFrame:SetSize(320, 160)
  matsFrame:SetPoint("CENTER", frame, "CENTER", 40, 10)
  matsFrame:SetFrameStrata("DIALOG")
"""

NEW_MATS_POS = """  matsFrame:SetSize(320, 180)
  -- Dock to the right of the content pane so the item list stays readable.
  matsFrame:SetPoint("TOPLEFT", frame.content or frame, "TOPRIGHT", 8, -40)
  matsFrame:SetPoint("BOTTOMLEFT", frame.content or frame, "BOTTOMRIGHT", 8, 20)
  matsFrame:SetWidth(300)
  matsFrame:SetFrameStrata("DIALOG")
  matsFrame:SetClampedToScreen(true)
"""

if 'SetPoint("CENTER", frame, "CENTER", 40, 10)' in text:
    if OLD_MATS_POS not in text:
        raise SystemExit("Mats position block not found")
    text = text.replace(OLD_MATS_POS, NEW_MATS_POS, 1)
    print("OK: mats popup docked right")
elif "Dock to the right of the content pane" in text:
    print("SKIP: mats already docked")
else:
    print("WARN: mats position pattern missing")

# --- 8) ShowCategoryRoot already clears rows; also bump gen ---
OLD_ROOT = """  state.rows = {}
  state._rawCount = 0
  self:SetRightMode("empty")
"""

NEW_ROOT = """  self:ResetItemListState()
  self:SetRightMode("empty")
"""

if "self:ResetItemListState()\n  self:SetRightMode(\"empty\")" not in text:
    if OLD_ROOT in text:
        text = text.replace(OLD_ROOT, NEW_ROOT, 1)
        print("OK: ShowCategoryRoot uses ResetItemListState")
    else:
        print("WARN: ShowCategoryRoot rows clear not found")
else:
    print("SKIP: ShowCategoryRoot already uses reset")

if text == orig:
    raise SystemExit("No changes applied")

PATH.write_text(text, encoding="utf-8")
print(f"Wrote {PATH} ({len(text)} bytes)")
