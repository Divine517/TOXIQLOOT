local _, ns = ...
local btn

local function pos()
  if not btn or not ns.db then return end
  local a = math.rad(ns.db.minimap.angle or 210)
  btn:SetPoint("CENTER", Minimap, "CENTER", math.cos(a) * 80, math.sin(a) * 80)
end

function ns:InitMinimap()
  if btn then return end
  btn = CreateFrame("Button", "TOXIQLOOT_Minimap", Minimap)
  btn:SetSize(32, 32)
  btn:SetFrameStrata("MEDIUM")
  btn:RegisterForClicks("AnyUp")
  btn:RegisterForDrag("LeftButton")
  local icon = btn:CreateTexture(nil, "BACKGROUND")
  icon:SetAllPoints()
  icon:SetTexture("Interface\\AddOns\\TOXIQLOOT\\Media\\TOXIQLOOT_Icon")
  icon:SetTexCoord(0, 1, 0, 1)
  local border = btn:CreateTexture(nil, "OVERLAY")
  border:SetSize(54, 54)
  border:SetPoint("CENTER")
  border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
  btn:SetScript("OnClick", function() ns.UI:Toggle() end)
  btn:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:AddLine("TOXIQLOOT", 0.2, 1, 0.6)
    GameTooltip:Show()
  end)
  btn:SetScript("OnLeave", function() GameTooltip:Hide() end)
  btn:SetScript("OnDragStart", function(self)
    self:SetScript("OnUpdate", function()
      local mx, my = Minimap:GetCenter()
      local cx, cy = GetCursorPosition()
      local s = Minimap:GetEffectiveScale()
      cx, cy = cx / s, cy / s
      ns.db.minimap.angle = math.deg(math.atan2(cy - my, cx - mx))
      pos()
    end)
  end)
  btn:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
  pos()
end
