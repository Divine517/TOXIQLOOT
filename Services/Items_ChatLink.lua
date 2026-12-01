--[[ Chat-safe item and spell links (Forever / Classic).

  Proven failure (TOXIQLOOT 1.1.0):
  Services/Items.lua and Items_ClientSafe.lua built a synthetic hyperlink
    |c…|Hitem:<id>::::::::80:::::::|h[name]|h|r
  when GetItemInfo did not return a link. ChatEdit_InsertLink accepts that
  string into the edit box, but the client rejects forged item links on send.

  Rule: only ChatEdit_InsertLink authentic |Hitem: / |Hspell: links from the
  client APIs. Never forge payloads. Tooltips may use SetItemByID / SetSpellByID
  or ItemTooltipHyperlink ("item:<id>" for SetHyperlink only).
]]
local _, ns = ...

local function looksLikeItemLink(link)
  return type(link) == "string" and link:find("|Hitem:", 1, true) ~= nil
end

local function looksLikeSpellLink(link)
  return type(link) == "string" and link:find("|Hspell:", 1, true) ~= nil
end

local function auctionFrameOpen()
  return AuctionFrame and AuctionFrame.IsShown and AuctionFrame:IsShown()
end

local function auctionBrowseEditVisible()
  -- Forever/Classic AH: do not steal focus from the browse search box.
  if not auctionFrameOpen() then return false end
  local edit = (BrowseName and BrowseName)
    or (AuctionFrameBrowse and AuctionFrameBrowse.BrowseName)
    or (AuctionFrame and AuctionFrame.BrowseName)
  if not edit then return false end
  -- BrowseName can exist while tab visibility is flaky; AuctionFrame shown is enough.
  if edit.IsVisible and edit:IsVisible() then return true end
  return true
end

local function ensureChatEdit()
  if type(ChatEdit_InsertLink) ~= "function" then return false end
  -- ChatEdit_InsertLink routes into AH browse when that UI is up; opening chat first breaks that.
  -- Items_AuctionBrowse_v1 also writes BrowseName explicitly; still never OpenChat over AH.
  if auctionFrameOpen() or auctionBrowseEditVisible() then return true end
  if ChatEdit_GetActiveWindow and not ChatEdit_GetActiveWindow() then
    if ChatFrame_OpenChat then ChatFrame_OpenChat("") end
  end
  return true
end

--- Authentic item link only; never synthesizes. Requests load if missing.
function ns:ItemChatLink(itemId)
  itemId = tonumber(itemId)
  if not itemId or itemId <= 0 then return nil end

  if type(GetItemInfo) == "function" then
    local _, link = GetItemInfo(itemId)
    if looksLikeItemLink(link) then return link end
  end

  if C_Item then
    if type(C_Item.GetItemLinkByItemID) == "function" then
      local ok, link = pcall(C_Item.GetItemLinkByItemID, itemId)
      if ok and looksLikeItemLink(link) then return link end
    end
    if type(C_Item.GetItemInfo) == "function" then
      local ok, _, link = pcall(C_Item.GetItemInfo, itemId)
      if ok and looksLikeItemLink(link) then return link end
    end
  end

  self:RequestItem(itemId)
  return nil
end

--- Authentic spell link only; never synthesizes |Hspell:….
function ns:SpellChatLink(spellId)
  spellId = tonumber(spellId)
  if not spellId or spellId <= 0 then return nil end

  if C_Spell and type(C_Spell.GetSpellLink) == "function" then
    local ok, link = pcall(C_Spell.GetSpellLink, spellId)
    if ok and looksLikeSpellLink(link) then return link end
  end
  if type(GetSpellLink) == "function" then
    local link = GetSpellLink(spellId)
    if looksLikeSpellLink(link) then return link end
  end

  if self.RequestSpell then self:RequestSpell(spellId) end
  return nil
end

--- For GameTooltip:SetHyperlink — authentic link or plain item:<id> (no forge).
function ns:ItemTooltipHyperlink(itemId)
  itemId = tonumber(itemId)
  if not itemId or itemId <= 0 then return nil end
  local real = self:ItemChatLink(itemId)
  if real then return real end
  self:RequestItem(itemId)
  return "item:" .. itemId
end

function ns:InsertItemChatLink(itemId)
  local link = self:ItemChatLink(itemId)
  if not link then
    self:Print("Gegenstand noch nicht geladen. Bitte kurz warten und erneut Shift-klicken.")
    return false
  end
  if not ensureChatEdit() then return false end
  ChatEdit_InsertLink(link)
  return true
end

function ns:InsertSpellChatLink(spellId)
  local link = self:SpellChatLink(spellId)
  if not link then
    if self.RequestSpell then self:RequestSpell(spellId) end
    return false
  end
  if not ensureChatEdit() then return false end
  ChatEdit_InsertLink(link)
  return true
end

--- Profession recipe chat link.
--- Craft with a created item (BS/LW/…): prefer the item link (loot chat).
--- Enchant / no create-item: authentic spell link.
function ns:InsertRecipeChatLink(spellId, createdItemId)
  spellId = tonumber(spellId)
  createdItemId = tonumber(createdItemId)
  if createdItemId and createdItemId <= 0 then createdItemId = nil end

  if (not createdItemId or createdItemId <= 0) and spellId and self.ProfessionMats then
    local info = self:ProfessionMats(spellId)
    if info and info.createdItemId and info.createdItemId > 0 then
      createdItemId = info.createdItemId
    end
  end

  if createdItemId and createdItemId > 0 then
    if self:InsertItemChatLink(createdItemId) then
      return true
    end
  end

  if spellId and self:InsertSpellChatLink(spellId) then
    return true
  end

  self:Print("Rezept-Link noch nicht verfuegbar. Bitte kurz warten und erneut Shift-klicken.")
  return false
end

-- ItemLink must not forge chat-breaking payloads. Prefer authentic; else nil.
function ns:ItemLink(itemId)
  return self:ItemChatLink(itemId)
end
