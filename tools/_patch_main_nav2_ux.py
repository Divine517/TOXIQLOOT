#!/usr/bin/env python3
"""Phase D/A/B UI patches for Main-nav2.lua."""
from __future__ import annotations

from pathlib import Path

p = Path(__file__).resolve().parents[1] / "UI" / "Main-nav2.lua"
t = p.read_text(encoding="utf-8")

# 1) locals
old = "local frame, itemRows, groupRows, midBtns, sideBtns, backBtn"
new = "local frame, itemRows, groupRows, midBtns, sideBtns, backBtn, midScroll, contentScroll, matsFrame"
if old not in t:
    raise SystemExit("locals missing")
t = t.replace(old, new, 1)

# 2) mid list: narrower buttons + scrollbar + wheel updates bar
old = """  midBtns = {}
  for i = 1, 16 do
    local b = CreateFrame("Button", nil, mid, "BackdropTemplate")
    b:SetHeight(28)
    b:SetPoint("TOPLEFT", 4, -28 - (i - 1) * 30)
    b:SetPoint("TOPRIGHT", -4, -28 - (i - 1) * 30)"""
new = """  midBtns = {}
  for i = 1, 16 do
    local b = CreateFrame("Button", nil, mid, "BackdropTemplate")
    b:SetHeight(28)
    b:SetPoint("TOPLEFT", 4, -28 - (i - 1) * 30)
    b:SetPoint("TOPRIGHT", -12, -28 - (i - 1) * 30)"""
if old not in t:
    raise SystemExit("mid buttons missing")
t = t.replace(old, new, 1)

old = """  mid:EnableMouseWheel(true)
  mid:SetScript("OnMouseWheel", function(_, d)
    local maxo = math.max(0, #state.mid - 16)
    state.midOff = math.min(maxo, math.max(0, state.midOff - d * 3))
    UI:PaintMiddle()
  end)
  frame.mid = mid"""
new = """  midScroll = ns.Scrollbar:Create(mid, {
    width = 5,
    onChange = function(off)
      state.midOff = off
      UI:PaintMiddle()
    end,
  })
  midScroll:SetPoint("TOPRIGHT", mid, "TOPRIGHT", -2, -28)
  midScroll:SetPoint("BOTTOMRIGHT", mid, "BOTTOMRIGHT", -2, 6)

  mid:EnableMouseWheel(true)
  mid:SetScript("OnMouseWheel", function(_, d)
    local maxo = math.max(0, #state.mid - 16)
    state.midOff = math.min(maxo, math.max(0, state.midOff - d * 3))
    UI:PaintMiddle()
  end)
  frame.mid = mid"""
if old not in t:
    raise SystemExit("mid wheel missing")
t = t.replace(old, new, 1)

# 3) content wheel + scrollbar
old = """  content:EnableMouseWheel(true)
  content:SetScript("OnMouseWheel", function(_, d)
    if state.rightMode == "groups" then
      local maxo = math.max(0, #(state.groupList or {}) - GROUPS)
      state.groupOff = math.min(maxo, math.max(0, state.groupOff - d * 3))
      UI:PaintGroups()
    else
      local maxo = math.max(0, #state.rows - ROWS)
      state.itemOff = math.min(maxo, math.max(0, state.itemOff - d * 3))
      UI:PaintItems()
    end
  end)"""
new = """  contentScroll = ns.Scrollbar:Create(content, {
    width = 5,
    onChange = function(off)
      if state.rightMode == "groups" then
        state.groupOff = off
        UI:PaintGroups()
      else
        state.itemOff = off
        UI:PaintItems()
      end
    end,
  })
  contentScroll:SetPoint("TOPRIGHT", content, "TOPRIGHT", -4, -78)
  contentScroll:SetPoint("BOTTOMRIGHT", content, "BOTTOMRIGHT", -4, 8)

  content:EnableMouseWheel(true)
  content:SetScript("OnMouseWheel", function(_, d)
    if state.rightMode == "groups" then
      local maxo = math.max(0, #(state.groupList or {}) - GROUPS)
      state.groupOff = math.min(maxo, math.max(0, state.groupOff - d * 3))
      UI:PaintGroups()
    else
      local maxo = math.max(0, #state.rows - ROWS)
      state.itemOff = math.min(maxo, math.max(0, state.itemOff - d * 3))
      UI:PaintItems()
    end
  end)"""
if old not in t:
    raise SystemExit("content wheel missing")
t = t.replace(old, new, 1)

# shrink group/item right padding for scrollbar
t = t.replace(
    'b:SetPoint("TOPRIGHT", -18, -78 - (i - 1) * 34)',
    'b:SetPoint("TOPRIGHT", -22, -78 - (i - 1) * 34)',
    1,
)
# only first occurrence for groups - replace_all for both group and item
t = t.replace(
    'row:SetPoint("TOPRIGHT", -18, -78 - (i - 1) * 46)',
    'row:SetPoint("TOPRIGHT", -22, -78 - (i - 1) * 46)',
)

# 4) PaintMiddle scrollbar
old = """function UI:PaintMiddle()
  for i = 1, 16 do
    local row = state.mid[state.midOff + i]
    local b = midBtns[i]
    if row then
      b:Show()
      b.entryId = row.entryId
      local label = row.label or "?"
      if row.status == "incomplete" then label = "|cffffbf4d" .. label .. "|r"
      elseif row.status == "unconfirmed" then label = "|cffe8616b" .. label .. "|r" end
      b.text:SetText(label)
      local on = (row.entryId == state.entryId)
      b:SetBackdropColor(on and T.ACCENT[1] or 0, on and T.ACCENT[2] or 0, on and T.ACCENT[3] or 0, on and 0.18 or 0)
      T.Text(b.text, on and T.TEXT or T.DIM)
    else
      b:Hide()
      b.entryId = nil
    end
  end
end"""
new = """function UI:PaintMiddle()
  local maxo = math.max(0, #state.mid - 16)
  state.midOff = math.min(state.midOff or 0, maxo)
  for i = 1, 16 do
    local row = state.mid[state.midOff + i]
    local b = midBtns[i]
    if row then
      b:Show()
      b.entryId = row.entryId
      local label = row.label or "?"
      if row.status == "incomplete" then label = "|cffffbf4d" .. label .. "|r"
      elseif row.status == "unconfirmed" then label = "|cffe8616b" .. label .. "|r" end
      b.text:SetText(label)
      local on = (row.entryId == state.entryId)
      b:SetBackdropColor(on and T.ACCENT[1] or 0, on and T.ACCENT[2] or 0, on and T.ACCENT[3] or 0, on and 0.18 or 0)
      T.Text(b.text, on and T.TEXT or T.DIM)
    else
      b:Hide()
      b.entryId = nil
    end
  end
  if midScroll then midScroll:SetScroll(state.midOff, maxo, 16) end
end"""
if old not in t:
    raise SystemExit("PaintMiddle missing")
t = t.replace(old, new, 1)

# 5) PaintGroups scrollbar at end - inject before final end
old = """      b.groupId, b.isAll = nil, nil
    end
  end
end

function UI:ShowCategoryRoot()"""
new = """      b.groupId, b.isAll = nil, nil
    end
  end
  local maxo = math.max(0, #(state.groupList or {}) - GROUPS)
  state.groupOff = math.min(state.groupOff or 0, maxo)
  if contentScroll then contentScroll:SetScroll(state.groupOff, maxo, GROUPS) end
end

function UI:ShowCategoryRoot()"""
if old not in t:
    raise SystemExit("PaintGroups end missing")
t = t.replace(old, new, 1)

# 6) Replace PaintItems entirely for spell/item + droprate + scrollbar
old = """function UI:PaintItems()
  if not itemRows then return end
  local n = #state.rows
  local raw = state._rawCount or n
  if n == 0 and raw > 0 and ns:FiltersActive() then
    frame.count:SetText(string.format("0 / %d (%s)", raw, L("FILTER_ACTIVE", "Filter aktiv")))
  else
    frame.count:SetText(n .. " " .. L("ITEMS", "Gegenstände"))
  end
  for i = 1, ROWS do
    local row = itemRows[i]
    local data = state.rows[state.itemOff + i]
    if data then
      row:Show()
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
      local src = (data.groupName or "") .. string.format("  |cff666666#%d|r", data.itemId)
      row.src:SetText(src)
      local fav = ns:IsFavourite(data.itemId)
      row.star.tex:SetVertexColor(fav and 1 or 0.35, fav and 0.82 or 0.35, fav and 0 or 0.35)
    else
      row:Hide()
      row.itemId = nil
      row.icon:SetTexture(nil)
      row.name:SetText("")
      row.src:SetText("")
    end
  end
  self:UpdateFilterLabel()
end"""

# file may have single backslash - read actual PaintItems from file after previous patches
import re

m = re.search(r"function UI:PaintItems\(\).*?\nend\n\nfunction UI:ShowSearch", t, re.S)
if not m:
    raise SystemExit("PaintItems block not found via regex")
paint_new = r'''function UI:PaintItems()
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
    if data then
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
  end
  if contentScroll and state.rightMode == "items" then
    contentScroll:SetScroll(state.itemOff, maxo, ROWS)
  end
  self:UpdateFilterLabel()
end

function UI:ShowSearch'''
t = t[: m.start()] + paint_new + t[m.end() :]

# 7) OnItemInfo + pending timer + mats helpers
old = """function UI:OnItemInfo()
  if frame and frame:IsShown() and state.rightMode == "items" then
    self:PaintItems()
  end
end"""
new = """function UI:OnItemInfo()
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

function UI:EnsureMatsFrame()
  if matsFrame then return matsFrame end
  matsFrame = CreateFrame("Frame", "TOXIQLOOTMatsFrame", frame, "BackdropTemplate")
  matsFrame:SetSize(320, 160)
  matsFrame:SetPoint("CENTER", frame, "CENTER", 40, 10)
  matsFrame:SetFrameStrata("DIALOG")
  T.Paint(matsFrame, T.CARD, 0.98)
  matsFrame:Hide()
  matsFrame.title = matsFrame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
  matsFrame.title:SetPoint("TOPLEFT", 12, -10)
  T.Text(matsFrame.title, T.TITLE)
  matsFrame.sub = matsFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
  matsFrame.sub:SetPoint("TOPLEFT", 12, -28)
  T.Text(matsFrame.sub, T.DIM)
  matsFrame.source = matsFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
  matsFrame.source:SetPoint("BOTTOMLEFT", 12, 12)
  matsFrame.source:SetPoint("BOTTOMRIGHT", -12, 12)
  matsFrame.source:SetJustifyH("LEFT")
  T.Text(matsFrame.source, T.DIM)
  matsFrame.close = CreateFrame("Button", nil, matsFrame, "BackdropTemplate")
  matsFrame.close:SetSize(22, 22)
  matsFrame.close:SetPoint("TOPRIGHT", -8, -8)
  T.Paint(matsFrame.close, T.SURFACE, 1)
  matsFrame.close.text = matsFrame.close:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  matsFrame.close.text:SetPoint("CENTER")
  matsFrame.close.text:SetText("X")
  matsFrame.close:SetScript("OnClick", function() matsFrame:Hide() end)
  matsFrame.icons = {}
  for i = 1, 8 do
    local ic = CreateFrame("Button", nil, matsFrame)
    ic:SetSize(32, 32)
    ic:SetPoint("TOPLEFT", 12 + (i - 1) * 38, -56)
    ic.tex = ic:CreateTexture(nil, "ARTWORK")
    ic.tex:SetAllPoints()
    ic.count = ic:CreateFontString(nil, "OVERLAY", "NumberFontNormalSmall")
    ic.count:SetPoint("BOTTOMRIGHT", 0, 0)
    ic:Hide()
    matsFrame.icons[i] = ic
  end
  return matsFrame
end

function UI:RefreshMatsFrame()
  if not matsFrame or not matsFrame.spellId then return end
  UI:ShowProfessionMats(matsFrame.spellId, true)
end

function UI:ShowProfessionMats(spellId, quiet)
  local info = ns:ProfessionMats(spellId)
  local f = self:EnsureMatsFrame()
  f.spellId = spellId
  f.title:SetText(ns:ProfessionSpellName(spellId))
  f.sub:SetText(info and info.skill or L("PROF_DETAIL", "Rezept-Details"))
  local srcBits = {}
  if info and info.recipeItemId then
    ns:RequestItem(info.recipeItemId)
    table.insert(srcBits, "Rezeptgegenstand #" .. info.recipeItemId)
    local sources = ns:GetItemSources(info.recipeItemId)
    if sources and #sources > 0 then
      for i = 1, math.min(3, #sources) do
        local s = sources[i]
        table.insert(srcBits, (s.entryName or "?") .. " › " .. (s.groupName or "?"))
      end
    else
      table.insert(srcBits, L("RECIPE_SOURCE_UNKNOWN", "Rezeptfundort: unbekannt / Lehrer"))
    end
  else
    table.insert(srcBits, L("RECIPE_TRAINER", "Typischerweise Berufslehrer / bereits bekannt"))
  end
  f.source:SetText(table.concat(srcBits, "  ·  "))
  for i = 1, 8 do
    local ic = f.icons[i]
    ic:Hide()
    ic:SetScript("OnEnter", nil)
  end
  local slot = 1
  if info and info.createdItemId then
    local ic = f.icons[slot]
    ns:RequestItem(info.createdItemId)
    ic.tex:SetTexture(ns:ItemIcon(info.createdItemId))
    ic.count:SetText(info.qty and info.qty > 1 and tostring(info.qty) or "")
    ic.itemId = info.createdItemId
    ic:Show()
    ic:SetScript("OnEnter", function(self)
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
      if GameTooltip.SetItemByID then GameTooltip:SetItemByID(self.itemId) end
      GameTooltip:Show()
    end)
    ic:SetScript("OnLeave", function() GameTooltip:Hide() end)
    slot = slot + 1
  end
  if info then
    for _, mrow in ipairs(info.mats or {}) do
      if slot > 8 then break end
      local ic = f.icons[slot]
      ns:RequestItem(mrow.itemId)
      ic.tex:SetTexture(ns:ItemIcon(mrow.itemId))
      ic.count:SetText(tostring(mrow.count or 1))
      ic.itemId = mrow.itemId
      ic:Show()
      ic:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        if GameTooltip.SetItemByID then GameTooltip:SetItemByID(self.itemId) end
        GameTooltip:Show()
      end)
      ic:SetScript("OnLeave", function() GameTooltip:Hide() end)
      slot = slot + 1
    end
  end
  if not quiet then f:Show() end
end"""
if old not in t:
    raise SystemExit("OnItemInfo missing")
t = t.replace(old, new, 1)

# 8) Row click: profession opens mats; tooltip for spells
# Update OnEnter for rows - find the OnEnter in Create that uses itemId only
old_enter = """    row:SetScript("OnEnter", function(self)
      self:SetBackdropColor(1, 1, 1, 0.08)
      if not self.itemId then return end
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
      if GameTooltip.SetItemByID then GameTooltip:SetItemByID(self.itemId)
      else
        local link = ns:ItemLink(self.itemId)
        if link then GameTooltip:SetHyperlink(link) end
      end
      GameTooltip:AddLine("ID " .. self.itemId, 0.5, 0.5, 0.5)
      GameTooltip:Show()
      ns:RequestItem(self.itemId)
    end)"""
new_enter = """    row:SetScript("OnEnter", function(self)
      self:SetBackdropColor(1, 1, 1, 0.08)
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
      if self.spellId then
        if GameTooltip.SetSpellByID then GameTooltip:SetSpellByID(self.spellId)
        else GameTooltip:AddLine(ns:ProfessionSpellName(self.spellId)) end
        GameTooltip:AddLine("SpellID " .. self.spellId, 0.5, 0.5, 0.5)
        GameTooltip:AddLine(L("CLICK_MATS", "Klicken: Materialien / Ergebnis"), 0.6, 0.8, 0.6)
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
    end)"""
if old_enter not in t:
    raise SystemExit("OnEnter missing")
t = t.replace(old_enter, new_enter, 1)

old_click = """    row:SetScript("OnClick", function(self, button)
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
    end)"""
new_click = """    row:SetScript("OnClick", function(self, button)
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
    end)"""
if old_click not in t:
    raise SystemExit("OnClick missing")
t = t.replace(old_click, new_click, 1)

# 9) RefreshItems: pre-request all base rows
old_ref = """function UI:RefreshItems()
  if ns.db then ns.db.filters = ns:SanitizeFilters(ns.db.filters) end
  local base = self:GetBaseRows()
  state._rawCount = #base
  state.rows = ns:FilterRows(base, ns.db and ns.db.filters)
  if state._rawCount > 0 and #state.rows == 0 and ns:FiltersActive(ns.db.filters) then
    ns.db.filters = ns:DefaultFilters()
    state.rows = base
    ns:Print("Filter hat alle Items ausgeblendet – Filter zurückgesetzt.")
  end
  state.itemOff = 0
  self:UpdateFilterLabel()
  if state.rightMode == "items" then self:PaintItems() end
end"""
new_ref = """function UI:RefreshItems()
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
end"""
if old_ref not in t:
    raise SystemExit("RefreshItems missing")
t = t.replace(old_ref, new_ref, 1)

# FilterRows may assume itemId - check Filter.lua later

p.write_text(t, encoding="utf-8")
print("Main-nav2 UX patched OK, bytes", p.stat().st_size)
