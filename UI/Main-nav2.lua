--[[
  TOXIQLOOT modern 3-pane UI – Navigation 2.0
  Left: categories (fixed)
  Mid: entries of category (fixed until category changes)
  Right: groups overview OR item list for selected group (+ Zurueck)
]]
local _, ns = ...
local T = ns.Theme
ns.UI = ns.UI or {}
local UI = ns.UI

local function L(key, fb) return ns:LText(key, fb) end

local ROWS = 11
local GROUPS = 12
local frame, itemRows, groupRows, midBtns, sideBtns, backBtn, midScroll, contentScroll, matsFrame

local state = {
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
  }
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
  for i = 1, 16 do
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
    b:SetScript("OnClick", function(self)
      if self.entryId then UI:SelectEntry(self.entryId) end
    end)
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
    local maxo = math.max(0, #state.mid - 16)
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

  local fq = btn(filterBar, 130, 26)
  fq:SetPoint("LEFT", backBtn, "RIGHT", 8, 0)
  fq.text:SetText(L("QUALITY_ALL", "Alle Qualitäten"))
  fq:SetScript("OnClick", function()
    local order = { "ALL", 1, 2, 3, 4, 0 }
    local f = ns.db.filters
    local i = 1
    for idx, v in ipairs(order) do if v == f.quality then i = idx break end end
    f.quality = order[(i % #order) + 1]
    UI:RefreshItems()
  end)
  local reset = btn(filterBar, 110, 26)
  reset:SetPoint("LEFT", fq, "RIGHT", 8, 0)
  reset.text:SetText(L("RESET", "Zurücksetzen"))
  reset:SetScript("OnClick", function()
    ns.db.filters = ns:DefaultFilters()
    UI:RefreshItems()
  end)
  frame.filterQuality = fq
  frame.filterReset = reset

  -- Right: group list buttons
  groupRows = {}
  for i = 1, GROUPS do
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
      local maxo = math.max(0, #(state.groupList or {}) - GROUPS)
      state.groupOff = math.min(maxo, math.max(0, state.groupOff - d * 3))
      UI:PaintGroups()
    else
      local maxo = math.max(0, #state.rows - ROWS)
      state.itemOff = math.min(maxo, math.max(0, state.itemOff - d * 3))
      UI:PaintItems()
    end
  end)

  itemRows = {}
  for i = 1, ROWS do
    local row = CreateFrame("Button", nil, content, "BackdropTemplate")
    row:SetHeight(42)
    row:SetPoint("TOPLEFT", 10, -78 - (i - 1) * 46)
    row:SetPoint("TOPRIGHT", -22, -78 - (i - 1) * 46)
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
    row.name:SetPoint("RIGHT", -40, 6)
    row.name:SetJustifyH("LEFT")
    row.src = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    row.src:SetPoint("LEFT", row.ring, "RIGHT", 10, -10)
    row.src:SetPoint("RIGHT", -40, -10)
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
    row:Hide()
    itemRows[i] = row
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
  end)

  self.frame = frame
  self:ApplyLayout()
  return frame
end

function UI:Toggle()
  local f = self:Create()
  f:SetShown(not f:IsShown())
  if f:IsShown() and not self._boot then
    self._boot = true
    self:SelectCategory("dungeons")
  end
end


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

function UI:SetRightMode(mode)
  state.rightMode = mode
  local showGroups = (mode == "groups")
  local showItems = (mode == "items")
  if backBtn then
    backBtn:SetShown(showItems)
    if frame.filterQuality then
      frame.filterQuality:ClearAllPoints()
      if showItems then
        frame.filterQuality:SetPoint("LEFT", backBtn, "RIGHT", 8, 0)
      else
        frame.filterQuality:SetPoint("LEFT", 0, 0)
      end
      if frame.filterReset then
        frame.filterReset:ClearAllPoints()
        frame.filterReset:SetPoint("LEFT", frame.filterQuality, "RIGHT", 8, 0)
      end
    end
  end
  for i = 1, GROUPS do
    if groupRows[i] then groupRows[i]:SetShown(false) end
  end
  for i = 1, ROWS do
    if itemRows[i] then itemRows[i]:SetShown(false) end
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

function UI:PaintMiddle()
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
    table.insert(list, {
      isAll = false,
      groupId = g.id,
      label = (g.name or g.id) .. suffix,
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
  frame.count:SetText(#list > 1 and ((#list - 1) .. " Gruppen") or L("NO_GROUPS", "Keine Untergruppen"))
  for i = 1, GROUPS do
    local row = list[state.groupOff + i]
    local b = groupRows[i]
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
  local maxo = math.max(0, #(state.groupList or {}) - GROUPS)
  state.groupOff = math.min(state.groupOff or 0, maxo)
  if contentScroll then contentScroll:SetScroll(state.groupOff, maxo, GROUPS) end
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
  for id, b in pairs(sideBtns) do b:SetOn(id == cat) end

  if cat == "favourites" then
    state.entryId, state.groupId = nil, nil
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
    state.entryId, state.groupId = nil, nil
    state.mid = {}
    self:PaintMiddle()
    frame.midTitle:SetText(ns.CATEGORY_LABEL.search)
    self:ShowSearch(frame.search and frame.search:GetText() or "")
    return
  end

  local mem = state.memory[cat]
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

  -- Right shows subgroup list (bosses / recipe groups). Mid stays on entries.
  self:SetRightMode("groups")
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
      if g.id == groupId then gname = g.name break end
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

function UI:RefreshItems()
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

function UI:UpdateFilterLabel()
  local f = ns.db and ns.db.filters
  if not frame.filterQuality or not f then return end
  if f.quality == "ALL" then
    frame.filterQuality.text:SetText(L("QUALITY_ALL", "Alle Qualitäten"))
  else
    frame.filterQuality.text:SetText(L("QUALITY", "Qualität") .. ": " .. tostring(f.quality))
  end
end

function UI:PaintItems()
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
  end
  if contentScroll and state.rightMode == "items" then
    contentScroll:SetScroll(state.itemOff, maxo, ROWS)
  end
  self:UpdateFilterLabel()
end

function UI:ShowSearch(q)
  saveMem()
  for id, b in pairs(sideBtns) do b:SetOn(id == "search") end
  state.category = "search"
  state.entryId, state.groupId = nil, nil
  state.mid = {}
  self:PaintMiddle()
  state._searchBase = ns:SearchItems(q)
  frame.header:SetText(ns.CATEGORY_LABEL.search .. ((q and q ~= "") and (": " .. q) or ""))
  frame.status:SetText("")
  state.rightMode = "items"
  self:SetRightMode("items")
  self:RefreshItems()
end

function UI:DebugDump()
  local entry = state.entryId and ns:GetEntry(state.entryId)
  local base = self:GetBaseRows()
  local firstIds = {}
  for i = 1, math.min(5, #base) do table.insert(firstIds, tostring(base[i].itemId)) end
  local f = ns.db and ns.db.filters or {}
  ns:Print(string.format(
    "debug cat=%s entry=%s group=%s right=%s mid=%d raw=%d shown=%d q=%s first=[%s]",
    tostring(state.category), tostring(state.entryId), tostring(state.groupId),
    tostring(state.rightMode), #(state.mid or {}), #base, #(state.rows or {}),
    tostring(f.quality), table.concat(firstIds, ",")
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

function UI:EnsureMatsFrame()
  if matsFrame then return matsFrame end
  matsFrame = CreateFrame("Frame", "TOXIQLOOTMatsFrame", frame, "BackdropTemplate")
  matsFrame:SetSize(300, 180)
  -- Dock to the right of the content pane so the item list stays readable.
  matsFrame:ClearAllPoints()
  matsFrame:SetPoint("TOPLEFT", frame.content or frame, "TOPRIGHT", 8, -40)
  matsFrame:SetFrameStrata("DIALOG")
  matsFrame:SetClampedToScreen(true)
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
end
