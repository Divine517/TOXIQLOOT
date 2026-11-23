--[[ Thin modern scrollbar for TOXIQLOOT (track + draggable thumb, no arrows). ]]
local _, ns = ...
local T = ns.Theme
ns.Scrollbar = ns.Scrollbar or {}
local SB = ns.Scrollbar

local function clamp(v, a, b)
  if v < a then return a end
  if v > b then return b end
  return v
end

--- Create a thin vertical scrollbar.
-- @param parent frame
-- @param opts { width?, onChange(offset) }
function SB:Create(parent, opts)
  opts = opts or {}
  local width = opts.width or 5
  local bar = CreateFrame("Frame", nil, parent, "BackdropTemplate")
  bar:SetWidth(width)
  bar:EnableMouse(true)
  bar:Hide()
  T.Paint(bar, T.SURFACE, 0.55)

  local thumb = CreateFrame("Button", nil, bar, "BackdropTemplate")
  thumb:SetWidth(width)
  thumb:SetHeight(24)
  thumb:SetPoint("TOP")
  thumb:EnableMouse(true)
  thumb:RegisterForDrag("LeftButton")
  T.Paint(thumb, T.ACCENT, 0.55)
  thumb:SetBackdropBorderColor(T.ACCENT[1], T.ACCENT[2], T.ACCENT[3], 0.35)

  bar._max = 0
  bar._offset = 0
  bar._visible = 1
  bar._onChange = opts.onChange
  bar.thumb = thumb

  local function applyThumb()
    local maxo = bar._max or 0
    local vis = bar._visible or 1
    if maxo <= 0 then
      bar:Hide()
      return
    end
    bar:Show()
    local h = bar:GetHeight() or 1
    local ratio = vis / (vis + maxo)
    if ratio > 1 then ratio = 1 end
    local th = math.max(18, h * ratio)
    thumb:SetHeight(th)
    local travel = math.max(0, h - th)
    local y = 0
    if maxo > 0 then
      y = -((bar._offset or 0) / maxo) * travel
    end
    thumb:ClearAllPoints()
    thumb:SetPoint("TOP", bar, "TOP", 0, y)
  end

  function bar:SetScroll(offset, maxOffset, visibleCount)
    self._offset = clamp(offset or 0, 0, math.max(0, maxOffset or 0))
    self._max = math.max(0, maxOffset or 0)
    self._visible = math.max(1, visibleCount or 1)
    applyThumb()
  end

  function bar:GetOffset()
    return self._offset or 0
  end

  local dragging = false
  thumb:SetScript("OnDragStart", function(self)
    dragging = true
    self:SetScript("OnUpdate", function()
      if not dragging then return end
      local x, y = GetCursorPosition()
      local scale = bar:GetEffectiveScale()
      local _, top = bar:GetTop(), bar:GetTop()
      local bottom = bar:GetBottom()
      local h = bar:GetHeight() or 1
      local th = thumb:GetHeight() or 18
      local travel = math.max(1, h - th)
      local cursorY = y / scale
      local rel = clamp((top - cursorY) / travel, 0, 1)
      local maxo = bar._max or 0
      local newOff = math.floor(rel * maxo + 0.5)
      if newOff ~= bar._offset then
        bar._offset = newOff
        applyThumb()
        if bar._onChange then bar._onChange(newOff) end
      else
        applyThumb()
      end
    end)
  end)
  thumb:SetScript("OnDragStop", function(self)
    dragging = false
    self:SetScript("OnUpdate", nil)
  end)

  bar:SetScript("OnMouseDown", function(self, button)
    if button ~= "LeftButton" then return end
    local _, y = GetCursorPosition()
    local scale = self:GetEffectiveScale()
    local top = self:GetTop()
    local h = self:GetHeight() or 1
    local th = thumb:GetHeight() or 18
    local travel = math.max(1, h - th)
    local rel = clamp((top - y / scale) / travel, 0, 1)
    local newOff = math.floor(rel * (self._max or 0) + 0.5)
    self._offset = newOff
    applyThumb()
    if self._onChange then self._onChange(newOff) end
  end)

  bar:SetScript("OnSizeChanged", function() applyThumb() end)

  return bar
end
