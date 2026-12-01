--[[ Phase 5: Blizzard AH Browse insert for Forever/Classic.
  When AuctionFrame is open, put the item NAME into BrowseName and search.
  Does not depend on Auctionator/TSM. Wraps InsertItemChatLink.
]]
local _, ns = ...

local function auctionFrameShown()
  return AuctionFrame and AuctionFrame.IsShown and AuctionFrame:IsShown()
end

local function ensureBrowseTab()
  if not auctionFrameShown() then return end
  -- Classic: type "list" = Browse. Tab1 is typically Browse.
  if AuctionFrame.type and AuctionFrame.type ~= "list" then
    if AuctionFrameTab1 and AuctionFrameTab1.Click then
      pcall(function() AuctionFrameTab1:Click() end)
    elseif type(AuctionFrameTab_OnClick) == "function" and AuctionFrameTab1 then
      pcall(AuctionFrameTab_OnClick, AuctionFrameTab1, 1)
    end
  end
end

local function getBrowseNameEdit()
  if not auctionFrameShown() then return nil end
  ensureBrowseTab()
  local candidates = {
    BrowseName,
    AuctionFrameBrowse and AuctionFrameBrowse.BrowseName,
    AuctionFrame and AuctionFrame.BrowseName,
  }
  for i = 1, #candidates do
    local edit = candidates[i]
    if edit and edit.GetObjectType and edit:GetObjectType() == "EditBox" then
      return edit
    end
  end
  return nil
end

local function itemNameForBrowse(itemId)
  itemId = tonumber(itemId)
  if not itemId then return nil end
  if type(GetItemInfo) == "function" then
    local name = GetItemInfo(itemId)
    if type(name) == "string" and name ~= "" then return name end
  end
  if ns.ItemName then
    local name = ns:ItemName(itemId)
    if type(name) == "string" and name ~= "" and not name:find("^Item ") then
      return name
    end
  end
  if ns.RequestItem then ns:RequestItem(itemId) end
  return nil
end

local function triggerBrowseSearch()
  if BrowseSearchButton and BrowseSearchButton.Click then
    pcall(function() BrowseSearchButton:Click() end)
    return
  end
  if type(AuctionFrameBrowse_Search) == "function" then
    pcall(AuctionFrameBrowse_Search)
  end
end

--- Put item name into AH Browse search. Returns true if browse UI accepted it.
function ns:TryInsertItemAuctionBrowse(itemId)
  if not auctionFrameShown() then return false end
  local name = itemNameForBrowse(itemId)
  if not name then return false end
  local edit = getBrowseNameEdit()
  if not edit then return false end

  if edit.SetFocus then pcall(function() edit:SetFocus() end) end
  if edit.SetText then
    edit:SetText(name)
  else
    return false
  end
  if edit.HighlightText then pcall(function() edit:HighlightText() end) end
  triggerBrowseSearch()
  return true
end

-- Prefer AH browse when open; otherwise authentic chat link (original behaviour).
local _prevInsert = ns.InsertItemChatLink
function ns:InsertItemChatLink(itemId)
  itemId = tonumber(itemId)
  if itemId and itemId > 0 and self:TryInsertItemAuctionBrowse(itemId) then
    return true
  end
  if _prevInsert then
    return _prevInsert(self, itemId)
  end
  return false
end
