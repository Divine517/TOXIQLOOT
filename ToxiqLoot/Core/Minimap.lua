local _, ns = ...

function ns:PlaceMinimap()
  local button = self.minimap
  if not button or not Minimap then
    return
  end
  local angle = 225
  if self.db and type(self.db.minimapAngle) == "number" then
    angle = self.db.minimapAngle
  end
  local width = Minimap:GetWidth() or 140
  local radius = width / 2 + 8
  local rad = math.rad(angle)
  button:ClearAllPoints()
  button:SetPoint("CENTER", Minimap, "CENTER", math.cos(rad) * radius, math.sin(rad) * radius)
end

function ns:CreateMinimap()
  if self.minimap or not Minimap then
    return
  end
  local button = CreateFrame("Button", "ToxiqLootMinimapButton", Minimap)
  button:SetSize(31, 31)
  button:SetFrameStrata("MEDIUM")
  button:SetFrameLevel(8)
  button:RegisterForClicks("LeftButtonUp")
  button:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
  button:SetNormalTexture("Interface\\AddOns\\ToxiqLoot\\Media\\TOXIQLOOT_Icon")
  button:SetScript("OnClick", function()
    GameTooltip:Hide()
    if ns.UI then
      ns.UI:Toggle()
    end
  end)
  button:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:ClearLines()
    GameTooltip:AddLine("ToxiqLoot")
    GameTooltip:AddLine("/tox", 1, 1, 1)
    GameTooltip:Show()
  end)
  button:SetScript("OnLeave", function()
    GameTooltip:Hide()
  end)
  self.minimap = button
  self:PlaceMinimap()
end
