local _, ns = ...

function ns:RequestItem(itemId)
  itemId = tonumber(itemId)
  if not itemId then return end
  if C_Item and C_Item.RequestLoadItemDataByID then
    C_Item.RequestLoadItemDataByID(itemId)
  else
    GetItemInfo(itemId)
  end
end

function ns:ItemName(itemId)
  itemId = tonumber(itemId)
  if not itemId then return "?" end
  if C_Item and C_Item.GetItemNameByID then
    local n = C_Item.GetItemNameByID(itemId)
    if n and n ~= "" then return n end
  end
  local n = GetItemInfo(itemId)
  if n and n ~= "" then return n end
  self:RequestItem(itemId)
  return "Item " .. itemId
end

function ns:ItemIcon(itemId)
  itemId = tonumber(itemId)
  local fallback = "Interface\\Icons\\INV_Misc_QuestionMark"
  if not itemId then return fallback end
  if C_Item and C_Item.GetItemIconByID then
    local ic = C_Item.GetItemIconByID(itemId)
    -- 0/false/"" must not reach SetTexture (magenta hole)
    if ic and ic ~= 0 and ic ~= "" then return ic end
  end
  local _, _, _, _, _, _, _, _, _, tex = GetItemInfo(itemId)
  if tex and tex ~= 0 and tex ~= "" then return tex end
  return fallback
end

function ns:ItemQuality(itemId)
  itemId = tonumber(itemId)
  if not itemId then return 1 end
  if C_Item and C_Item.GetItemQualityByID then
    local q = C_Item.GetItemQualityByID(itemId)
    if q then return q end
  end
  local _, _, q = GetItemInfo(itemId)
  return q or 1
end

function ns:ItemLink(itemId)
  -- Authentic GetItemInfo link only — no synthetic chat hyperlinks.
  -- (Forged item::::::::80::::::: links vanish on Enter; see Items_ChatLink.lua.)
  itemId = tonumber(itemId)
  if not itemId then return nil end
  local _, link = GetItemInfo(itemId)
  if type(link) == "string" and link:find("|Hitem:", 1, true) then
    return link
  end
  self:RequestItem(itemId)
  return nil
end

function ns:ItemMeta(itemId)
  itemId = tonumber(itemId)
  if not itemId then return nil end
  -- GetItemInfo: 4=itemLevel, 5=RequiredLevel (equip). Never confuse the two.
  local name, _, quality, ilvl, reqLevel, _, _, _, equipLoc, _, _, classId, subClassId = GetItemInfo(itemId)
  if not name then
    self:RequestItem(itemId)
    return nil
  end
  return {
    name = name,
    quality = quality,
    ilvl = ilvl,
    reqLevel = tonumber(reqLevel) or 0,
    equipLoc = equipLoc,
    classId = classId,
    subClassId = subClassId,
  }
end

local refresh = CreateFrame("Frame")
refresh:RegisterEvent("GET_ITEM_INFO_RECEIVED")
if C_Item and C_EventUtils and C_EventUtils.IsEventValid and C_EventUtils.IsEventValid("ITEM_DATA_LOAD_RESULT") then
  refresh:RegisterEvent("ITEM_DATA_LOAD_RESULT")
elseif refresh.RegisterEvent then
  pcall(function() refresh:RegisterEvent("ITEM_DATA_LOAD_RESULT") end)
end
refresh:SetScript("OnEvent", function(_, event, a, b)
  if not ns.UI or not ns.UI.OnItemInfo then return end
  if event == "GET_ITEM_INFO_RECEIVED" then
    -- a=itemId, b=success
    if b ~= false then ns.UI:OnItemInfo(tonumber(a)) end
  else
    ns.UI:OnItemInfo(tonumber(a))
  end
end)
