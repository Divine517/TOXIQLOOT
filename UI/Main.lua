--[[
  TOXIQLOOT modern 3-pane UI (own frames – not AtlasLoot).
  Explorer navigation: Kategorie → Eintrag → Gruppe → Items; Zurueck = eine Ebene hoch.
]]
local _, ns = ...
local T = ns.Theme
ns.UI = ns.UI or {}
local UI = ns.UI

local ROWS = 11
local frame, itemRows, midBtns, sideBtns

-- midMode: "entries" = Instanz-/Berufsliste | "groups" = Boss-/Rezeptgruppen
local state = {
  category = "dungeons",
  entryId = nil,
  groupId = nil,
  midMode = "entries",
  rows = {},
  mid = {},
  midOff = 0,
  itemOff = 0,
  _rawCount = 0,
  memory = {}, -- [category] = { entryId, groupId, midMode }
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

local function saveCategoryMemory()
  local cat = state.category
  if not cat or cat == "favourites" or cat == "search" then return end
  state.memory[cat] = {
    entryId = state.entryId,
    groupId = state.groupId,
    midMode = state.midMode,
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
  sub:SetText("Forever · eigenständig")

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
  search.ph:SetText("Gegenstände suchen…")
  search:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
  search:SetScript("OnTextChanged", function(self)
    self.ph:SetShown((self:GetText() or "") == "")
  end)
  search:SetScript("OnEnterPressed", function(self)
    UI:ShowSearch(self:GetText())
    self:ClearFocus()
  end)
  frame.search = search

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
    -- MUST use self.cat (Lua 5.1 loop-closure safe)
    b:SetScript("OnClick", function(self)
      UI:SelectCategory(self.cat)
    end)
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

  local mid = CreateFrame("Frame", nil, frame, "BackdropTemplate")
  mid:SetWidth(220)
  mid:SetPoint("TOPLEFT", left, "TOPRIGHT", 10, 0)
  mid:SetPoint("BOTTOMLEFT", left, "BOTTOMRIGHT", 10, 0)
  T.Paint(mid, T.TRACK, 0.85)
  local midTitle = mid:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
  midTitle:SetPoint("TOPLEFT", 10, -8)
  midTitle:SetText("Auswählen")
  T.Text(midTitle, T.DIM)
  frame.midTitle = midTitle
  midBtns = {}
  for i = 1, 16 do
    local b = CreateFrame("Button", nil, mid, "BackdropTemplate")
    b:SetHeight(28)
    b:SetPoint("TOPLEFT", 4, -28 - (i - 1) * 30)
    b:SetPoint("TOPRIGHT", -4, -28 - (i - 1) * 30)
    b:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8" })
    b:SetBackdropColor(0, 0, 0, 0)
    b.text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    b.text:SetPoint("LEFT", 8, 0)
    b.text:SetPoint("RIGHT", -8, 0)
    b.text:SetJustifyH("LEFT")
    b:SetScript("OnClick", function(self)
      if self.kind == "back" then
        UI:GoBack()
      elseif self.kind == "entry" and self.entryId then
        UI:SelectEntry(self.entryId)
      elseif self.kind == "group" then
        UI:SelectGroup(self.groupId)
      end
    end)
    midBtns[i] = b
  end
  mid:EnableMouseWheel(true)
  mid:SetScript("OnMouseWheel", function(_, d)
    local maxo = math.max(0, #state.mid - 16)
    state.midOff = math.min(maxo, math.max(0, state.midOff - d * 3))
    UI:PaintMiddle()
  end)
  frame.mid = mid

  local content = CreateFrame("Frame", nil, frame, "BackdropTemplate")
  content:SetPoint("TOPLEFT", mid, "TOPRIGHT", 10, 0)
  content:SetPoint("BOTTOMRIGHT", -16, 12)
  T.Paint(content, T.CARD, 0.75)

  local header = content:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
  header:SetPoint("TOPLEFT", 14, -12)
  T.Text(header, T.TITLE)
  header:SetText("Kategorie wählen")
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
  local fq = btn(filterBar, 110, 26)
  fq:SetPoint("LEFT", 0, 0)
  fq.text:SetText("Qualität")
  fq:SetScript("OnClick", function()
    local order = { "ALL", 1, 2, 3, 4, 0 }
    local f = ns.db.filters
    local i = 1
    for idx, v in ipairs(order) do if v == f.quality then i = idx break end end
    f.quality = order[(i % #order) + 1]
    UI:RefreshItems()
  end)
  local reset = btn(filterBar, 70, 26)
  reset:SetPoint("LEFT", fq, "RIGHT", 8, 0)
  reset.text:SetText("Reset")
  reset:SetScript("OnClick", function()
    ns.db.filters = ns:DefaultFilters()
    UI:RefreshItems()
  end)
  frame.filterQuality = fq

  itemRows = {}
  for i = 1, ROWS do
    local row = CreateFrame("Button", nil, content, "BackdropTemplate")
    row:SetHeight(42)
    row:SetPoint("TOPLEFT", 10, -78 - (i - 1) * 46)
    row:SetPoint("TOPRIGHT", -18, -78 - (i - 1) * 46)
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
      if not self.itemId then return end
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
      if GameTooltip.SetItemByID then
        GameTooltip:SetItemByID(self.itemId)
      else
        local link = ns:ItemLink(self.itemId)
        if link then GameTooltip:SetHyperlink(link) end
      end
      local sources = ns:GetItemSources(self.itemId)
      if #sources > 0 then
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine("Quellen", 0.2, 1, 0.6)
        for si, s in ipairs(sources) do
          if si > 8 then GameTooltip:AddLine("…", 0.5, 0.5, 0.5) break end
          GameTooltip:AddLine(string.format("%s – %s", s.entryName or "?", s.groupName or "?"), 0.8, 0.8, 0.8)
        end
      end
      GameTooltip:AddLine("ID " .. self.itemId, 0.5, 0.5, 0.5)
      GameTooltip:AddLine("https://www.wowhead.com/forever/item=" .. self.itemId, 0.4, 0.7, 1)
      GameTooltip:Show()
      ns:RequestItem(self.itemId)
    end)
    row:SetScript("OnLeave", function(self)
      self:SetBackdropColor(1, 1, 1, 0.035)
      GameTooltip:Hide()
    end)
    row:SetScript("OnClick", function(self, button)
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
    itemRows[i] = row
  end

  content:EnableMouseWheel(true)
  content:SetScript("OnMouseWheel", function(_, d)
    local maxo = math.max(0, #state.rows - ROWS)
    state.itemOff = math.min(maxo, math.max(0, state.itemOff - d * 3))
    UI:PaintItems()
  end)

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

function UI:ClearItems(message)
  state.rows = {}
  state._rawCount = 0
  state.itemOff = 0
  if frame then
    if message then frame.count:SetText(message) else frame.count:SetText("0") end
  end
  self:PaintItems()
end

function UI:SetHeaderForCategory()
  local label = ns.CATEGORY_LABEL[state.category] or state.category
  frame.header:SetText(label)
  frame.status:SetText("|cff999999Eintrag wählen|r")
end

function UI:SetHeaderForEntry(entry)
  if not entry then return end
  local title = entry.name or entry.id
  if entry.level then
    title = string.format("%s  |cff999999(%d–%d)|r", title, entry.level[1], entry.level[2])
  end
  frame.header:SetText(title)
  if entry.status == "incomplete" then
    frame.status:SetText("|cffffbf4dUnvollständig|r")
  elseif entry.status == "unconfirmed" then
    frame.status:SetText("|cffe8616bNicht bestätigt|r")
  else
    frame.status:SetText("|cff33ff99Bestätigt|r")
  end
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
      kind = "entry",
      entryId = e.id,
      label = (e.name or e.id) .. lv,
      status = e.status,
    })
  end
  return mid
end

function UI:BuildMiddleGroups(entry)
  local mid = {
    { kind = "back", label = "|cff33ff99← Zurück|r" },
    { kind = "group", groupId = nil, label = "Alle Gruppen", status = "confirmed" },
  }
  for _, g in ipairs(ns:GetEntryGroups(entry)) do
    local suffix = (g.itemCount and g.itemCount > 0)
      and string.format(" |cff777777(%d)|r", g.itemCount)
      or " |cffffbf4d(0)|r"
    table.insert(mid, {
      kind = "group",
      groupId = g.id,
      label = (g.name or g.id) .. suffix,
      status = g.status,
    })
  end
  return mid
end

--- Category root: list entries only. No auto-drill.
function UI:ShowEntryList()
  state.midMode = "entries"
  state.entryId = nil
  state.groupId = nil
  state.midOff = 0
  state.mid = self:BuildMiddleEntries()
  frame.midTitle:SetText("Auswählen")
  self:PaintMiddle()
  self:SetHeaderForCategory()
  if #state.mid == 0 then
    frame.status:SetText("|cffffbf4dKeine Einträge|r")
    self:ClearItems("0")
  else
    self:ClearItems("Eintrag wählen")
  end
  saveCategoryMemory()
end

--- One level up: groups → entries. Never auto-selects an entry.
function UI:GoBack()
  if state.midMode == "groups" then
    self:ShowEntryList()
    return
  end
  -- already at entries: stay
  self:ShowEntryList()
end

function UI:SelectCategory(cat)
  if not cat then return end
  if cat == state.category and state.midMode == "entries" and not state.entryId then
    -- already at root of this category
    for id, b in pairs(sideBtns) do b:SetOn(id == cat) end
    return
  end

  saveCategoryMemory()
  state.category = cat
  state.midOff = 0
  for id, b in pairs(sideBtns) do b:SetOn(id == cat) end

  if cat == "favourites" then
    state.entryId = nil
    state.groupId = nil
    state.midMode = "entries"
    state.mid = {}
    frame.midTitle:SetText("Favoriten")
    self:PaintMiddle()
    frame.header:SetText("Favoriten")
    frame.status:SetText("")
    self:RefreshItems()
    return
  end
  if cat == "search" then
    state.entryId = nil
    state.groupId = nil
    state.midMode = "entries"
    state.mid = {}
    frame.midTitle:SetText("Suche")
    self:PaintMiddle()
    self:ShowSearch(frame.search and frame.search:GetText() or "")
    return
  end

  -- Restore last place in this category if valid; else category root list.
  local mem = state.memory[cat]
  if mem and mem.midMode == "groups" and mem.entryId then
    local entry = ns:GetEntry(mem.entryId)
    if entry and entry.category == cat then
      self:SelectEntry(mem.entryId, true)
      if mem.groupId then
        local ok = false
        for _, g in ipairs(entry.groups or {}) do
          if g.id == mem.groupId then ok = true break end
        end
        if ok then self:SelectGroup(mem.groupId, true) end
      end
      return
    end
  end
  self:ShowEntryList()
end

function UI:PaintMiddle()
  for i = 1, 16 do
    local row = state.mid[state.midOff + i]
    local b = midBtns[i]
    if row then
      b:Show()
      b.kind = row.kind
      b.entryId = row.entryId
      b.groupId = row.groupId
      local label = row.label or "?"
      if row.status == "incomplete" then
        label = "|cffffbf4d" .. label .. "|r"
      elseif row.status == "unconfirmed" then
        label = "|cffe8616b" .. label .. "|r"
      end
      b.text:SetText(label)
      local on = false
      if row.kind == "entry" then
        on = (state.midMode == "entries" and row.entryId == state.entryId)
      elseif row.kind == "group" then
        if row.groupId == nil then
          on = (state.midMode == "groups" and state.groupId == nil)
        else
          on = (state.midMode == "groups" and row.groupId == state.groupId)
        end
      elseif row.kind == "back" then
        on = false
      end
      b:SetBackdropColor(on and T.ACCENT[1] or 0, on and T.ACCENT[2] or 0, on and T.ACCENT[3] or 0, on and 0.18 or 0)
      T.Text(b.text, on and T.TEXT or T.DIM)
    else
      b:Hide()
      b.kind, b.entryId, b.groupId = nil, nil, nil
    end
  end
end

--- Enter an instance/profession: show its groups. Default group = Alle (nil).
function UI:SelectEntry(entryId, quiet)
  local entry = ns:GetEntry(entryId)
  if not entry then
    state.entryId = nil
    state.groupId = nil
    self:ClearItems("0")
    frame.header:SetText(tostring(entryId))
    frame.status:SetText("|cffe8616bEintrag nicht gefunden|r")
    return
  end
  -- Guard: entry must belong to current category
  if entry.category and entry.category ~= state.category
      and state.category ~= "favourites" and state.category ~= "search" then
    ns:Print("Nav-Guard: Entry-Kategorie passt nicht – Abbruch.")
    return
  end

  state.entryId = entryId
  state.groupId = nil
  state.itemOff = 0
  state.midOff = 0
  state.midMode = "groups"
  state.mid = self:BuildMiddleGroups(entry)
  frame.midTitle:SetText(entry.name or entryId)
  self:PaintMiddle()
  self:SetHeaderForEntry(entry)
  self:RefreshItems()
  if not quiet then saveCategoryMemory() end
end

function UI:SelectGroup(groupId, quiet)
  if not state.entryId then return end
  local entry = ns:GetEntry(state.entryId)
  if not entry then return end
  if entry.category and entry.category ~= state.category
      and state.category ~= "favourites" and state.category ~= "search" then
    ns:Print("Nav-Guard: Kategorie inkonsistent – neu laden.")
    self:ShowEntryList()
    return
  end

  state.groupId = groupId
  state.itemOff = 0
  state.midMode = "groups"
  self:PaintMiddle()

  if groupId then
    local gname = groupId
    for _, g in ipairs(entry.groups or {}) do
      if g.id == groupId then gname = g.name break end
    end
    frame.header:SetText(string.format("%s  |cff999999› %s|r", entry.name or state.entryId, gname))
  else
    self:SetHeaderForEntry(entry)
  end
  frame.status:SetText("|cff33ff99Bestätigt|r")
  self:RefreshItems()
  if not quiet then saveCategoryMemory() end
end

function UI:GetBaseRows()
  if state.category == "favourites" then
    return ns:FavouriteRows()
  end
  if state.category == "search" then
    return state._searchBase or {}
  end
  if not state.entryId then
    return {}
  end
  local entry = ns:GetEntry(state.entryId)
  if not entry then return {} end
  if entry.category and state.category ~= "favourites" and state.category ~= "search"
      and entry.category ~= state.category then
    return {}
  end
  return ns:CollectEntryItems(entry, state.groupId)
end

function UI:RefreshItems()
  if ns.db then
    ns.db.filters = ns:SanitizeFilters(ns.db.filters)
  end
  local base = self:GetBaseRows()
  state._rawCount = #base
  state.rows = ns:FilterRows(base, ns.db and ns.db.filters)
  if state._rawCount > 0 and #state.rows == 0 and ns:FiltersActive(ns.db.filters) then
    ns.db.filters = ns:DefaultFilters()
    state.rows = base
    ns:Print("Filter hat alle Items ausgeblendet – Filter zurueckgesetzt.")
  end
  state.itemOff = 0
  self:PaintItems()
end

function UI:PaintItems()
  if not frame or not itemRows then return end
  local n = #state.rows
  local raw = state._rawCount or n
  if not state.entryId and state.category ~= "favourites" and state.category ~= "search" then
    frame.count:SetText(raw > 0 and (raw .. " Gegenstände") or "Eintrag wählen")
  elseif n == 0 and raw > 0 and ns:FiltersActive() then
    frame.count:SetText(string.format("0 / %d (Filter)", raw))
  elseif n == 0 then
    frame.count:SetText("0 Gegenstände")
  else
    frame.count:SetText(n .. " Gegenstände")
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
      row.icon:SetTexture(nil)
      row.icon:SetTexture(ns:ItemIcon(data.itemId))
      local hex = ns.QUALITY_HEX[q] or "|cffffffff"
      row.name:SetText(hex .. ns:ItemName(data.itemId) .. "|r")
      local src = data.groupName or ""
      src = src .. string.format("  |cff666666#%d|r", data.itemId)
      if data.sources and #data.sources > 1 then
        src = src .. string.format("  |cff33ff99(+%d)|r", #data.sources - 1)
      end
      if data.status == "incomplete" then src = src .. "  |cffffbf4d!|r" end
      if data.status == "unconfirmed" then src = src .. "  |cffe8616b?|r" end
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
  local f = ns.db and ns.db.filters
  if frame.filterQuality and f then
    local label = "Qualität"
    if f.quality ~= "ALL" then label = "Q:" .. tostring(f.quality) end
    frame.filterQuality.text:SetText(label)
  end
end

function UI:ShowSearch(q)
  saveCategoryMemory()
  for id, b in pairs(sideBtns) do b:SetOn(id == "search") end
  state.category = "search"
  state.entryId = nil
  state.groupId = nil
  state.midMode = "entries"
  state.mid = {}
  frame.midTitle:SetText("Suche")
  self:PaintMiddle()
  state._searchBase = ns:SearchItems(q)
  frame.header:SetText("Suche" .. ((q and q ~= "") and (": " .. q) or ""))
  frame.status:SetText("")
  self:RefreshItems()
end

function UI:DebugDump()
  local cat = state.category or "?"
  local entry = state.entryId and ns:GetEntry(state.entryId)
  local base = self:GetBaseRows()
  local filtered = ns:FilterRows(base, ns.db and ns.db.filters)
  local f = ns.db and ns.db.filters or {}
  local firstIds = {}
  for i = 1, math.min(5, #base) do
    table.insert(firstIds, tostring(base[i].itemId))
  end
  ns:Print(string.format(
    "debug cat=%s mode=%s entry=%s group=%s mid=%d raw=%d filtered=%d shown=%d",
    tostring(cat), tostring(state.midMode), tostring(state.entryId), tostring(state.groupId),
    #(state.mid or {}), #base, #filtered, #(state.rows or {})
  ))
  ns:Print(string.format(
    "debug entryCat=%s filter={q=%s} firstIds=[%s]",
    entry and tostring(entry.category) or "nil",
    tostring(f.quality), table.concat(firstIds, ",")
  ))
end

function UI:OnItemInfo(itemId)
  if frame and frame:IsShown() then
    self:PaintItems()
  end
end

-- Expose state for slash debug
function UI:GetNavState()
  return state
end
