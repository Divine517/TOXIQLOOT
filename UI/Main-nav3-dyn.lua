--[[
  TOXIQLOOT UI – drop % with boss-scoped Everloot binding when entry/group known.
  Generated from Main-nav2-dyn-pct.lua
]]
--[[
  TOXIQLOOT UI – Navigation 3.0 expandable mid tree (from nav2-dyn-boss).
  Generated from Main-nav2-dyn.lua by tools/_build_main_nav2_dyn_pct.py
  Preserves Navigation 2.0, dyn size, thin scrollbars, recipe fundort.
]]
--[[
  TOXIQLOOT modern 3-pane UI – Navigation 2.0 + dynamic layout + inline mats
  Left: categories (fixed)
  Mid: entries of category (fixed until category changes)
  Right: groups overview OR item list for selected group (+ Zurueck)
]]
local _, ns = ...
local T = ns.Theme
ns.UI = ns.UI or {}
local UI = ns.UI

local function L(key, fb) return ns:LText(key, fb) end

local function groupDisplayName(name)
  if ns.ProfessionGroupLabel then return ns:ProfessionGroupLabel(name) end
  if ns.CraftingGroupLabel then return ns:CraftingGroupLabel(name) end
  return name
end

local ROWS_MAX = 40
local GROUPS_MAX = 40
local MID_MAX = 40
local ITEM_ROW_H = 46 -- Boss/Loot: Name + Meta
local RECIPE_ROW_H = 58 -- Rezepte: Name + Meta + gelber Fundort
local ACQ_ROW_H = 20 -- compact source rows (UX Variante A)
local GROUP_ROW_H = 34
local MID_ROW_H = 30
local ITEM_TOP = 78
local GROUP_TOP = 78
local MID_TOP = 28
local MAT_ICON = 22
local MAT_GAP = 4
local FUNDORT_YELLOW = { 1.00, 0.92, 0.20 }

local state -- assigned below; forward-declared so currentItemRowH sees the upvalue

local function isRecipeCategory(cat)
  return cat == "crafting" or cat == "craftablesets"
end

local function currentItemRowH()
  -- Erstmal nur Berufe / Herstellbare Sets brauchen die dritte Fundort-Zeile
  if state and isRecipeCategory(state.category) then return RECIPE_ROW_H end
  return ITEM_ROW_H
end
local frame, itemRows, groupRows, midBtns, sideBtns, backBtn, midScroll, contentScroll, matsFrame, profSortBtn
local visRows, visGroups, visMid = 11, 12, 16

state = {
  expandedEntryId = nil, -- Nav3: one expanded entry in mid
  expandedItemId = nil, -- item list: acquisition expand (itemId)
  expandedSpellId = nil, -- recipe list: source expand (spellId); exclusive with expandedItemId
  category = "dungeons",
  entryId = nil,
  groupId = nil,
  rightMode = "empty", -- empty | groups | items
  rows = {},
  mid = {},
  midOff = 0,
  itemOff = 0,
  groupOff = 0,
  _rawCount = 0,
  _listGen = 0,
  visRows = 11,
  visGroups = 12,
  visMid = 16,
  memory = {},
}

local function btn(parent, w, h)
  local b = CreateFrame("Button", nil, parent, "BackdropTemplate")
  b:SetSize(w or 120, h or 28)
  T.Paint(b, T.SURFACE, 1)
  b.text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  b.text:SetPoint("CENTER")
  b:SetScript("OnEnter", function(self)
    if not self.active then T.Paint(self, T.RAISED, 1) end
  end)
  b:SetScript("OnLeave", function(self)
    if self.active then T.Paint(self, T.RAISED, 1) else T.Paint(self, T.SURFACE, 1) end
  end)
  function b:SetActive(on)
    self.active = on and true or false
    T.Paint(self, on and T.RAISED or T.SURFACE, 1)
    T.Text(self.text, on and T.ACCENT or T.TEXT)
  end
  return b
end

local function saveFramePos()
  if not frame then return end
  local left, bottom = frame:GetLeft(), frame:GetBottom()
  if not left or not bottom then return end
  frame:ClearAllPoints()
  frame:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", left, bottom)
  ns.db.point, ns.db.x, ns.db.y = "BOTTOMLEFT", left, bottom
end

local function saveMem()
  local cat = state.category
  if not cat or cat == "favourites" or cat == "search" then return end
  state.memory[cat] = {
    entryId = state.entryId,
    groupId = state.groupId,
    rightMode = state.rightMode,
    expandedEntryId = state.expandedEntryId,
  }
end


local function visR() return state.visRows or visRows or 11 end
local function visG() return state.visGroups or visGroups or 12 end
local function visM() return state.visMid or visMid or 16 end

-- Nav3 tree (expandable subgroups in mid) only for these categories; others keep Nav2 groups-mode.
local function isTreeEntry(e)
  return e ~= nil and (
    isRecipeCategory(e.category)
    or e.category == "dungeons"
    or e.category == "raids"
    or e.category == "world"
  )
end

-- Expand/collapse is decided here only; SelectEntry never touches state.expandedEntryId.
local function onMidClick(self)
  if self.rowKind == "group" and self.groupId then
    if self.entryId and self.entryId ~= state.entryId then
      state.expandedEntryId = self.entryId
      UI:SelectEntry(self.entryId, true)
    end
    UI:SelectGroup(self.groupId)
  elseif self.entryId then
    local e = ns:GetEntry(self.entryId)
    if isTreeEntry(e) then
      if state.expandedEntryId == self.entryId then
        state.expandedEntryId = nil
      else
        state.expandedEntryId = self.entryId
      end
      -- Already selected with items on the right: only toggle the tree, keep contents.
      if self.entryId == state.entryId and state.rightMode == "items" then
        UI:PaintMiddle()
        saveMem()
        return
      end
    end
    UI:SelectEntry(self.entryId)
  end
end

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
  b:SetScript("OnClick", onMidClick)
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

-- Fundort nur Rezepte: echter Muster-Drop (bester Mob/Ort + Chance), sonst leer
local function formatRecipeFundort(data)
  if not data or not data.spellId then return "" end
  if ns.GetRecipeFundortText then
    return ns:GetRecipeFundortText(data.spellId) or ""
  end
  return ""
end

-- recipe=true → 3 Zeilen inkl. gelbem Fundort; sonst klassische 2-Zeilen-Lootzeile
local function layoutRowTexts(row, rightPad, recipe)
  if not row then return end
  rightPad = rightPad or 40
  if recipe then
    if row.name then
      row.name:ClearAllPoints()
      row.name:SetPoint("LEFT", row.ring, "RIGHT", 10, 14)
      row.name:SetPoint("RIGHT", row, "RIGHT", -rightPad, 14)
    end
    if row.src then
      row.src:ClearAllPoints()
      row.src:SetPoint("LEFT", row.ring, "RIGHT", 10, 0)
      row.src:SetPoint("RIGHT", row, "RIGHT", -rightPad, 0)
    end
    if row.fundort then
      row.fundort:Show()
      row.fundort:ClearAllPoints()
      row.fundort:SetPoint("LEFT", row.ring, "RIGHT", 10, -14)
      row.fundort:SetPoint("RIGHT", row, "RIGHT", -rightPad, -14)
    end
  else
    if row.name then
      row.name:ClearAllPoints()
      row.name:SetPoint("LEFT", row.ring, "RIGHT", 10, 6)
      row.name:SetPoint("RIGHT", row, "RIGHT", -rightPad, 6)
    end
    if row.src then
      row.src:ClearAllPoints()
      row.src:SetPoint("LEFT", row.ring, "RIGHT", 10, -10)
      row.src:SetPoint("RIGHT", row, "RIGHT", -rightPad, -10)
    end
    if row.fundort then
      row.fundort:SetText("")
      row.fundort:Hide()
    end
  end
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

local EXPAND_TEX_PLUS = "Interface\\Buttons\\UI-PlusButton-Up"
local EXPAND_TEX_MINUS = "Interface\\Buttons\\UI-MinusButton-Up"
local EXPAND_TEX_HILITE = "Interface\\Buttons\\UI-PlusButton-Hilight"

local function setExpandGlyph(b, open)
  if not b then return end
  b.open = open and true or false
  b.tex:SetTexture(open and EXPAND_TEX_MINUS or EXPAND_TEX_PLUS)
  b.tex:Show()
  b:SetBackdropColor(0, 0, 0, open and 0.35 or 0.2)
end

local function attachExpandBtn(row)
  if row.expandBtn then return end
  local b = CreateFrame("Button", nil, row, "BackdropTemplate")
  b:SetSize(18, 18)
  b:SetPoint("LEFT", 6, 0)
  b:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8" })
  b.tex = b:CreateTexture(nil, "ARTWORK")
  b.tex:SetSize(16, 16)
  b.tex:SetPoint("CENTER")
  b:SetHighlightTexture(EXPAND_TEX_HILITE, "ADD")
  b:RegisterForClicks("AnyUp")
  b:SetScript("OnClick", function()
    if IsModifiedClick("CHATLINK") then
      if row.spellId then
        ns:InsertRecipeChatLink(row.spellId, row.createdItemId)
      elseif row.itemId then
        ns:InsertItemChatLink(row.itemId)
      end
      return
    end
    UI:ToggleRowExpand(row)
  end)
  b:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:AddLine(self.open and "Quellen zuklappen" or "Quellen aufklappen", 1, 1, 1)
    GameTooltip:Show()
  end)
  b:SetScript("OnLeave", function() GameTooltip:Hide() end)
  setExpandGlyph(b, false)
  b:Hide()
  row.expandBtn = b
end

local function ensureItemRow(i)
  if itemRows[i] then
    attachMatIcons(itemRows[i])
    attachExpandBtn(itemRows[i])
    return itemRows[i]
  end
  local content = frame.content
  local row = CreateFrame("Button", nil, content, "BackdropTemplate")
  row:SetHeight(currentItemRowH() - 4)
  row:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8" })
  row:SetBackdropColor(1, 1, 1, 0.035)
  row.ring = row:CreateTexture(nil, "ARTWORK")
  row.ring:SetSize(34, 34)
  row.ring:SetPoint("LEFT", 28, 0)
  row.icon = row:CreateTexture(nil, "OVERLAY")
  row.icon:SetSize(30, 30)
  row.icon:SetPoint("CENTER", row.ring, "CENTER")
  row.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
  row.name = row:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  row.name:SetJustifyH("LEFT")
  row.src = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
  row.src:SetJustifyH("LEFT")
  T.Text(row.src, T.DIM)
  row.fundort = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
  row.fundort:SetJustifyH("LEFT")
  T.Text(row.fundort, FUNDORT_YELLOW)
  row.fundort:Hide()
  layoutRowTexts(row, 40, false)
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
    if self.acqText then
      GameTooltip:AddLine(self.acqText, 0.85, 0.92, 0.85, true)
      local tips = self.acqTipLines
      if tips then
        for ti = 1, #tips do
          GameTooltip:AddLine(tips[ti], 0.65, 0.68, 0.72, true)
        end
      elseif self.name and self.name.IsTruncated and self.name:IsTruncated() then
        -- text-only fallback already added as title
      end
      GameTooltip:Show()
      return
    end
    if not self.itemId then return end
    if GameTooltip.SetItemByID then GameTooltip:SetItemByID(self.itemId)
    else
      local link = ns:ItemTooltipHyperlink(self.itemId)
      if link then GameTooltip:SetHyperlink(link) end
    end
    GameTooltip:AddLine("ID " .. self.itemId, 0.5, 0.5, 0.5)
    if ns.GetDropChanceTooltipLines then
      local lines = ns:GetDropChanceTooltipLines(self.itemId)
      for i = 1, #lines do
        GameTooltip:AddLine(lines[i], 0.7, 0.7, 0.7)
      end
    else
      local drop = ns:GetDropRateText(self.itemId)
      if drop then GameTooltip:AddLine(drop, 0.7, 0.7, 0.7) end
    end
    GameTooltip:Show()
    ns:RequestItem(self.itemId)
  end)
  row:SetScript("OnLeave", function(self)
    self:SetBackdropColor(1, 1, 1, 0.035)
    GameTooltip:Hide()
  end)
  row:SetScript("OnClick", function(self, button)
    -- CHATLINK before any panel open: recipes previously skipped linking entirely.
    if IsModifiedClick("CHATLINK") then
      if self.spellId then
        ns:InsertRecipeChatLink(self.spellId, self.createdItemId)
      elseif self.itemId then
        ns:InsertItemChatLink(self.itemId)
      end
      return
    end
    -- Phase 5: Ctrl on crafted loot item → Rezept-Mats; spell rows still open mats
    if self.itemId and not self.spellId and IsControlKeyDown and IsControlKeyDown() then
      if UI:ShowProfessionMatsForCreatedItem(self.itemId) then
        return
      end
    end
    if self.spellId then
      UI:ShowProfessionMats(self.spellId, false, self.createdItemId)
      return
    end
    if self.acqText then
      return -- acquisition detail rows are not interactive beyond display
    end
    if not self.itemId then return end
    if button == "RightButton" or IsAltKeyDown() then
      ns:ToggleFavourite(self.itemId)
      UI:PaintItems()
      return
    end
    -- Left click: toggle expandable acquisition sources
    UI:ToggleRowExpand(self)
  end)
  row.star:SetScript("OnClick", function()
    if row.itemId then ns:ToggleFavourite(row.itemId) UI:PaintItems() end
  end)
  attachMatIcons(row)
  attachExpandBtn(row)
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
    ic:SetScript("OnClick", nil)
  end
  if row.matMore then row.matMore:Hide() end
  if row.matMoreBtn then row.matMoreBtn:Hide() end
  row._matOverflow = nil
end

function UI:PaintRowMats(row, spellId)
  self:ClearRowMats(row)
  local useFo = row and row._recipeFundort
  if not spellId or not row.matIcons then
    layoutRowTexts(row, 40, useFo)
    return
  end
  local info = ns:ProfessionMats(spellId)
  if not info then
    layoutRowTexts(row, 40, useFo)
    return
  end
  local mats = info.mats or {}
  -- enchant with empty mats list is valid (no reagents) — leave blank
  if #mats == 0 then
    layoutRowTexts(row, 40, useFo)
    return
  end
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
        local link = ns:ItemTooltipHyperlink(self.itemId)
        if link then GameTooltip:SetHyperlink(link) end
      end
      if mr.count then GameTooltip:AddLine("x" .. tostring(mr.count), 0.8, 0.8, 0.8) end
      GameTooltip:Show()
    end)
    ic:SetScript("OnClick", function(self)
      if self.itemId and IsModifiedClick("CHATLINK") then
        ns:InsertItemChatLink(self.itemId)
        return
      end
      local parent = self:GetParent()
      if parent and parent.spellId then
        UI:ShowProfessionMats(parent.spellId, false, parent.createdItemId)
      end
    end)
    x = x - (MAT_ICON + MAT_GAP)
  end
  if needMore then
    local left = #mats - maxShow
    row.matMore:SetText("+" .. left)
    row.matMore:ClearAllPoints()
    row.matMore:SetPoint("RIGHT", row.star, "LEFT", x, 0)
    row.matMore:Show()
    row._matOverflow = {}
    for m = maxShow + 1, #mats do
      row._matOverflow[#row._matOverflow + 1] = mats[m]
    end
    if not row.matMoreBtn then
      row.matMoreBtn = CreateFrame("Button", nil, row)
      row.matMoreBtn:SetSize(28, MAT_ICON)
      row.matMoreBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
      row.matMoreBtn:SetScript("OnEnter", function(self)
        local overflow = row._matOverflow
        if not overflow or #overflow == 0 then return end
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:AddLine("Weitere Materialien", 1, 1, 1)
        for oi = 1, #overflow do
          local om = overflow[oi]
          local nm = ns:ItemName(om.itemId)
          GameTooltip:AddLine(string.format("%dx %s (#%d)", om.count or 1, nm or "?", om.itemId), 0.8, 0.8, 0.8)
        end
        GameTooltip:Show()
      end)
    end
    row.matMoreBtn:ClearAllPoints()
    row.matMoreBtn:SetPoint("RIGHT", row.star, "LEFT", x, 0)
    row.matMoreBtn:Show()
  else
    row._matOverflow = nil
    if row.matMoreBtn then row.matMoreBtn:Hide() end
  end
  -- shrink text columns to not overlap mats
  local rightPad = 36 + (maxShow + (needMore and 1 or 0)) * (MAT_ICON + MAT_GAP) + 8
  layoutRowTexts(row, rightPad, row._recipeFundort)
end

function UI:RelayoutLists()
  if not frame or not frame.content or not frame.mid then return end
  if not itemRows then return end
  local ch = frame.content:GetHeight() or 0
  local mh = frame.mid:GetHeight() or 0
  if ch < 50 then ch = 400 end
  if mh < 50 then mh = 400 end
  local rowH = currentItemRowH()
  -- Enough widgets for compact acq packing (many short rows in one viewport)
  local vr = math.max(3, math.min(ROWS_MAX, math.floor((ch - ITEM_TOP - 10) / ACQ_ROW_H)))
  local vg = math.max(3, math.min(GROUPS_MAX, math.floor((ch - GROUP_TOP - 10) / GROUP_ROW_H)))
  local vm = math.max(3, math.min(MID_MAX, math.floor((mh - MID_TOP - 8) / MID_ROW_H)))
  state.visRows, state.visGroups, state.visMid = vr, vg, vm
  state._contentPixelH = math.max(0, ch - ITEM_TOP - 10)
  visRows, visGroups, visMid = vr, vg, vm

  for i = 1, math.max(vr, #(itemRows or {})) do
    local row = ensureItemRow(i)
    row:SetHeight(rowH - 4)
    row:ClearAllPoints()
    if i <= vr then
      -- Final TOP offsets are assigned in PaintItems (mixed item/acq heights).
      row:SetPoint("TOPLEFT", 10, -ITEM_TOP - (i - 1) * ACQ_ROW_H)
      row:SetPoint("TOPRIGHT", -22, -ITEM_TOP - (i - 1) * ACQ_ROW_H)
    else
      row:Hide()
      row.itemId, row.spellId, row.createdItemId = nil, nil, nil
      self:ClearRowMats(row)
      if row.fundort then row.fundort:SetText("") row.fundort:Hide() end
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

  -- clamp scroll offsets (PaintItems recomputes mixed-height max offset)
  if state.rightMode == "items" then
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

function UI:ApplyLayout()
  if not frame then return end
  local db = ns.db
  local point = db.point or "CENTER"
  if point == "TOP" or point == "TOPLEFT" or point == "TOPRIGHT" then
    point = "CENTER"
    db.point, db.x, db.y = "CENTER", 0, 0
  end
  frame:ClearAllPoints()
  frame:SetPoint(point, UIParent, point, db.x or 0, db.y or 0)
  frame:SetSize(db.width or 980, db.height or 640)
  frame:SetScale(db.scale or 1)
  T.Paint(frame, T.WINDOW, db.opacity or 0.97)
end

function UI:Create()
  if frame then return frame end
  frame = CreateFrame("Frame", "TOXIQLOOTFrame", UIParent, "BackdropTemplate")
  frame:SetFrameStrata("HIGH")
  frame:SetToplevel(true)
  frame:SetMovable(true)
  frame:SetResizable(true)
  if frame.SetResizeBounds then frame:SetResizeBounds(800, 500, 1400, 900) end
  frame:EnableMouse(true)
  frame:SetClampedToScreen(true)
  frame:Hide()
  tinsert(UISpecialFrames, "TOXIQLOOTFrame")
  -- matsFrame stays parented to UIParent (saved position is UIParent-relative), so close it here.
  frame:HookScript("OnHide", function()
    if matsFrame then matsFrame:Hide() end
  end)
  T.Paint(frame, T.WINDOW, 0.97)

  local titleBar = CreateFrame("Frame", nil, frame)
  titleBar:SetHeight(42)
  titleBar:SetPoint("TOPLEFT", 1, -1)
  titleBar:SetPoint("TOPRIGHT", -1, -1)
  titleBar:EnableMouse(true)
  titleBar:RegisterForDrag("LeftButton")
  titleBar:SetScript("OnDragStart", function() frame:StartMoving() end)
  titleBar:SetScript("OnDragStop", function()
    frame:StopMovingOrSizing()
    saveFramePos()
  end)

  local title = titleBar:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
  title:SetPoint("LEFT", 14, 0)
  title:SetText("|cff33ff99TOXIQ|r|cffffffffLOOT|r")
  local sub = titleBar:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
  sub:SetPoint("LEFT", title, "RIGHT", 10, 0)
  T.Text(sub, T.DIM)
  sub:SetText(L("SUBTITLE", "Forever · eigenständig"))

  local close = btn(titleBar, 28, 28)
  close.text:SetText("X")
  close:SetPoint("RIGHT", -10, 0)
  close:SetScript("OnClick", function() frame:Hide() end)

  if ns.CycleFactionView then
    local fb = btn(titleBar, 84, 28)
    fb:SetPoint("RIGHT", close, "LEFT", -6, 0)
    fb:SetScript("OnClick", function()
      ns:CycleFactionView()
      UI:ApplyFactionView()
    end)
    fb:HookScript("OnEnter", function(self)
      GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
      GameTooltip:AddLine("Fraktionsblick: " .. ns:FactionViewLabel())
      GameTooltip:AddLine("Auto = Fraktion des Charakters · Allianz · Horde · Beide", 0.8, 0.8, 0.8, true)
      GameTooltip:AddLine("Blendet nur belegte Gegenfraktions-Belohnungen aus (PvP, Reittiere, Wappenröcke, Fraktionsquests). Unbekanntes bleibt sichtbar; Rezepte bleiben sichtbar, passende Händler zuerst.", 0.6, 0.6, 0.6, true)
      GameTooltip:Show()
    end)
    fb:HookScript("OnLeave", function() GameTooltip:Hide() end)
    fb.text:SetText(ns:FactionViewLabel())
    frame.factionBtn = fb
  end

  local search = CreateFrame("EditBox", nil, frame, "BackdropTemplate")
  search:SetSize(260, 28)
  search:SetPoint("TOPRIGHT", -16, -52)
  search:SetAutoFocus(false)
  search:SetFontObject(GameFontHighlight)
  search:SetTextInsets(10, 10, 0, 0)
  T.Paint(search, T.SURFACE, 1)
  search.ph = search:CreateFontString(nil, "OVERLAY", "GameFontDisable")
  search.ph:SetPoint("LEFT", 10, 0)
  search.ph:SetText(L("SEARCH_PH", "Gegenstände suchen…"))
  search:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
  search:SetScript("OnTextChanged", function(self)
    self.ph:SetShown((self:GetText() or "") == "")
  end)
  search:SetScript("OnEnterPressed", function(self)
    UI:ShowSearch(self:GetText())
    self:ClearFocus()
  end)
  frame.search = search

  -- LEFT categories
  local left = CreateFrame("Frame", nil, frame, "BackdropTemplate")
  left:SetWidth(170)
  left:SetPoint("TOPLEFT", 12, -90)
  left:SetPoint("BOTTOMLEFT", 12, 12)
  T.Paint(left, T.TRACK, 0.95)
  sideBtns = {}
  local y = -8
  for _, cat in ipairs(ns.CATEGORY_ORDER) do
    local b = CreateFrame("Button", nil, left, "BackdropTemplate")
    b:SetHeight(32)
    b:SetPoint("TOPLEFT", 0, y)
    b:SetPoint("TOPRIGHT", 0, y)
    b:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8" })
    b:SetBackdropColor(0, 0, 0, 0)
    b.accent = b:CreateTexture(nil, "ARTWORK")
    b.accent:SetWidth(3)
    b.accent:SetPoint("TOPLEFT")
    b.accent:SetPoint("BOTTOMLEFT")
    b.accent:SetColorTexture(T.ACCENT[1], T.ACCENT[2], T.ACCENT[3], 0)
    b.text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    b.text:SetPoint("LEFT", 12, 0)
    b.text:SetText(ns.CATEGORY_LABEL[cat] or cat)
    T.Text(b.text, T.DIM)
    b.cat = cat
    b:SetScript("OnClick", function(self) UI:SelectCategory(self.cat) end)
    b:SetScript("OnEnter", function(self)
      if not self.on then self:SetBackdropColor(1, 1, 1, 0.05) T.Text(self.text, T.TEXT) end
    end)
    b:SetScript("OnLeave", function(self)
      if not self.on then self:SetBackdropColor(0, 0, 0, 0) T.Text(self.text, T.DIM) end
    end)
    function b:SetOn(on)
      self.on = on
      self.accent:SetColorTexture(T.ACCENT[1], T.ACCENT[2], T.ACCENT[3], on and 1 or 0)
      self:SetBackdropColor(on and 1 or 0, 1, 1, on and 0.07 or 0)
      T.Text(self.text, on and T.TEXT or T.DIM)
    end
    sideBtns[cat] = b
    y = y - 34
  end

  -- MID entries (never replaced by bosses)
  local mid = CreateFrame("Frame", nil, frame, "BackdropTemplate")
  mid:SetWidth(220)
  mid:SetPoint("TOPLEFT", left, "TOPRIGHT", 10, 0)
  mid:SetPoint("BOTTOMLEFT", left, "BOTTOMRIGHT", 10, 0)
  T.Paint(mid, T.TRACK, 0.85)
  local midTitle = mid:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
  midTitle:SetPoint("TOPLEFT", 10, -8)
  midTitle:SetText(L("SELECT", "Auswählen"))
  T.Text(midTitle, T.DIM)
  frame.midTitle = midTitle
  midBtns = {}
  for i = 1, 16 do -- seed; RelayoutLists grows up to MID_MAX
    local b = CreateFrame("Button", nil, mid, "BackdropTemplate")
    b:SetHeight(28)
    b:SetPoint("TOPLEFT", 4, -28 - (i - 1) * 30)
    b:SetPoint("TOPRIGHT", -12, -28 - (i - 1) * 30)
    b:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8" })
    b:SetBackdropColor(0, 0, 0, 0)
    b.text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    b.text:SetPoint("LEFT", 8, 0)
    b.text:SetPoint("RIGHT", -8, 0)
    b.text:SetJustifyH("LEFT")
    b:SetScript("OnClick", onMidClick)
    midBtns[i] = b
  end
  midScroll = ns.Scrollbar:Create(mid, {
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
    local maxo = math.max(0, #state.mid - visM())
    state.midOff = math.min(maxo, math.max(0, state.midOff - d * 3))
    UI:PaintMiddle()
  end)
  frame.mid = mid

  -- RIGHT content
  local content = CreateFrame("Frame", nil, frame, "BackdropTemplate")
  content:SetPoint("TOPLEFT", mid, "TOPRIGHT", 10, 0)
  content:SetPoint("BOTTOMRIGHT", -16, 12)
  T.Paint(content, T.CARD, 0.75)
  frame.content = content

  local header = content:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
  header:SetPoint("TOPLEFT", 14, -12)
  T.Text(header, T.TITLE)
  header:SetText(L("PICK_ENTRY", "Eintrag wählen"))
  frame.header = header

  local status = content:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
  status:SetPoint("LEFT", header, "RIGHT", 10, 0)
  frame.status = status

  local count = content:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
  count:SetPoint("TOPRIGHT", -14, -16)
  T.Text(count, T.DIM)
  frame.count = count

  local filterBar = CreateFrame("Frame", nil, content)
  filterBar:SetHeight(28)
  filterBar:SetPoint("TOPLEFT", 14, -40)
  filterBar:SetPoint("TOPRIGHT", -14, -40)

  backBtn = btn(filterBar, 100, 26)
  backBtn:SetPoint("LEFT", 0, 0)
  backBtn.text:SetText(L("BACK", "← Zurück"))
  backBtn:SetScript("OnClick", function() UI:GoBack() end)
  backBtn:Hide()

  local SLOT_ORDER = {
    "ALL", "HEAD", "NECK", "SHOULDER", "BACK", "CHEST", "WRIST", "HANDS",
    "WAIST", "LEGS", "FEET", "FINGER", "TRINKET", "WEAPON", "OFFHAND",
  }
  local SLOT_LABEL = {
    ALL = L("SLOT_ALL", "Alle Slots"),
    HEAD = L("SLOT_HEAD", "Kopf"),
    NECK = L("SLOT_NECK", "Hals"),
    SHOULDER = L("SLOT_SHOULDER", "Schulter"),
    BACK = L("SLOT_BACK", "Rücken"),
    CHEST = L("SLOT_CHEST", "Brust"),
    WRIST = L("SLOT_WRIST", "Handgelenk"),
    HANDS = L("SLOT_HANDS", "Hände"),
    WAIST = L("SLOT_WAIST", "Taille"),
    LEGS = L("SLOT_LEGS", "Beine"),
    FEET = L("SLOT_FEET", "Füße"),
    FINGER = L("SLOT_FINGER", "Finger"),
    TRINKET = L("SLOT_TRINKET", "Schmuck"),
    WEAPON = L("SLOT_WEAPON", "Waffe"),
    OFFHAND = L("SLOT_OFFHAND", "Schild/Nebenhand"),
  }
  local ITYPE_ORDER = { "ALL", "CLOTH", "LEATHER", "MAIL", "PLATE", "WEAPON", "OTHER" }
  local ITYPE_LABEL = {
    ALL = L("ITYPE_ALL", "Alle Arten"),
    CLOTH = L("ITYPE_CLOTH", "Stoff"),
    LEATHER = L("ITYPE_LEATHER", "Leder"),
    MAIL = L("ITYPE_MAIL", "Kette"),
    PLATE = L("ITYPE_PLATE", "Platte"),
    WEAPON = L("ITYPE_WEAPON", "Waffe"),
    OTHER = L("ITYPE_OTHER", "Sonstiges"),
  }
  local function cycleFilterKey(cur, order)
    local i = 1
    for idx, v in ipairs(order) do
      if v == cur then i = idx break end
    end
    return order[(i % #order) + 1]
  end

  local fSlot = btn(filterBar, 120, 26)
  fSlot:SetPoint("LEFT", 0, 0)
  fSlot:SetScript("OnClick", function()
    if not ns.db then return end
    ns.db.filters = ns:SanitizeFilters(ns.db.filters)
    ns.db.filters.slot = cycleFilterKey(ns.db.filters.slot or "ALL", SLOT_ORDER)
    UI:RefreshItems()
  end)
  frame.filterSlot = fSlot

  local fType = btn(filterBar, 110, 26)
  fType:SetPoint("LEFT", fSlot, "RIGHT", 8, 0)
  fType:SetScript("OnClick", function()
    if not ns.db then return end
    ns.db.filters = ns:SanitizeFilters(ns.db.filters)
    ns.db.filters.itype = cycleFilterKey(ns.db.filters.itype or "ALL", ITYPE_ORDER)
    UI:RefreshItems()
  end)
  frame.filterType = fType

  local reset = btn(filterBar, 130, 26)
  reset:SetPoint("LEFT", fType, "RIGHT", 8, 0)
  reset.text:SetText(L("RESET", "Zurücksetzen"))
  reset:SetScript("OnClick", function()
    ns.db.filters = ns:DefaultFilters()
    UI:RefreshItems()
  end)
  frame.filterReset = reset
  frame._filterSlotLabels = SLOT_LABEL
  frame._filterTypeLabels = ITYPE_LABEL

  -- Berufe: Skillstufe (default) ↔ A–Z within the current group
  profSortBtn = btn(filterBar, 110, 26)
  profSortBtn:SetPoint("RIGHT", 0, 0)
  profSortBtn:Hide()
  profSortBtn:SetScript("OnClick", function()
    if ns.ToggleProfessionSortMode then ns:ToggleProfessionSortMode() end
    UI:UpdateProfessionSortButton()
    if state.rightMode == "items" then UI:RefreshItems() end
  end)
  profSortBtn:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_TOP")
    GameTooltip:AddLine(L("PROF_SORT_TIP", "Rezept-Sortierung in der Gruppe"), 1, 1, 1)
    GameTooltip:AddLine(L("PROF_SORT_TIP2", "Skillstufe = Standard · A–Z nur innerhalb der Kategorie"), 0.7, 0.7, 0.7, true)
    GameTooltip:Show()
  end)
  profSortBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
  frame.profSortBtn = profSortBtn

  -- Right: group list buttons
  groupRows = {}
  for i = 1, 12 do -- seed groups
    local b = CreateFrame("Button", nil, content, "BackdropTemplate")
    b:SetHeight(30)
    b:SetPoint("TOPLEFT", 10, -78 - (i - 1) * 34)
    b:SetPoint("TOPRIGHT", -22, -78 - (i - 1) * 34)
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
  end
  contentScroll = ns.Scrollbar:Create(content, {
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
      local maxo = math.max(0, #(state.groupList or {}) - visG())
      state.groupOff = math.min(maxo, math.max(0, state.groupOff - d * 3))
      UI:PaintGroups()
    else
      local viewN = #(UI:BuildItemView() or {})
      local maxo = math.max(0, viewN - 1)
      state.itemOff = math.min(maxo, math.max(0, (state.itemOff or 0) - d * 3))
      UI:PaintItems()
    end
  end)

  itemRows = {}
  for i = 1, 11 do -- seed; Relayout/ensure grows + adds fundort via ensureItemRow
    ensureItemRow(i)
  end

  local grip = CreateFrame("Button", nil, frame)
  grip:SetSize(16, 16)
  grip:SetPoint("BOTTOMRIGHT", -3, 3)
  grip:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
  grip:SetScript("OnMouseDown", function() frame:StartSizing("BOTTOMRIGHT") end)
  grip:SetScript("OnMouseUp", function()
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
  self:UpdateFilterLabel()
  -- initial dynamic row counts after anchors resolve
  if C_Timer and C_Timer.After then
    C_Timer.After(0, function() UI:RelayoutLists() end)
  else
    self:RelayoutLists()
  end
  return frame
end

function UI:Toggle()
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


function UI:ClearItemWidgets()
  -- Hard-reset recycled item buttons so prior profession rows cannot leak.
  for i = 1, math.max(visR(), #(itemRows or {})) do
    local row = itemRows and itemRows[i]
    if row then
      row:Hide()
      row.itemId = nil
      row.spellId = nil
      row.createdItemId = nil
      if row.icon then row.icon:SetTexture("Interface\\Icons\\INV_Misc_QuestionMark") end
      if row.name then row.name:SetText("") end
      if row.src then row.src:SetText("") end
      if row.fundort then row.fundort:SetText("") row.fundort:Hide() end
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
    matsFrame.fallbackCreatedItemId = nil
  end
  if frame and frame.count and state.rightMode ~= "groups" then
    frame.count:SetText("")
  end
end

function UI:UpdateProfessionSortButton()
  if not profSortBtn then return end
  local show = isRecipeCategory(state.category) and state.rightMode == "items"
  profSortBtn:SetShown(show)
  if not show then return end
  local mode = ns.GetProfessionSortMode and ns:GetProfessionSortMode() or "skill"
  if mode == "alpha" then
    profSortBtn.text:SetText(L("PROF_SORT_ALPHA", "A–Z"))
  else
    profSortBtn.text:SetText(L("PROF_SORT_SKILL", "Skillstufe"))
  end
end

function UI:UpdateFilterLabel()
  if not frame then return end
  local f = ns.db and ns:SanitizeFilters(ns.db.filters) or ns:DefaultFilters()
  if ns.db then ns.db.filters = f end
  local slotLabs = frame._filterSlotLabels or {}
  local typeLabs = frame._filterTypeLabels or {}
  local slotKey = f.slot or "ALL"
  local typeKey = f.itype or "ALL"
  if frame.filterSlot and frame.filterSlot.text then
    frame.filterSlot.text:SetText(slotLabs[slotKey] or slotKey)
  end
  if frame.filterType and frame.filterType.text then
    frame.filterType.text:SetText(typeLabs[typeKey] or typeKey)
  end
  local active = ns:FiltersActive(f)
  if frame.filterReset and frame.filterReset.text then
    if active then
      frame.filterReset.text:SetText(L("RESET_FILTER_ON", "Filter an · Reset"))
    else
      frame.filterReset.text:SetText(L("RESET", "Zurücksetzen"))
    end
  end
end

function UI:SetRightMode(mode)
  state.rightMode = mode
  local showGroups = (mode == "groups")
  local showItems = (mode == "items")
  if backBtn then
    backBtn:SetShown(showItems)
    if frame.filterSlot then
      frame.filterSlot:ClearAllPoints()
      if showItems then
        frame.filterSlot:SetPoint("LEFT", backBtn, "RIGHT", 8, 0)
      else
        frame.filterSlot:SetPoint("LEFT", 0, 0)
      end
    end
    if frame.filterType and frame.filterSlot then
      frame.filterType:ClearAllPoints()
      frame.filterType:SetPoint("LEFT", frame.filterSlot, "RIGHT", 8, 0)
    end
    if frame.filterReset and frame.filterType then
      frame.filterReset:ClearAllPoints()
      frame.filterReset:SetPoint("LEFT", frame.filterType, "RIGHT", 8, 0)
    end
  end
  self:UpdateFilterLabel()
  self:UpdateProfessionSortButton()
  for i = 1, math.max(visG(), #(groupRows or {})) do
    if groupRows[i] then groupRows[i]:SetShown(false) end
  end
  for i = 1, math.max(visR(), #(itemRows or {})) do
    if itemRows[i] then
      itemRows[i]:SetShown(false)
      UI:ClearRowMats(itemRows[i])
    end
  end
  if showGroups then self:PaintGroups() end
  if showItems then self:PaintItems() end
end

function UI:BuildMiddleEntries()
  local mid = {}
  for _, e in ipairs(ns:GetCategoryEntries(state.category) or {}) do
    local lv = ""
    if e.level and e.level[1] then
      lv = string.format(" |cff777777%d|r", e.level[1])
    elseif not e.level then
      lv = " |cff555555–|r"
    end
    table.insert(mid, {
      entryId = e.id,
      label = (e.name or e.id) .. lv,
      status = e.status,
    })
  end
  return mid
end

-- Nav3: flat mid list = category entries + subgroups of the one expanded tree entry.
function UI:BuildMiddleRows()
  local flat = {}
  if state.category == "favourites" or state.category == "search" then return flat end
  for _, e in ipairs(ns:GetCategoryEntries(state.category) or {}) do
    local lv = ""
    if e.level and e.level[1] then
      lv = string.format(" |cff777777%d|r", e.level[1])
    elseif not e.level then
      lv = " |cff555555–|r"
    end
    local tree = isTreeEntry(e)
    local expanded = tree and (state.expandedEntryId == e.id)
    flat[#flat + 1] = {
      kind = "entry",
      entryId = e.id,
      label = (e.name or e.id) .. lv,
      status = e.status,
      tree = tree,
      expanded = expanded,
    }
    if expanded then
      for _, g in ipairs(ns:GetEntryGroups(e)) do
        if g.id ~= nil and (g.itemCount or 0) > 0 then
          local gname = g.name or g.id
          gname = groupDisplayName(gname)
          flat[#flat + 1] = {
            kind = "group",
            entryId = e.id,
            groupId = g.id,
            label = string.format("%s |cff777777(%d)|r", tostring(gname), g.itemCount),
            status = g.status,
          }
        end
      end
    end
  end
  return flat
end

function UI:PaintMiddle()
  state.mid = self:BuildMiddleRows()
  local vm = visM()
  local maxo = math.max(0, #state.mid - vm)
  state.midOff = math.min(state.midOff or 0, maxo)
  for i = 1, math.max(vm, #(midBtns or {})) do
    local row = (i <= vm) and state.mid[state.midOff + i] or nil
    local b = ensureMidBtn(i)
    if row then
      b:Show()
      b.rowKind = row.kind
      b.entryId = row.entryId
      b.groupId = row.groupId
      local label = row.label or "?"
      if row.status == "incomplete" then label = "|cffffbf4d" .. label .. "|r"
      elseif row.status == "unconfirmed" then label = "|cffe8616b" .. label .. "|r" end
      local on
      if row.kind == "group" then
        label = "      " .. label
        on = (row.entryId == state.entryId and row.groupId == state.groupId)
      else
        if row.tree then
          label = (row.expanded and "|cff33ff99-|r " or "|cff888888+|r ") .. label
        end
        on = (row.entryId == state.entryId)
      end
      b.text:SetText(label)
      if row.kind == "group" then
        b:SetBackdropColor(on and T.ACCENT[1] or 1, on and T.ACCENT[2] or 1, on and T.ACCENT[3] or 1, on and 0.14 or 0.02)
      else
        b:SetBackdropColor(on and T.ACCENT[1] or 0, on and T.ACCENT[2] or 0, on and T.ACCENT[3] or 0, on and 0.18 or 0)
      end
      T.Text(b.text, on and T.TEXT or T.DIM)
    else
      b:Hide()
      b.entryId, b.groupId, b.rowKind = nil, nil, nil
    end
  end
  if midScroll then midScroll:SetScroll(state.midOff, maxo, vm) end
end


function UI:BuildGroupList(entry)
  local list = {
    { isAll = true, groupId = nil, label = L("ALL_GROUPS", "Alle Gruppen"), status = "confirmed", itemCount = 0 },
  }
  local total = 0
  for _, g in ipairs(ns:GetEntryGroups(entry)) do
    total = total + (g.itemCount or 0)
    local suffix = (g.itemCount and g.itemCount > 0)
      and string.format(" |cff777777(%d)|r", g.itemCount)
      or " |cffffbf4d(0)|r"
    local gname = g.name or g.id
    gname = groupDisplayName(gname)
    table.insert(list, {
      isAll = false,
      groupId = g.id,
      label = gname .. suffix,
      status = g.status,
      itemCount = g.itemCount or 0,
    })
  end
  list[1].itemCount = total
  list[1].label = L("ALL_GROUPS", "Alle Gruppen") .. string.format(" |cff777777(%d)|r", total)
  return list
end

function UI:PaintGroups()
  local list = state.groupList or {}
  local vg = visG()
  frame.count:SetText(#list > 1 and ((#list - 1) .. " Gruppen") or L("NO_GROUPS", "Keine Untergruppen"))
  for i = 1, math.max(vg, #(groupRows or {})) do
    local row = (i <= vg) and list[state.groupOff + i] or nil
    local b = ensureGroupRow(i)
    if row then
      b:Show()
      b.groupId = row.groupId
      b.isAll = row.isAll
      local label = row.label
      if row.status == "incomplete" then label = "|cffffbf4d" .. label .. "|r"
      elseif row.status == "unconfirmed" then label = "|cffe8616b" .. label .. "|r" end
      b.text:SetText(label)
      local on = false
      if row.isAll then on = (state.groupId == nil and state.rightMode == "items")
      else on = (state.groupId == row.groupId) end
      -- In groups overview nothing is "selected" as loot yet; subtle hover only
      b:SetBackdropColor(1, 1, 1, 0.04)
      T.Text(b.text, T.TEXT)
    else
      b:Hide()
      b.groupId, b.isAll = nil, nil
    end
  end
  local maxo = math.max(0, #(state.groupList or {}) - vg)
  state.groupOff = math.min(state.groupOff or 0, maxo)
  if contentScroll then contentScroll:SetScroll(state.groupOff, maxo, vg) end
end

function UI:ShowCategoryRoot()
  state.entryId = nil
  state.groupId = nil
  state.rightMode = "empty"
  state.midOff = 0
  state.groupOff = 0
  state.mid = self:BuildMiddleEntries()
  frame.midTitle:SetText(L("SELECT", "Auswählen"))
  self:PaintMiddle()
  frame.header:SetText(ns.CATEGORY_LABEL[state.category] or state.category)
  if #state.mid == 0 then
    frame.status:SetText("|cffffbf4d" .. L("NO_ENTRIES", "Keine Einträge") .. "|r")
  else
    frame.status:SetText("|cff999999" .. L("PICK_ENTRY", "Eintrag wählen") .. "|r")
  end
  self:ResetItemListState()
  self:SetRightMode("empty")
  frame.count:SetText("")
end

function UI:SelectCategory(cat)
  if not cat then return end
  saveMem() -- persist previous category
  state.category = cat
  state.expandedItemId = nil -- clear acquisition expand on category change
  state.expandedSpellId = nil
  for id, b in pairs(sideBtns) do b:SetOn(id == cat) end
  -- Zeilenhöhe wechselt zwischen Loot (46) und Rezept+Fundort (58)
  self:RelayoutLists()

  if cat == "favourites" then
    state.entryId, state.groupId, state.expandedEntryId = nil, nil, nil
    state.mid = {}
    self:PaintMiddle()
    frame.midTitle:SetText(ns.CATEGORY_LABEL.favourites)
    frame.header:SetText(ns.CATEGORY_LABEL.favourites)
    frame.status:SetText("")
    state.rightMode = "items"
    self:SetRightMode("items")
    self:RefreshItems()
    return
  end
  if cat == "search" then
    state.entryId, state.groupId, state.expandedEntryId = nil, nil, nil
    state.mid = {}
    self:PaintMiddle()
    frame.midTitle:SetText(ns.CATEGORY_LABEL.search)
    self:ShowSearch(frame.search and frame.search:GetText() or "")
    return
  end

  local mem = state.memory[cat]
  state.expandedEntryId = mem and mem.expandedEntryId or nil
  self:ShowCategoryRoot()
  if mem and mem.entryId then
    local entry = ns:GetEntry(mem.entryId)
    if entry and entry.category == cat then
      self:SelectEntry(mem.entryId, true)
      if mem.rightMode == "items" then
        local ok = true
        if mem.groupId then
          ok = false
          for _, g in ipairs(entry.groups or {}) do
            if g.id == mem.groupId then ok = true break end
          end
        end
        if ok then self:SelectGroup(mem.groupId, true) end
      end
    end
  end
end

function UI:SelectEntry(entryId, quiet)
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

  local title = entry.name or entryId
  if entry.level then
    title = string.format("%s  |cff999999(%d–%d)|r", title, entry.level[1], entry.level[2])
  end
  frame.header:SetText(title)
  if entry.status == "incomplete" then
    frame.status:SetText("|cffffbf4d" .. L("INCOMPLETE", "Unvollständig") .. "|r")
  elseif entry.status == "unconfirmed" then
    frame.status:SetText("|cffe8616b" .. L("UNCONFIRMED", "Nicht bestätigt") .. "|r")
  else
    frame.status:SetText("|cff33ff99" .. L("CONFIRMED", "Bestätigt") .. "|r")
  end

  -- Nav3: subgroups live in mid tree; right shows items (all groups until subgroup picked).
  -- Expand state is owned by the mid click handler / category memory, not by selection.
  if isTreeEntry(entry) then
    self:SelectGroup(nil, true)
  else
    self:SetRightMode("groups")
  end
  self:PaintMiddle()
  if not quiet then saveMem() end
end

function UI:SelectGroup(groupId, quiet)
  if not state.entryId then return end
  local entry = ns:GetEntry(state.entryId)
  if not entry then return end
  -- Clear stale widgets/rows before binding the new group contents.
  self:ResetItemListState()
  state.groupId = groupId
  state.itemOff = 0
  if groupId then
    local gname = groupId
    for _, g in ipairs(entry.groups or {}) do
      if g.id == groupId then
        gname = g.name
        gname = groupDisplayName(gname)
        break
      end
    end
    frame.header:SetText(string.format("%s  |cff999999› %s|r", entry.name or state.entryId, gname))
  else
    local title = entry.name or state.entryId
    if entry.level then
      title = string.format("%s  |cff999999(%d–%d)|r", title, entry.level[1], entry.level[2])
    end
    frame.header:SetText(title .. "  |cff999999› " .. L("ALL_GROUPS", "Alle Gruppen") .. "|r")
  end
  self:SetRightMode("items")
  self:RefreshItems()
  self:PaintMiddle()
  if not quiet then saveMem() end
end

function UI:GoBack()
  -- Only within right pane: items → group overview
  if state.rightMode == "items" and state.entryId then
    state.groupId = nil
    local entry = ns:GetEntry(state.entryId)
    if entry then
      local title = entry.name or state.entryId
      if entry.level then
        title = string.format("%s  |cff999999(%d–%d)|r", title, entry.level[1], entry.level[2])
      end
      frame.header:SetText(title)
    end
    self:SetRightMode("groups")
    self:PaintMiddle()
    saveMem()
  end
end

function UI:GetBaseRows()
  if state.category == "favourites" then return ns:FavouriteRows() end
  if state.category == "search" then return state._searchBase or {} end
  if state.rightMode ~= "items" or not state.entryId then return {} end
  local entry = ns:GetEntry(state.entryId)
  if not entry then return {} end
  if entry.category and entry.category ~= state.category then return {} end
  return ns:CollectEntryItems(entry, state.groupId)
end

local function appendAcqLines(view, lines)
  if not lines then return end
  for li = 1, #lines do
    local Lrow = lines[li]
    view[#view + 1] = {
      kind = "acq",
      text = Lrow.text or "",
      subKind = Lrow.subKind,
      tipLines = Lrow.tipLines,
      sourceId = Lrow.sourceId,
    }
  end
end

local function appendItemAcq(view, itemId, opts)
  if not ns.GetItemAcquisitionView then return end
  local acq = ns:GetItemAcquisitionView(itemId, opts or { maxNpc = 8 })
  local lines = acq and acq.lines
  -- Phase 4: if Hauptzeile already shows the same Drop% alone, skip a sole identical %-only echo
  if lines and #lines > 0 and ns.GetItemRowAsideDisplay then
    local aside = ns:GetItemRowAsideDisplay(itemId, {
      allowClassic = true,
      entryId = state.entryId,
      groupId = state.groupId,
    })
    if aside and aside ~= "" and aside ~= "Unbekannt" then
      local first = lines[1]
      if first and first.subKind == "drop" and first.text == aside then
        local rest = {}
        for i = 2, #lines do rest[#rest + 1] = lines[i] end
        lines = rest
      end
    end
  end
  appendAcqLines(view, lines)
  return acq
end

-- Recipe expand: compact recipe fundort first; created-item drops only when real data exists.
local function appendRecipeAcq(view, r)
  local spellId = r.spellId
  if ns.GetRecipeAcquisitionView then
    local racq = ns:GetRecipeAcquisitionView(spellId)
    appendAcqLines(view, racq and racq.lines)
  else
    local srcLines = ns.GetRecipeSourceLines and ns:GetRecipeSourceLines(spellId) or {}
    if #srcLines == 0 then
      view[#view + 1] = { kind = "acq", text = L("RECIPE_SOURCE_UNKNOWN", "Rezeptfundort unbekannt"), subKind = "empty" }
    else
      for si = 1, #srcLines do
        view[#view + 1] = { kind = "acq", text = tostring(srcLines[si]), subKind = "recipe" }
      end
    end
  end
  local info = ns.ProfessionMats and ns:ProfessionMats(spellId)
  local created = tonumber((info and info.createdItemId) or r.createdItemId)
  if created and created > 0 and ns.GetItemAcquisitionView then
    local itemAcq = ns:GetItemAcquisitionView(created, {
      maxNpc = 5,
      skipRegistry = true,
      skipClassic = true,
      skipEmpty = true,
    })
    if itemAcq and (itemAcq.hasDrops or itemAcq.hasVendor) and itemAcq.lines and #itemAcq.lines > 0 then
      view[#view + 1] = {
        kind = "acq",
        text = "Beute (hergestellt)",
        subKind = "header",
        tipLines = {
          "Quellen für den hergestellten Gegenstand #" .. created,
          "Rezeptfundort steht in den Zeilen darüber",
        },
      }
      appendAcqLines(view, itemAcq.lines)
    end
  end
end

function UI:BuildItemView()
  local view = {}
  local rows = state.rows or {}
  local exp = state.expandedItemId
  local expS = state.expandedSpellId
  for i = 1, #rows do
    local r = rows[i]
    view[#view + 1] = { kind = "item", data = r }
    if r.spellId then
      if expS and r.spellId == expS then appendRecipeAcq(view, r) end
    elseif exp and r.itemId and r.itemId == exp then
      appendItemAcq(view, r.itemId)
    end
  end
  return view
end

-- Keep the expanded parent row plus a few of its child lines inside the visible window.
function UI:ScrollExpandedIntoView()
  local view = self:BuildItemView()
  local vr = visR()
  local n = #view
  local parentIdx
  for i = 1, n do
    local s = view[i]
    local d = s.kind == "item" and s.data
    if d and ((state.expandedSpellId and d.spellId == state.expandedSpellId)
        or (state.expandedItemId and not d.spellId and d.itemId == state.expandedItemId)) then
      parentIdx = i
      break
    end
  end
  local maxo = math.max(0, n - vr)
  local off = math.min(state.itemOff or 0, maxo)
  if parentIdx then
    local children = 0
    for i = parentIdx + 1, n do
      if view[i].kind ~= "acq" then break end
      children = children + 1
    end
    -- Compact acq rows: keep more children in view (up to ~10)
    local lastWanted = parentIdx + math.min(children, math.max(1, vr - 1), 10)
    if lastWanted > off + vr then off = lastWanted - vr end
    if parentIdx - 1 < off then off = parentIdx - 1 end
  end
  state.itemOff = math.max(0, math.min(off, maxo))
end

local function slotHeight(slot)
  if slot and slot.kind == "acq" then return ACQ_ROW_H end
  return currentItemRowH()
end

-- How many view slots fit in the content pixel budget starting at itemOff.
local function countFitSlots(view, itemOff, pixelH)
  local used, count = 0, 0
  local n = #(view or {})
  for i = (itemOff or 0) + 1, n do
    local h = slotHeight(view[i])
    if count > 0 and used + h > pixelH then break end
    used = used + h
    count = count + 1
    if count >= ROWS_MAX then break end
  end
  return math.max(count, 1)
end

function UI:ToggleRowExpand(row)
  if not row then return end
  if row.spellId then
    if state.expandedSpellId == row.spellId then
      state.expandedSpellId = nil
    else
      state.expandedSpellId = row.spellId
      state.expandedItemId = nil
    end
  elseif row.itemId then
    if state.expandedItemId == row.itemId then
      state.expandedItemId = nil
    else
      state.expandedItemId = row.itemId
      state.expandedSpellId = nil
    end
  else
    return
  end
  self:ScrollExpandedIntoView()
  self:PaintItems()
end

function UI:RefreshItems()
  if ns.db then ns.db.filters = ns:SanitizeFilters(ns.db.filters) end
  local gen = (state._listGen or 0) + 1
  state._listGen = gen
  state.expandedItemId = nil
  state.expandedSpellId = nil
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
  self:UpdateFilterLabel()
  if state._listGen ~= gen then return end
  -- Preload so first paint is not empty/magenta
  for i = 1, math.min(#state.rows, 40) do
    local r = state.rows[i]
    if r.spellId then ns:RequestSpell(r.spellId) elseif r.itemId then ns:RequestItem(r.itemId) end
  end
  state.itemOff = 0
  if state.rightMode == "items" and state._listGen == gen then self:PaintItems() end
end

function UI:PaintItems()
  if not itemRows then return end
  local view = self:BuildItemView()
  state._view = view
  local n = #view
  local pixelH = state._contentPixelH
  if not pixelH or pixelH < 40 then
    local ch = frame.content and frame.content:GetHeight() or 400
    pixelH = math.max(40, ch - ITEM_TOP - 10)
    state._contentPixelH = pixelH
  end
  -- Max offset: leave at least one viewport of content
  local maxo = 0
  for trial = 0, n do
    if trial > 0 and countFitSlots(view, trial, pixelH) <= 0 then break end
    maxo = trial
    local rem = 0
    for i = trial + 1, n do rem = rem + slotHeight(view[i]) end
    if rem <= pixelH then break end
  end
  maxo = math.max(0, math.min(maxo, math.max(0, n - 1)))
  state.itemOff = math.min(state.itemOff or 0, maxo)
  local fit = countFitSlots(view, state.itemOff, pixelH)
  local vrWidgets = visR()

  local itemN = #(state.rows or {})
  local raw = state._rawCount or itemN
  local filtOn = ns:FiltersActive()
  if itemN == 0 and raw > 0 and filtOn then
    frame.count:SetText(string.format("0 / %d (%s)", raw, L("FILTER_ACTIVE", "Filter aktiv")))
  else
    local expMark = (state.expandedItemId or state.expandedSpellId) and " |cff33ff99[-]|r" or ""
    local filtMark = filtOn and (" |cff33ff99(" .. L("FILTER_ACTIVE", "Filter aktiv") .. ")|r") or ""
    frame.count:SetText(itemN .. " " .. L("ITEMS", "Gegenstände") .. filtMark .. expMark)
  end

  local y = -ITEM_TOP
  for i = 1, math.max(vrWidgets, #(itemRows or {})) do
    local row = ensureItemRow(i)
    local slot = (i <= fit) and view[state.itemOff + i] or nil
    if slot then
      local h = slotHeight(slot)
      row:SetHeight(math.max(16, h - 2))
      row:ClearAllPoints()
      row:SetPoint("TOPLEFT", 10, y)
      row:SetPoint("TOPRIGHT", -22, y)
      y = y - h
    end
    if slot and slot.kind == "acq" then
      row:Show()
      self:ClearRowMats(row)
      layoutRowTexts(row, 40, false)
      row.itemId = nil
      row.spellId = nil
      row.createdItemId = nil
      row.acqText = slot.text
      row.acqTipLines = slot.tipLines
      if row.expandBtn then row.expandBtn:Hide() end
      row.icon:Hide()
      row.ring:Hide()
      local isHeader = (slot.subKind == "header")
      local acqColor = isHeader and "|cffffd200" or "|cffc8d0c8"
      row.name:ClearAllPoints()
      row.name:SetPoint("LEFT", row, "LEFT", isHeader and 28 or 36, 0)
      row.name:SetPoint("RIGHT", -12, 0)
      row.name:SetWordWrap(false)
      if row.name.SetMaxLines then row.name:SetMaxLines(1) end
      row.name:SetText(acqColor .. (slot.text or "") .. "|r")
      row.src:SetText("")
      if row.fundort then row.fundort:SetText("") row.fundort:Hide() end
      if row.dropPct then row.dropPct:Hide() end
      if row.buyPrice then row.buyPrice:Hide() end
      row.star:Hide()
      row.star:EnableMouse(false)
      row:SetBackdropColor(1, 1, 1, isHeader and 0.05 or 0.02)
    elseif slot and slot.kind == "item" and slot.data then
      local data = slot.data
      row:Show()
      row.acqText = nil
      row.acqTipLines = nil
      row.star:Show()
      row.star:EnableMouse(true)
      row.icon:Show()
      row.ring:Show()
      row.icon:SetVertexColor(1, 1, 1, 1)
      row:SetBackdropColor(1, 1, 1, 0.035)
      if row.name.SetWordWrap then row.name:SetWordWrap(true) end
      if data.spellId then
        row.itemId = nil
        row.spellId = data.spellId
        row.createdItemId = data.createdItemId
        if row.expandBtn then
          setExpandGlyph(row.expandBtn, state.expandedSpellId == data.spellId)
          row.expandBtn:Show()
        end
        ns:RequestSpell(data.spellId)
        local icon = ns:ProfessionSpellIcon(data.spellId, data.createdItemId)
        if not icon or icon == 0 or icon == "" then
          icon = "Interface\\Icons\\INV_Misc_QuestionMark"
        end
        row.icon:SetTexture(icon)
        local mats = ns.ProfessionMats and ns:ProfessionMats(data.spellId)
        local created = tonumber(data.createdItemId or (mats and mats.createdItemId))
        local q
        if created and created > 0 then
          ns:RequestItem(created)
          q = ns:ItemQuality(created)
        end
        local qc = q and ns.QUALITY_COLORS[q]
        if qc then
          row.ring:SetColorTexture(qc[1], qc[2], qc[3], 1)
        else
          row.ring:SetColorTexture(T.ACCENT[1], T.ACCENT[2], T.ACCENT[3], 0.85)
        end
        local nm = ns:ProfessionSpellName(data.spellId)
        local hex = (qc and ns.QUALITY_HEX[q]) or "|cffffff00"
        row.name:SetText(hex .. nm .. "|r")
        local skill = ns:ProfessionSkillText(data.spellId)
        row.src:SetText((skill or "") .. string.format("  |cff666666#%d|r", data.spellId))
        local fo = formatRecipeFundort(data)
        local hasFo = (fo ~= "")
        if row.fundort then
          if hasFo then
            row.fundort:SetText(fo)
            T.Text(row.fundort, FUNDORT_YELLOW)
            row.fundort:Show()
          else
            row.fundort:SetText("")
            row.fundort:Hide()
          end
        end
        row.star.tex:SetVertexColor(0.35, 0.35, 0.35)
        row._recipeFundort = hasFo
        if row.dropPct then row.dropPct:Hide() end
        self:PaintRowMats(row, data.spellId)
      elseif data.itemId then
        self:ClearRowMats(row)
        layoutRowTexts(row, 40, false)
        row.spellId = nil
        row.createdItemId = nil
        row.itemId = data.itemId
        if row.fundort then
          row.fundort:SetText("")
          row.fundort:Hide()
        end
        if row.expandBtn then
          setExpandGlyph(row.expandBtn, state.expandedItemId == data.itemId)
          row.expandBtn:Show()
        end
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
        -- Phase 4: Drop% or Kurzquelle (Everloot/Kauf/Katalog); boss stays Unbekannt without verified bind
        local asideOpts = {
          allowClassic = true,
          entryId = data.entryId or state.entryId,
          groupId = data.groupId or state.groupId,
          groupName = data.groupName,
        }
        local drop, asideKind
        if ns.GetItemRowAsideDisplay then
          drop, asideKind = ns:GetItemRowAsideDisplay(data.itemId, asideOpts)
        else
          drop = ns.GetDropChanceDisplay and ns:GetDropChanceDisplay(data.itemId, {
            showUnknown = true,
            allowClassic = true,
            entryId = asideOpts.entryId,
            groupId = asideOpts.groupId,
            groupName = asideOpts.groupName,
          }) or ns:GetDropRateText(data.itemId)
          asideKind = "drop"
        end
        if not drop or drop == "" then drop = "Unbekannt" asideKind = "unknown" end
        row._asideKind = asideKind
        row._asideText = drop
        local src = (data.groupName or "")
        if isRecipeCategory(state.category) then src = groupDisplayName(src) or "" end
        local meta = ns:ItemMeta(data.itemId)
        local req = meta and tonumber(meta.reqLevel) or 0
        if req > 0 then
          src = src .. string.format("  |cff888888St. %d|r", req)
        end
        src = src .. string.format("  |cff666666#%d|r", data.itemId)
        row.src:SetText(src)
        if not row.dropPct then
          row.dropPct = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
          row.dropPct:SetJustifyH("RIGHT")
          row.dropPct:SetPoint("RIGHT", row.star, "LEFT", -6, 0)
          row.dropPct:SetWidth(96)
          if row.dropPct.SetWordWrap then row.dropPct:SetWordWrap(false) end
        else
          row.dropPct:SetWidth(96)
        end
        local hex = "|cffcccccc"
        if asideKind == "unknown" then
          hex = "|cff666666"
        elseif asideKind == "source" or asideKind == "vendor" or asideKind == "registry" then
          hex = "|cff9aa3a0"
        end
        row.dropPct:SetText(hex .. drop .. "|r")
        row.dropPct:Show()
        row.name:SetPoint("RIGHT", row.dropPct, "LEFT", -8, 0)
        local fav = ns:IsFavourite(data.itemId)
        row.star.tex:SetVertexColor(fav and 1 or 0.35, fav and 0.82 or 0.35, fav and 0 or 0.35)
      else
        row:Hide()
      end
    else
      row:Hide()
      row.itemId = nil
      row.spellId = nil
      row.createdItemId = nil
      row.acqText = nil
      row.acqTipLines = nil
      if row.expandBtn then row.expandBtn:Hide() end
      self:ClearRowMats(row)
      row.icon:SetTexture("Interface\\Icons\\INV_Misc_QuestionMark")
      row.icon:SetVertexColor(1, 1, 1, 1)
      row.name:SetText("")
      row.src:SetText("")
      if row.fundort then row.fundort:SetText("") row.fundort:Hide() end
    end
  end
  if contentScroll and state.rightMode == "items" then
    contentScroll:SetScroll(state.itemOff, maxo, math.max(1, fit))
  end
end

function UI:ShowSearch(q)
  saveMem()
  for id, b in pairs(sideBtns) do b:SetOn(id == "search") end
  state.category = "search"
  state.entryId, state.groupId, state.expandedEntryId = nil, nil, nil
  state.mid = {}
  self:PaintMiddle()
  state._searchBase = ns:SearchItems(q)
  frame.header:SetText(ns.CATEGORY_LABEL.search .. ((q and q ~= "") and (": " .. q) or ""))
  frame.status:SetText("")
  state.rightMode = "items"
  self:SetRightMode("items")
  self:RefreshItems()
end

-- Phase 5: jump from Mats/Info item into addon search (name preferred, else id).
function UI:ShowSearchForItem(itemId)
  itemId = tonumber(itemId)
  if not itemId or itemId <= 0 then return end
  if ns.RequestItem then ns:RequestItem(itemId) end
  local nm = ns:ItemName(itemId)
  local q
  if type(nm) == "string" and nm ~= "" and nm ~= ("Item " .. tostring(itemId)) then
    q = nm
  else
    q = tostring(itemId)
  end
  if matsFrame and matsFrame:IsShown() then matsFrame:Hide() end
  if frame and not frame:IsShown() then frame:Show() end
  if frame and frame.search then
    frame.search:SetText(q)
  end
  self:ShowSearch(q)
end

-- Phase 5: crafted item → profession mats panel when a spell is known.
function UI:ShowProfessionMatsForCreatedItem(itemId)
  itemId = tonumber(itemId)
  if not itemId or itemId <= 0 then return false end
  local spellId = ns.GetSpellIdForCreatedItem and ns:GetSpellIdForCreatedItem(itemId)
  if not spellId then return false end
  self:ShowProfessionMats(spellId, false, itemId)
  return true
end

function UI:DebugDump()
  local entry = state.entryId and ns:GetEntry(state.entryId)
  local base = self:GetBaseRows()
  local firstIds = {}
  for i = 1, math.min(5, #base) do table.insert(firstIds, tostring(base[i].itemId)) end
  ns:Print(string.format(
    "debug cat=%s entry=%s group=%s right=%s mid=%d raw=%d shown=%d first=[%s]",
    tostring(state.category), tostring(state.entryId), tostring(state.groupId),
    tostring(state.rightMode), #(state.mid or {}), #base, #(state.rows or {}),
    table.concat(firstIds, ",")
  ))
  ns:Print(string.format("debug entryCat=%s", entry and tostring(entry.category) or "nil"))
end

function UI:OnItemInfo()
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

local MATS_W, MATS_H = 320, 360
local MATS_LINE_H = 28
local MATS_POOL = 48

local function saveMatsFramePos()
  if not matsFrame then return end
  local left, bottom = matsFrame:GetLeft(), matsFrame:GetBottom()
  if not left or not bottom then return end
  matsFrame:ClearAllPoints()
  matsFrame:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", left, bottom)
  ns.db.matsFrame = { point = "BOTTOMLEFT", x = left, y = bottom }
end

local function applyMatsFramePos(f)
  f:ClearAllPoints()
  local mf = ns.db and ns.db.matsFrame
  if mf and mf.point and type(mf.x) == "number" and type(mf.y) == "number" then
    f:SetPoint(mf.point, UIParent, mf.point, mf.x, mf.y)
  else
    f:SetPoint("TOPLEFT", frame.content or frame, "TOPRIGHT", 8, -40)
  end
  if f.SetClampedToScreen then f:SetClampedToScreen(true) end
end

local function bindMatsIconChat(ic)
  ic:RegisterForClicks("AnyUp")
  ic:EnableMouse(true)
  ic:SetScript("OnLeave", function() GameTooltip:Hide() end)
  ic:SetScript("OnClick", function(self)
    -- Shift/CHATLINK: item → AH Browse when AH open, else chat (Items_AuctionBrowse_v1).
    if IsModifiedClick("CHATLINK") then
      if self.itemId then
        ns:InsertItemChatLink(self.itemId)
        return
      end
      if self.spellId then
        ns:InsertRecipeChatLink(self.spellId, self.createdItemId)
      end
      return
    end
    -- Phase 5: plain click on item line → Suche im Addon
    if self.itemId then
      UI:ShowSearchForItem(self.itemId)
    end
  end)
end

local function matsAcquireLine(f)
  f._lineN = (f._lineN or 0) + 1
  local i = f._lineN
  local row = f.lines[i]
  if not row then
    row = CreateFrame("Button", nil, f.scrollChild)
    row:SetSize(MATS_W - 36, MATS_LINE_H)
    row:RegisterForClicks("AnyUp")
    row:EnableMouse(true)
    row.icon = row:CreateTexture(nil, "ARTWORK")
    row.icon:SetSize(22, 22)
    row.icon:SetPoint("LEFT", 4, 0)
    row.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    row.name = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    row.name:SetPoint("LEFT", row.icon, "RIGHT", 6, 0)
    row.name:SetPoint("RIGHT", -4, 0)
    row.name:SetJustifyH("LEFT")
    if row.name.SetWordWrap then row.name:SetWordWrap(false) end
    row:Hide()
    f.lines[i] = row
  end
  return row
end

local function matsHeader(f, text, y)
  local row = matsAcquireLine(f)
  row:ClearAllPoints()
  row:SetPoint("TOPLEFT", 4, y)
  row.icon:Hide()
  row.name:SetPoint("LEFT", 4, 0)
  row.name:SetText(text)
  T.Text(row.name, T.ACCENT)
  row.itemId = nil
  row.spellId = nil
  row.createdItemId = nil
  row:SetScript("OnEnter", nil)
  row:SetScript("OnClick", nil)
  row:EnableMouse(false)
  row:Show()
  return y - (MATS_LINE_H - 4)
end

local function matsItemLine(f, itemId, label, y, spellIdForChat)
  itemId = tonumber(itemId)
  if not itemId or itemId <= 0 then return y end
  ns:RequestItem(itemId)
  local row = matsAcquireLine(f)
  row:ClearAllPoints()
  row:SetPoint("TOPLEFT", 4, y)
  row.icon:Show()
  row.icon:SetTexture(ns:ItemIcon(itemId))
  row.name:ClearAllPoints()
  row.name:SetPoint("LEFT", row.icon, "RIGHT", 6, 0)
  row.name:SetPoint("RIGHT", -4, 0)
  local nm = ns:ItemName(itemId)
  row.name:SetText(label or nm)
  T.Text(row.name, T.TEXT)
  row.itemId = itemId
  -- spellIdForChat kept only for non-item fallbacks; item click always links the item.
  row.spellId = nil
  row.createdItemId = itemId
  row:EnableMouse(true)
  row:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    if GameTooltip.SetItemByID then GameTooltip:SetItemByID(self.itemId) end
    GameTooltip:Show()
  end)
  bindMatsIconChat(row)
  row:Show()
  return y - MATS_LINE_H
end

local function matsTextLine(f, text, y, color)
  local row = matsAcquireLine(f)
  row:ClearAllPoints()
  row:SetPoint("TOPLEFT", 4, y)
  row.icon:Hide()
  row.name:ClearAllPoints()
  row.name:SetPoint("LEFT", 8, 0)
  row.name:SetPoint("RIGHT", -4, 0)
  row.name:SetText(text or "")
  T.Text(row.name, color or T.DIM)
  row.itemId = nil
  row.spellId = nil
  row.createdItemId = nil
  row:SetScript("OnClick", nil)
  -- no word wrap: long source lines are cut, the full text goes into the tooltip
  row:EnableMouse(true)
  row:SetScript("OnEnter", function(self)
    if self.name.IsTruncated and not self.name:IsTruncated() then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:AddLine(self.name:GetText() or "", 1, 1, 1, true)
    GameTooltip:Show()
  end)
  row:SetScript("OnLeave", function() GameTooltip:Hide() end)
  row:Show()
  return y - (MATS_LINE_H - 6)
end

local MATS_WHEEL_STEP = 28
local MATS_TITLE_H = 44
local MATS_CHROME_H = MATS_TITLE_H + 12 -- header + 4 gap above the scroll area + 8 below

local function matsScrollTo(f, v)
  if not f or not f.scroll then return end
  if f.scroll.UpdateScrollChildRect then f.scroll:UpdateScrollChildRect() end
  local range = f.scroll:GetVerticalScrollRange() or 0
  f.scroll:SetVerticalScroll(math.max(0, math.min(range, v or 0)))
end

local function matsOnWheel(_, delta)
  if not matsFrame then return end
  matsScrollTo(matsFrame, (matsFrame.scroll:GetVerticalScroll() or 0) - delta * MATS_WHEEL_STEP)
end

local function matsMaxHeight(f)
  local screenH = UIParent:GetHeight() or 768
  local us, fs = UIParent:GetEffectiveScale(), f:GetEffectiveScale()
  if us and fs and fs > 0 then screenH = screenH * us / fs end
  return math.max(220, math.floor(screenH * 0.75))
end

function UI:EnsureMatsFrame()
  if matsFrame then return matsFrame end
  matsFrame = CreateFrame("Frame", "TOXIQLOOTMatsFrame", UIParent, "BackdropTemplate")
  matsFrame:SetSize(MATS_W, MATS_H)
  matsFrame:SetFrameStrata("DIALOG")
  matsFrame:SetClampedToScreen(true)
  matsFrame:SetMovable(true)
  matsFrame:EnableMouse(true)
  T.Paint(matsFrame, T.CARD, 0.98)
  matsFrame:Hide()
  applyMatsFramePos(matsFrame)

  -- Opaque header strip inset 1px so the backdrop edge stays visible around it.
  matsFrame.titleBg = matsFrame:CreateTexture(nil, "BACKGROUND", nil, 2)
  matsFrame.titleBg:SetPoint("TOPLEFT", 1, -1)
  matsFrame.titleBg:SetPoint("TOPRIGHT", -1, -1)
  matsFrame.titleBg:SetHeight(MATS_TITLE_H)
  matsFrame.titleBg:SetColorTexture(T.SURFACE[1], T.SURFACE[2], T.SURFACE[3], 1)
  matsFrame.titleTop = matsFrame:CreateTexture(nil, "ARTWORK")
  matsFrame.titleTop:SetPoint("TOPLEFT", matsFrame.titleBg, "TOPLEFT", 0, 0)
  matsFrame.titleTop:SetPoint("TOPRIGHT", matsFrame.titleBg, "TOPRIGHT", 0, 0)
  matsFrame.titleTop:SetHeight(1)
  matsFrame.titleTop:SetColorTexture(T.RAISED[1] + 0.08, T.RAISED[2] + 0.08, T.RAISED[3] + 0.08, 1)
  matsFrame.titleLine = matsFrame:CreateTexture(nil, "ARTWORK")
  matsFrame.titleLine:SetPoint("TOPLEFT", matsFrame.titleBg, "BOTTOMLEFT", 0, 0)
  matsFrame.titleLine:SetPoint("TOPRIGHT", matsFrame.titleBg, "BOTTOMRIGHT", 0, 0)
  matsFrame.titleLine:SetHeight(1)
  matsFrame.titleLine:SetColorTexture(T.BORDER[1], T.BORDER[2], T.BORDER[3], 1)

  matsFrame.titleBar = CreateFrame("Frame", nil, matsFrame)
  matsFrame.titleBar:SetPoint("TOPLEFT", 0, 0)
  matsFrame.titleBar:SetPoint("TOPRIGHT", -28, 0)
  matsFrame.titleBar:SetHeight(MATS_TITLE_H)
  matsFrame.titleBar:EnableMouse(true)
  matsFrame.titleBar:RegisterForDrag("LeftButton")
  matsFrame.titleBar:SetScript("OnDragStart", function()
    matsFrame:StartMoving()
  end)
  matsFrame.titleBar:SetScript("OnDragStop", function()
    matsFrame:StopMovingOrSizing()
    saveMatsFramePos()
  end)

  matsFrame.title = matsFrame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
  matsFrame.title:SetPoint("TOPLEFT", 12, -10)
  matsFrame.title:SetPoint("RIGHT", matsFrame.titleBar, "RIGHT", -4, 0)
  matsFrame.title:SetJustifyH("LEFT")
  T.Text(matsFrame.title, T.TITLE)
  matsFrame.sub = matsFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
  matsFrame.sub:SetPoint("TOPLEFT", 12, -28)
  matsFrame.sub:SetPoint("RIGHT", -12, 0)
  matsFrame.sub:SetJustifyH("LEFT")
  T.Text(matsFrame.sub, T.DIM)

  matsFrame.close = CreateFrame("Button", nil, matsFrame, "BackdropTemplate")
  matsFrame.close:SetSize(22, 22)
  matsFrame.close:SetPoint("TOPRIGHT", -8, -8)
  T.Paint(matsFrame.close, T.RAISED, 1)
  matsFrame.close.text = matsFrame.close:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  matsFrame.close.text:SetPoint("CENTER")
  matsFrame.close.text:SetText("X")
  matsFrame.close:SetScript("OnClick", function() matsFrame:Hide() end)

  matsFrame.scroll = CreateFrame("ScrollFrame", nil, matsFrame)
  matsFrame.scroll:SetPoint("TOPLEFT", 8, -(MATS_TITLE_H + 4))
  matsFrame.scroll:SetPoint("BOTTOMRIGHT", -8, 8)
  matsFrame.scrollChild = CreateFrame("Frame", nil, matsFrame.scroll)
  matsFrame.scrollChild:SetSize(MATS_W - 24, 200)
  matsFrame.scroll:SetScrollChild(matsFrame.scrollChild)
  matsFrame:EnableMouseWheel(true)
  matsFrame:SetScript("OnMouseWheel", matsOnWheel)
  matsFrame.scroll:EnableMouseWheel(true)
  matsFrame.scroll:SetScript("OnMouseWheel", matsOnWheel)
  matsFrame.close:SetFrameLevel(matsFrame.titleBar:GetFrameLevel() + 2)
  matsFrame.lines = {}
  matsFrame._lineN = 0
  -- legacy empty icons table so older refresh paths do not nil-index
  matsFrame.icons = {}
  return matsFrame
end

function UI:RefreshMatsFrame()
  if not matsFrame or not matsFrame.spellId then return end
  UI:ShowProfessionMats(matsFrame.spellId, true, matsFrame.fallbackCreatedItemId)
end

function UI:ShowProfessionMats(spellId, quiet, fallbackCreatedItemId)
  local info = ns:ProfessionMats(spellId)
  local f = self:EnsureMatsFrame()
  local recipeChanged = (f.spellId ~= spellId)
  f.spellId = spellId
  local fallbackCreated = tonumber(fallbackCreatedItemId)
  if fallbackCreated and fallbackCreated <= 0 then fallbackCreated = nil end
  if fallbackCreated then
    f.fallbackCreatedItemId = fallbackCreated
  elseif recipeChanged then
    -- New recipe without a created item must not keep the previous craft's item.
    f.fallbackCreatedItemId = nil
  end
  fallbackCreated = tonumber(f.fallbackCreatedItemId)
  if fallbackCreated and fallbackCreated <= 0 then fallbackCreated = nil end

  f.title:SetText(ns:ProfessionSpellName(spellId))
  local hint = L("PROF_CLICK_HINT", "Klick: Suche · Shift: Link/AH")
  if info and info.skill then
    f.sub:SetText(info.skill .. "  |cff666666" .. hint .. "|r")
  elseif not info then
    f.sub:SetText(L("PROF_NO_DB", "Keine Materialdaten in ProfessionDB") .. "  |cff666666" .. hint .. "|r")
  else
    f.sub:SetText(L("PROF_DETAIL", "Rezept-Details") .. "  |cff666666" .. hint .. "|r")
  end

  for i = 1, #(f.lines or {}) do
    f.lines[i]:Hide()
  end
  f._lineN = 0
  local y = -2

  -- A. Created item (Shift-chat = item link, never the craft spell)
  y = matsHeader(f, L("PROF_SEC_CREATED", "Hergestellter Gegenstand"), y)
  local createdId = (info and info.createdItemId) or fallbackCreated
  if createdId and createdId > 0 then
    local qty = (info and info.qty and info.qty > 1) and (" ×" .. tostring(info.qty)) or ""
    y = matsItemLine(f, createdId, ns:ItemName(createdId) .. qty .. "  |cff666666#" .. createdId .. "|r", y, nil)
  else
    y = matsTextLine(f, L("PROF_NO_CREATED", "Kein hergestellter Gegenstand (z. B. Verzauberung)."), y)
  end

  -- B. Materials
  y = matsHeader(f, L("PROF_SEC_MATS", "Benötigte Materialien"), y)
  local mats = info and info.mats or {}
  if #mats == 0 then
    y = matsTextLine(f, L("PROF_NO_MATS", "Keine Materialien in ProfessionDB."), y)
  else
    for mi = 1, #mats do
      local m = mats[mi]
      y = matsItemLine(f, m.itemId, string.format("%dx %s  |cff666666#%d|r", m.count or 1, ns:ItemName(m.itemId), m.itemId), y, nil)
    end
  end

  -- C. Recipe item
  y = matsHeader(f, L("PROF_SEC_RECIPE", "Rezept"), y)
  local recipeId = info and info.recipeItemId
  if recipeId and recipeId > 0 then
    y = matsItemLine(f, recipeId, ns:ItemName(recipeId) .. "  |cff666666#" .. recipeId .. "|r", y, nil)
    if info and info.skill then
      y = matsTextLine(f, info.skill, y, T.DIM)
    end
    local srcLines = ns.GetRecipeSourceLines and ns:GetRecipeSourceLines(spellId)
    if srcLines and #srcLines > 0 then
      for si = 1, math.min(6, #srcLines) do
        y = matsTextLine(f, srcLines[si], y, FUNDORT_YELLOW)
      end
      if #srcLines > 6 then
        y = matsTextLine(f, string.format("(+%d weitere Quellen)", #srcLines - 6), y)
      end
    else
      y = matsTextLine(f, L("RECIPE_SOURCE_UNKNOWN", "Rezeptfundort: unbekannt"), y)
    end
  else
    local srcLines = ns.GetRecipeSourceLines and ns:GetRecipeSourceLines(spellId)
    local trainerHint = false
    if srcLines then
      for si = 1, #srcLines do
        local ln = srcLines[si] or ""
        if ln:find("Lehrer", 1, true) or ln:find("Mit Beruf erlernt", 1, true) then
          trainerHint = true
          break
        end
      end
    end
    if trainerHint then
      y = matsTextLine(f, L("PROF_TRAINER", "Beim Lehrer erlernbar / kein separater Rezeptgegenstand."), y)
    else
      y = matsTextLine(f, L("PROF_NO_RECIPE_ITEM", "Kein separater Rezeptgegenstand bekannt."), y)
    end
    if srcLines then
      for si = 1, math.min(4, #srcLines) do
        y = matsTextLine(f, srcLines[si], y, FUNDORT_YELLOW)
      end
    end
  end

  local contentH = math.max(120, -y + 8)
  f.scrollChild:SetHeight(contentH)
  -- grow up to 75% of the screen first; only taller content scrolls
  local wantH = math.min(matsMaxHeight(f), math.max(220, contentH + MATS_CHROME_H))
  f:SetHeight(wantH)
  -- backdrop edges are not re-laid out reliably on resize; repaint keeps the 1px top edge
  T.Paint(f, T.CARD, 0.98)
  if not quiet then
    applyMatsFramePos(f)
    f:Show()
  end
  -- new recipe / explicit open starts at the top; quiet item-info refreshes keep (clamped) position
  if recipeChanged or not quiet then
    matsScrollTo(f, 0)
  else
    matsScrollTo(f, f.scroll:GetVerticalScroll() or 0)
  end
end

-- Fraktionsblick (Services/Faction.lua): filtering lives in ns.FilterRows / ns.GetEntryGroups;
-- here only the toggle refresh, the label after login and the [A]/[H] row marker.
function UI:ApplyFactionView()
  if not frame then return end
  if frame.factionBtn and ns.FactionViewLabel then frame.factionBtn.text:SetText(ns:FactionViewLabel()) end
  local entry = state.entryId and ns:GetEntry(state.entryId)
  if entry and entry.category == state.category then
    local gid = state.groupId
    if gid ~= nil and ns.GroupPassesFaction and not ns:GroupPassesFaction(entry.id, gid) then gid = nil end
    state.groupList = self:BuildGroupList(entry)
    if state.rightMode == "items" then
      self:SelectGroup(gid, true)
    elseif state.rightMode == "groups" then
      state.groupOff = 0
      self:PaintGroups()
    end
  elseif state.rightMode == "items" then
    self:RefreshItems()
  end
  self:PaintMiddle()
  saveMem()
end

local toggleCore = UI.Toggle
function UI:Toggle()
  toggleCore(self)
  if frame and not frame:IsShown() and matsFrame then matsFrame:Hide() end
  if frame and frame.factionBtn and frame:IsShown() and ns.FactionViewLabel then
    frame.factionBtn.text:SetText(ns:FactionViewLabel())
  end
end

-- Kaufpreis (Services/BuyPrice.lua): Item-Zeile "Name ... Preis  Drop% ★", Rezeptzeile unten rechts.
-- The core paint re-anchors name/src/fundort on every pass, so these overrides never accumulate.
local function buyPriceTooltip(self)
  local tip
  if self.spellId then tip = ns.GetRecipeBuyPriceTooltip and ns:GetRecipeBuyPriceTooltip(self.spellId)
  elseif self.itemId then tip = ns.GetItemBuyPriceTooltip and ns:GetItemBuyPriceTooltip(self.itemId) end
  if tip then
    GameTooltip:AddLine(tip, 1, 1, 1)
    GameTooltip:Show()
  end
end

local function paintBuyPrices()
  if not itemRows or not ns.GetItemBuyPriceText then return end
  for i = 1, #itemRows do
    local row = itemRows[i]
    if row then
      local txt
      if row:IsShown() then
        if row.spellId then txt = ns:GetRecipeBuyPriceText(row.spellId)
        elseif row.itemId then txt = ns:GetItemBuyPriceText(row.itemId) end
      end
      if txt then
        if not row.buyPrice then
          row.buyPrice = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
          row.buyPrice:SetJustifyH("RIGHT")
          row:HookScript("OnEnter", buyPriceTooltip)
        end
        row.buyPrice:SetText(txt)
        row.buyPrice:ClearAllPoints()
        if row.spellId then
          row.buyPrice:SetPoint("RIGHT", row, "RIGHT", -36, -16)
          if row.fundort and row.fundort:IsShown() then
            row.fundort:SetPoint("RIGHT", row.buyPrice, "LEFT", -8, 2)
          end
        else
          local dropW = 0
          if row.dropPct and row.dropPct:IsShown() then dropW = (row.dropPct:GetStringWidth() or 0) + 10 end
          row.buyPrice:SetPoint("RIGHT", row.star, "LEFT", -6 - dropW, 0)
          row.name:SetPoint("RIGHT", row.buyPrice, "LEFT", -8, 6)
          row.src:SetPoint("RIGHT", row.buyPrice, "LEFT", -8, -10)
          if row.name.SetWordWrap then row.name:SetWordWrap(false) end
        end
        row.buyPrice:Show()
      elseif row.buyPrice then
        row.buyPrice:SetText("")
        row.buyPrice:Hide()
      end
    end
  end
end

local paintItemsCore = UI.PaintItems
function UI:PaintItems()
  paintItemsCore(self)
  paintBuyPrices()
  if not ns.ItemFactionMarker or not itemRows then return end
  for i = 1, #itemRows do
    local row = itemRows[i]
    if row and row:IsShown() and row.itemId and row.src then
      local mk = ns:ItemFactionMarker(row.itemId)
      if mk then row.src:SetText(mk .. " " .. (row.src:GetText() or "")) end
    end
  end
end
