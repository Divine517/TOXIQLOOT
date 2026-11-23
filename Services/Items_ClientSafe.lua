--[[ Forever-safe item API wrappers.
  On some Forever builds global GetItemInfo can be nil. Calling it aborts PaintItems
  for dungeon/raid item rows (profession spell rows skip ItemQuality).
  Loads after Services/Items.lua and redefines name/quality/meta/link helpers.
]]
local _, ns = ...

local function safeGetItemInfo(itemId)
  if type(GetItemInfo) ~= "function" then return nil end
  return GetItemInfo(itemId)
end

function ns:RequestItem(itemId)
  itemId = tonumber(itemId)
  if not itemId then return end
  if C_Item and C_Item.RequestLoadItemDataByID then
    C_Item.RequestLoadItemDataByID(itemId)
  else
    safeGetItemInfo(itemId)
  end
end

function ns:ItemName(itemId)
  itemId = tonumber(itemId)
  if not itemId then return "?" end
  if C_Item and C_Item.GetItemNameByID then
    local n = C_Item.GetItemNameByID(itemId)
    if n and n ~= "" then return n end
  end
  local n = safeGetItemInfo(itemId)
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
    if ic and ic ~= 0 and ic ~= "" then return ic end
  end
  local _, _, _, _, _, _, _, _, _, tex = safeGetItemInfo(itemId)
  if tex and tex ~= 0 and tex ~= "" then return tex end
  return fallback
end

function ns:ItemQuality(itemId)
  itemId = tonumber(itemId)
  if not itemId then return 1 end
  if C_Item and C_Item.GetItemQualityByID then
    local q = C_Item.GetItemQualityByID(itemId)
    if q ~= nil then return q end
  end
  local _, _, q = safeGetItemInfo(itemId)
  return q or 1
end

function ns:ItemLink(itemId)
  itemId = tonumber(itemId)
  if not itemId then return nil end
  local _, link = safeGetItemInfo(itemId)
  if link then return link end
  self:RequestItem(itemId)
  local q = self:ItemQuality(itemId)
  local hex = (ns.QUALITY_HEX and ns.QUALITY_HEX[q]) or "|cffffffff"
  return string.format("%s|Hitem:%d::::::::80:::::::|h[%s]|h|r", hex, itemId, self:ItemName(itemId))
end

function ns:ItemMeta(itemId)
  itemId = tonumber(itemId)
  if not itemId then return nil end
  local name, _, quality, ilvl, _, _, _, _, equipLoc, _, _, classId, subClassId = safeGetItemInfo(itemId)
  if not name then
    -- C_Item fallbacks when GetItemInfo unavailable
    if C_Item and C_Item.GetItemNameByID then
      name = C_Item.GetItemNameByID(itemId)
    end
    if not name or name == "" then
      self:RequestItem(itemId)
      return nil
    end
    quality = (C_Item and C_Item.GetItemQualityByID and C_Item.GetItemQualityByID(itemId)) or 1
    return {
      name = name,
      quality = quality,
      ilvl = ilvl,
      equipLoc = equipLoc,
      classId = classId,
      subClassId = subClassId,
    }
  end
  return {
    name = name,
    quality = quality,
    ilvl = ilvl,
    equipLoc = equipLoc,
    classId = classId,
    subClassId = subClassId,
  }
end
