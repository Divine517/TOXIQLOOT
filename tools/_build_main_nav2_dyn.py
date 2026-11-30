# -*- coding: utf-8 -*-
"""Transform Main-nav2-dyn.lua: dynamic layout + inline mats."""
from pathlib import Path

PATH = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT\UI\Main-nav2-dyn.lua")
text = PATH.read_text(encoding="utf-8").replace("\r\n", "\n")
orig = text

# --- header constants ---
old_const = """local ROWS = 11
local GROUPS = 12
local frame, itemRows, groupRows, midBtns, sideBtns, backBtn, midScroll, contentScroll, matsFrame
"""
new_const = """local ROWS_MAX = 40
local GROUPS_MAX = 40
local MID_MAX = 40
local ITEM_ROW_H = 46
local GROUP_ROW_H = 34
local MID_ROW_H = 30
local ITEM_TOP = 78
local GROUP_TOP = 78
local MID_TOP = 28
local MAT_ICON = 22
local MAT_GAP = 4
local frame, itemRows, groupRows, midBtns, sideBtns, backBtn, midScroll, contentScroll, matsFrame
local visRows, visGroups, visMid = 11, 12, 16
"""
if old_const not in text:
    raise SystemExit("const block missing")
text = text.replace(old_const, new_const, 1)

# state fields
text = text.replace(
    """  _rawCount = 0,
  _listGen = 0,
  memory = {},
}
""",
    """  _rawCount = 0,
  _listGen = 0,
  visRows = 11,
  visGroups = 12,
  visMid = 16,
  memory = {},
}
""",
    1,
)

# helper insert before ApplyLayout
helpers = r'''
local function visR() return state.visRows or visRows or 11 end
local function visG() return state.visGroups or visGroups or 12 end
local function visM() return state.visMid or visMid or 16 end

local function ensureMidBtn(i)
  if midBtns[i] then return midBtns[i] end
  local mid = frame.mid
  local b = CreateFrame("Button", nil, mid, "BackdropTemplate")
  b:SetHeight(28)
  b:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8" })
  b:SetBackdropColor(0, 0, 0, 0)
  b.text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  b.text:SetPoint("LEFT", 8, 0)
  b.text:SetPoint("RIGHT", -8, 0)
  b.text:SetJustifyH("LEFT")
  b:SetScript("OnClick", function(self)
    if self.entryId then UI:SelectEntry(self.entryId) end
  end)
  midBtns[i] = b
  return b
end

local function ensureGroupRow(i)
  if groupRows[i] then return groupRows[i] end
  local content = frame.content
  local b = CreateFrame("Button", nil, content, "BackdropTemplate")
  b:SetHeight(30)
  b:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8" })
  b:SetBackdropColor(1, 1, 1, 0.04)
  b.text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  b.text:SetPoint("LEFT", 12, 0)
  b.text:SetPoint("RIGHT", -12, 0)
  b.text:SetJustifyH("LEFT")
  b:SetScript("OnClick", function(self)
    if self.groupId ~= nil or self.isAll then
      UI:SelectGroup(self.isAll and nil or self.groupId)
    end
  end)
  b:Hide()
  groupRows[i] = b
  return b
end

local function attachMatIcons(row)
  if row.matIcons then return end
  row.matIcons = {}
  for m = 1, 8 do
    local ic = CreateFrame("Button", nil, row)
    ic:SetSize(MAT_ICON, MAT_ICON)
    ic.tex = ic:CreateTexture(nil, "ARTWORK")
    ic.tex:SetAllPoints()
    ic.tex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    ic.count = ic:CreateFontString(nil, "OVERLAY", "NumberFontNormalSmall")
    ic.count:SetPoint("BOTTOMRIGHT", 2, -1)
    ic:Hide()
    ic:SetScript("OnLeave", function() GameTooltip:Hide() end)
    row.matIcons[m] = ic
  end
  row.matMore = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
  row.matMore:SetJustifyH("RIGHT")
  T.Text(row.matMore, T.DIM)
  row.matMore:Hide()
end

local function ensureItemRow(i)
  if itemRows[i] then
    attachMatIcons(itemRows[i])
    return itemRows[i]
  end
  local content = frame.content
  local row = CreateFrame("Button", nil, content, "BackdropTemplate")
  row:SetHeight(42)
  row:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8" })
  row:SetBackdropColor(1, 1, 1, 0.035)
  row.ring = row:CreateTexture(nil, "ARTWORK")
  row.ring:SetSize(34, 34)
  row.ring:SetPoint("LEFT", 8, 0)
  row.icon = row:CreateTexture(nil, "OVERLAY")
  row.icon:SetSize(30, 30)
  row.icon:SetPoint("CENTER", row.ring, "CENTER")
  row.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
  row.name = row:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  row.name:SetPoint("LEFT", row.ring, "RIGHT", 10, 6)
  row.name:SetJustifyH("LEFT")
  row.src = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
  row.src:SetPoint("LEFT", row.ring, "RIGHT", 10, -10)
  row.src:SetJustifyH("LEFT")
  T.Text(row.src, T.DIM)
  row.star = CreateFrame("Button", nil, row)
  row.star:SetSize(20, 20)
  row.star:SetPoint("RIGHT", -8, 0)
  row.star.tex = row.star:CreateTexture(nil, "ARTWORK")
  row.star.tex:SetAllPoints()
  row.star.tex:SetTexture("Interface\\Common\\ReputationStar")
  row:RegisterForClicks("AnyUp")
  row:SetScript("OnEnter", function(self)
    self:SetBackdropColor(1, 1, 1, 0.08)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    if self.spellId then
      if GameTooltip.SetSpellByID then GameTooltip:SetSpellByID(self.spellId)
      else GameTooltip:AddLine(ns:ProfessionSpellName(self.spellId)) end
      GameTooltip:AddLine("SpellID " .. self.spellId, 0.5, 0.5, 0.5)
      GameTooltip:AddLine(L("CLICK_DETAIL", "Klicken: Details / Quellen"), 0.6, 0.8, 0.6)
      GameTooltip:Show()
      ns:RequestSpell(self.spellId)
      return
    end
    if not self.itemId then return end
    if GameTooltip.SetItemByID then GameTooltip:SetItemByID(self.itemId)
    else
      local link = ns:ItemLink(self.itemId)
      if link then GameTooltip:SetHyperlink(link) end
    end
    GameTooltip:AddLine("ID " .. self.itemId, 0.5, 0.5, 0.5)
    local drop = ns:GetDropRateText(self.itemId)
    if drop then GameTooltip:AddLine(drop, 0.7, 0.7, 0.7) end
    GameTooltip:Show()
    ns:RequestItem(self.itemId)
  end)
  row:SetScript("OnLeave", function(self)
    self:SetBackdropColor(1, 1, 1, 0.035)
    GameTooltip:Hide()
  end)
  row:SetScript("OnClick", function(self, button)
    if self.spellId then
      UI:ShowProfessionMats(self.spellId)
      return
    end
    if not self.itemId then return end
    if IsModifiedClick("CHATLINK") then
      local link = ns:ItemLink(self.itemId)
      if link and ChatEdit_InsertLink then ChatEdit_InsertLink(link) end
      return
    end
    if button == "RightButton" or IsAltKeyDown() then
      ns:ToggleFavourite(self.itemId)
      UI:PaintItems()
    end
  end)
  row.star:SetScript("OnClick", function()
    if row.itemId then ns:ToggleFavourite(row.itemId) UI:PaintItems() end
  end)
  attachMatIcons(row)
  row:Hide()
  itemRows[i] = row
  return row
end

function UI:ClearRowMats(row)
  if not row or not row.matIcons then return end
  for m = 1, #row.matIcons do
    local ic = row.matIcons[m]
    ic:Hide()
    ic.itemId = nil
    ic:SetScript("OnEnter", nil)
  end
  if row.matMore then row.matMore:Hide() end
end

function UI:PaintRowMats(row, spellId)
  self:ClearRowMats(row)
  if not spellId or not row.matIcons then return end
  local info = ns:ProfessionMats(spellId)
  if not info then
    -- unknown mats: do not show fake icons
    return
  end
  local mats = info.mats or {}
  -- enchant with empty mats list is valid (no reagents) — leave blank
  if #mats == 0 then return end
  local rowW = row:GetWidth() or 400
  -- reserve left text (~220) + star (28) + padding
  local avail = math.max(0, rowW - 260)
  local maxShow = math.max(0, math.floor(avail / (MAT_ICON + MAT_GAP)))
  maxShow = math.min(maxShow, #row.matIcons, #mats)
  local needMore = (#mats > maxShow)
  if needMore and maxShow > 0 then maxShow = maxShow - 1 end -- room for +N
  if maxShow < 0 then maxShow = 0 end
  local x = -30
  for m = 1, maxShow do
    local mr = mats[m]
    local ic = row.matIcons[m]
    ns:RequestItem(mr.itemId)
    local tex = ns:ItemIcon(mr.itemId)
    if not tex or tex == 0 or tex == "" then
      tex = "Interface\\Icons\\INV_Misc_QuestionMark"
    end
    ic.tex:SetTexture(tex)
    ic.count:SetText((mr.count and mr.count > 1) and tostring(mr.count) or "")
    ic.itemId = mr.itemId
    ic:ClearAllPoints()
    ic:SetPoint("RIGHT", row.star, "LEFT", x, 0)
    ic:Show()
    ic:SetScript("OnEnter", function(self)
      GameTooltip:SetOwner(self, "ANCHOR_TOP")
      if GameTooltip.SetItemByID then GameTooltip:SetItemByID(self.itemId)
      else
        local link = ns:ItemLink(self.itemId)
        if link then GameTooltip:SetHyperlink(link) end
      end
      if mr.count then GameTooltip:AddLine("x" .. tostring(mr.count), 0.8, 0.8, 0.8) end
      GameTooltip:Show()
    end)
    x = x - (MAT_ICON + MAT_GAP)
  end
  if needMore then
    local left = #mats - maxShow
    row.matMore:SetText("+" .. left)
    row.matMore:ClearAllPoints()
    row.matMore:SetPoint("RIGHT", row.star, "LEFT", x, 0)
    row.matMore:Show()
    -- tooltip with remaining mats on the row name area already; attach to more label via parent OnEnter supplement
    row._matOverflow = {}
    for m = maxShow + 1, #mats do
      row._matOverflow[#row._matOverflow + 1] = mats[m]
    end
  else
    row._matOverflow = nil
  end
  -- shrink name/src to not overlap mats
  local rightPad = 36 + (maxShow + (needMore and 1 or 0)) * (MAT_ICON + MAT_GAP) + 8
  row.name:SetPoint("RIGHT", row, "RIGHT", -rightPad, 6)
  row.src:SetPoint("RIGHT", row, "RIGHT", -rightPad, -10)
end

function UI:RelayoutLists()
  if not frame or not frame.content or not frame.mid then return end
  if not itemRows then return end
  local ch = frame.content:GetHeight() or 0
  local mh = frame.mid:GetHeight() or 0
  if ch < 50 then ch = 400 end
  if mh < 50 then mh = 400 end
  local vr = math.max(3, math.min(ROWS_MAX, math.floor((ch - ITEM_TOP - 10) / ITEM_ROW_H)))
  local vg = math.max(3, math.min(GROUPS_MAX, math.floor((ch - GROUP_TOP - 10) / GROUP_ROW_H)))
  local vm = math.max(3, math.min(MID_MAX, math.floor((mh - MID_TOP - 8) / MID_ROW_H)))
  state.visRows, state.visGroups, state.visMid = vr, vg, vm
  visRows, visGroups, visMid = vr, vg, vm

  for i = 1, math.max(vr, #(itemRows or {})) do
    local row = ensureItemRow(i)
    row:ClearAllPoints()
    if i <= vr then
      row:SetPoint("TOPLEFT", 10, -ITEM_TOP - (i - 1) * ITEM_ROW_H)
      row:SetPoint("TOPRIGHT", -22, -ITEM_TOP - (i - 1) * ITEM_ROW_H)
    else
      row:Hide()
      row.itemId, row.spellId = nil, nil
      self:ClearRowMats(row)
    end
  end
  for i = 1, math.max(vg, #(groupRows or {})) do
    local b = ensureGroupRow(i)
    b:ClearAllPoints()
    if i <= vg then
      b:SetPoint("TOPLEFT", 10, -GROUP_TOP - (i - 1) * GROUP_ROW_H)
      b:SetPoint("TOPRIGHT", -22, -GROUP_TOP - (i - 1) * GROUP_ROW_H)
    else
      b:Hide()
    end
  end
  for i = 1, math.max(vm, #(midBtns or {})) do
    local b = ensureMidBtn(i)
    b:ClearAllPoints()
    if i <= vm then
      b:SetPoint("TOPLEFT", 4, -MID_TOP - (i - 1) * MID_ROW_H)
      b:SetPoint("TOPRIGHT", -12, -MID_TOP - (i - 1) * MID_ROW_H)
    else
      b:Hide()
      b.entryId = nil
    end
  end

  -- clamp scroll offsets
  if state.rightMode == "items" then
    local maxo = math.max(0, #(state.rows or {}) - vr)
    state.itemOff = math.min(state.itemOff or 0, maxo)
    self:PaintItems()
  elseif state.rightMode == "groups" then
    local maxo = math.max(0, #(state.groupList or {}) - vg)
    state.groupOff = math.min(state.groupOff or 0, maxo)
    self:PaintGroups()
  end
  local maxm = math.max(0, #(state.mid or {}) - vm)
  state.midOff = math.min(state.midOff or 0, maxm)
  self:PaintMiddle()
end

'''

if "function UI:RelayoutLists()" not in text:
    text = text.replace("function UI:ApplyLayout()", helpers + "function UI:ApplyLayout()", 1)
    print("OK helpers+Relayout")
else:
    print("SKIP helpers")

# After Create finishes ApplyLayout, hook OnSizeChanged
# Find grip OnMouseUp and add Relayout; also frame OnSizeChanged after Create ends

old_grip = """  grip:SetScript("OnMouseUp", function()
    frame:StopMovingOrSizing()
    ns.db.width, ns.db.height = frame:GetWidth(), frame:GetHeight()
    saveFramePos()
  end)

  self.frame = frame
  self:ApplyLayout()
  return frame
end
"""
new_grip = """  grip:SetScript("OnMouseUp", function()
    frame:StopMovingOrSizing()
    ns.db.width, ns.db.height = frame:GetWidth(), frame:GetHeight()
    saveFramePos()
    UI:RelayoutLists()
  end)

  frame:SetScript("OnSizeChanged", function()
    if ns.db then
      ns.db.width, ns.db.height = frame:GetWidth(), frame:GetHeight()
    end
    if UI._relayoutPending then return end
    UI._relayoutPending = true
    if C_Timer and C_Timer.After then
      C_Timer.After(0.05, function()
        UI._relayoutPending = nil
        if frame and frame:IsShown() then UI:RelayoutLists() end
      end)
    else
      UI._relayoutPending = nil
      UI:RelayoutLists()
    end
  end)

  -- clip children so rows cannot paint outside panes
  if frame.content and frame.content.SetClipsChildren then
    frame.content:SetClipsChildren(true)
  end
  if frame.mid and frame.mid.SetClipsChildren then
    frame.mid:SetClipsChildren(true)
  end

  self.frame = frame
  self:ApplyLayout()
  -- initial dynamic row counts after anchors resolve
  if C_Timer and C_Timer.After then
    C_Timer.After(0, function() UI:RelayoutLists() end)
  else
    self:RelayoutLists()
  end
  return frame
end
"""
if "UI:RelayoutLists()" not in text.split("OnMouseUp")[1][:400] if "OnMouseUp" in text else "":
    pass
if old_grip in text:
    text = text.replace(old_grip, new_grip, 1)
    print("OK OnSizeChanged")
else:
    print("WARN grip block")

# Replace hardcoded loop counts in Paint* and wheel handlers
# Careful: creation loops still use fixed 16/GROUPS/ROWS for initial pool - change to create minimal then grow

# Mid creation: keep creating 16 initially OR change to MID_MAX - change for i = 1, 16 to create fewer and grow
text = text.replace(
    """  midBtns = {}
  for i = 1, 16 do
""",
    """  midBtns = {}
  for i = 1, 16 do -- seed; RelayoutLists grows up to MID_MAX
""",
    1,
)

# Mouse wheel mid: use visM()
text = text.replace(
    """  mid:SetScript("OnMouseWheel", function(_, d)
    local maxo = math.max(0, #state.mid - 16)
    state.midOff = math.min(maxo, math.max(0, state.midOff - d * 3))
    UI:PaintMiddle()
  end)
""",
    """  mid:SetScript("OnMouseWheel", function(_, d)
    local maxo = math.max(0, #state.mid - visM())
    state.midOff = math.min(maxo, math.max(0, state.midOff - d * 3))
    UI:PaintMiddle()
  end)
""",
    1,
)

text = text.replace(
    """  content:SetScript("OnMouseWheel", function(_, d)
    if state.rightMode == "groups" then
      local maxo = math.max(0, #(state.groupList or {}) - GROUPS)
      state.groupOff = math.min(maxo, math.max(0, state.groupOff - d * 3))
      UI:PaintGroups()
    else
      local maxo = math.max(0, #state.rows - ROWS)
      state.itemOff = math.min(maxo, math.max(0, state.itemOff - d * 3))
      UI:PaintItems()
    end
  end)
""",
    """  content:SetScript("OnMouseWheel", function(_, d)
    if state.rightMode == "groups" then
      local maxo = math.max(0, #(state.groupList or {}) - visG())
      state.groupOff = math.min(maxo, math.max(0, state.groupOff - d * 3))
      UI:PaintGroups()
    else
      local maxo = math.max(0, #state.rows - visR())
      state.itemOff = math.min(maxo, math.max(0, state.itemOff - d * 3))
      UI:PaintItems()
    end
  end)
""",
    1,
)

# ClearItemWidgets / SetRightMode loops
text = text.replace(
    """  for i = 1, ROWS do
    local row = itemRows and itemRows[i]
""",
    """  for i = 1, math.max(visR(), #(itemRows or {})) do
    local row = itemRows and itemRows[i]
""",
    1,
)

text = text.replace(
    """  for i = 1, GROUPS do
    if groupRows[i] then groupRows[i]:SetShown(false) end
  end
  for i = 1, ROWS do
    if itemRows[i] then itemRows[i]:SetShown(false) end
  end
""",
    """  for i = 1, math.max(visG(), #(groupRows or {})) do
    if groupRows[i] then groupRows[i]:SetShown(false) end
  end
  for i = 1, math.max(visR(), #(itemRows or {})) do
    if itemRows[i] then
      itemRows[i]:SetShown(false)
      UI:ClearRowMats(itemRows[i])
    end
  end
""",
    1,
)

# PaintMiddle
text = text.replace(
    """function UI:PaintMiddle()
  local maxo = math.max(0, #state.mid - 16)
  state.midOff = math.min(state.midOff or 0, maxo)
  for i = 1, 16 do
    local row = state.mid[state.midOff + i]
    local b = midBtns[i]
""",
    """function UI:PaintMiddle()
  local vm = visM()
  local maxo = math.max(0, #state.mid - vm)
  state.midOff = math.min(state.midOff or 0, maxo)
  for i = 1, math.max(vm, #(midBtns or {})) do
    local row = state.mid[state.midOff + i]
    local b = ensureMidBtn(i)
""",
    1,
)

text = text.replace(
    """  if midScroll then midScroll:SetScroll(state.midOff, maxo, 16) end
end
""",
    """  if midScroll then midScroll:SetScroll(state.midOff, maxo, vm) end
end
""",
    1,
)

# PaintGroups
text = text.replace(
    """function UI:PaintGroups()
  local list = state.groupList or {}
  frame.count:SetText(#list > 1 and ((#list - 1) .. " Gruppen") or L("NO_GROUPS", "Keine Untergruppen"))
  for i = 1, GROUPS do
    local row = list[state.groupOff + i]
    local b = groupRows[i]
""",
    """function UI:PaintGroups()
  local list = state.groupList or {}
  local vg = visG()
  frame.count:SetText(#list > 1 and ((#list - 1) .. " Gruppen") or L("NO_GROUPS", "Keine Untergruppen"))
  for i = 1, math.max(vg, #(groupRows or {})) do
    local row = (i <= vg) and list[state.groupOff + i] or nil
    local b = ensureGroupRow(i)
""",
    1,
)

text = text.replace(
    """  local maxo = math.max(0, #(state.groupList or {}) - GROUPS)
  state.groupOff = math.min(state.groupOff or 0, maxo)
  if contentScroll then contentScroll:SetScroll(state.groupOff, maxo, GROUPS) end
end
""",
    """  local maxo = math.max(0, #(state.groupList or {}) - vg)
  state.groupOff = math.min(state.groupOff or 0, maxo)
  if contentScroll then contentScroll:SetScroll(state.groupOff, maxo, vg) end
end
""",
    1,
)

# PaintItems - replace function start through loop
old_paint_start = """function UI:PaintItems()
  if not itemRows then return end
  local n = #state.rows
  local raw = state._rawCount or n
  if n == 0 and raw > 0 and ns:FiltersActive() then
    frame.count:SetText(string.format("0 / %d (%s)", raw, L("FILTER_ACTIVE", "Filter aktiv")))
  else
    frame.count:SetText(n .. " " .. L("ITEMS", "Gegenstände"))
  end
  local maxo = math.max(0, n - ROWS)
  state.itemOff = math.min(state.itemOff or 0, maxo)
  for i = 1, ROWS do
    local row = itemRows[i]
    local data = state.rows[state.itemOff + i]
"""

new_paint_start = """function UI:PaintItems()
  if not itemRows then return end
  local vr = visR()
  local n = #state.rows
  local raw = state._rawCount or n
  if n == 0 and raw > 0 and ns:FiltersActive() then
    frame.count:SetText(string.format("0 / %d (%s)", raw, L("FILTER_ACTIVE", "Filter aktiv")))
  else
    frame.count:SetText(n .. " " .. L("ITEMS", "Gegenstände"))
  end
  local maxo = math.max(0, n - vr)
  state.itemOff = math.min(state.itemOff or 0, maxo)
  for i = 1, math.max(vr, #(itemRows or {})) do
    local row = ensureItemRow(i)
    local data = (i <= vr) and state.rows[state.itemOff + i] or nil
"""

if old_paint_start in text:
    text = text.replace(old_paint_start, new_paint_start, 1)
    print("OK PaintItems start")
else:
    print("WARN PaintItems start")

# In PaintItems spell branch, after setting src, call PaintRowMats; hide mats for items
# Find exclusive bind spell branch end star color and add PaintRowMats
text = text.replace(
    """        row.star.tex:SetVertexColor(0.35, 0.35, 0.35)
      elseif data.itemId then
""",
    """        row.star.tex:SetVertexColor(0.35, 0.35, 0.35)
        self:PaintRowMats(row, data.spellId)
      elseif data.itemId then
        self:ClearRowMats(row)
        row.name:SetPoint("RIGHT", row, "RIGHT", -40, 6)
        row.src:SetPoint("RIGHT", row, "RIGHT", -40, -10)
""",
    1,
)

# else hide branch clear mats
text = text.replace(
    """      else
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
""",
    """      else
        row:Hide()
        row.itemId = nil
        row.spellId = nil
        self:ClearRowMats(row)
        row.icon:SetTexture("Interface\\Icons\\INV_Misc_QuestionMark")
        row.name:SetText("")
        row.src:SetText("")
      end
    else
      row:Hide()
      row.itemId = nil
      row.spellId = nil
      self:ClearRowMats(row)
      row.icon:SetTexture("Interface\\Icons\\INV_Misc_QuestionMark")
      row.name:SetText("")
      row.src:SetText("")
    end
""",
    1,
)

text = text.replace(
    """  if contentScroll and state.rightMode == "items" then
    contentScroll:SetScroll(state.itemOff, maxo, ROWS)
  end
""",
    """  if contentScroll and state.rightMode == "items" then
    contentScroll:SetScroll(state.itemOff, maxo, vr)
  end
""",
    1,
)

# Fix PaintMiddle else branch to hide when i > vm
# After the if row then ... else hide - need to also hide when i > vm
# The loop already handles via row = state.mid[...] being nil for empty - but for i > vm we pass ensureMidBtn and should hide
# Update: `local row = state.mid[...]` only when i <= vm - already done similarly for groups

# scrollbar onChange still fine

# Toggle: relayout when shown
text = text.replace(
    """function UI:Toggle()
  local f = self:Create()
  f:SetShown(not f:IsShown())
  if f:IsShown() and not self._boot then
    self._boot = true
    self:SelectCategory("dungeons")
  end
end
""",
    """function UI:Toggle()
  local f = self:Create()
  f:SetShown(not f:IsShown())
  if f:IsShown() then
    self:RelayoutLists()
    if not self._boot then
      self._boot = true
      self:SelectCategory("dungeons")
    end
  end
end
""",
    1,
)

# Header comment
text = text.replace(
    "TOXIQLOOT modern 3-pane UI – Navigation 2.0",
    "TOXIQLOOT modern 3-pane UI – Navigation 2.0 + dynamic layout + inline mats",
    1,
)

if text == orig:
    raise SystemExit("no changes")
PATH.write_bytes(text.replace("\n", "\r\n").encode("utf-8"))
print(f"Wrote {PATH} ({len(text)} chars)")
