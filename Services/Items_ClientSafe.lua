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
  -- Authentic GetItemInfo link only. Do not forge |Hitem:…::::::::80:::::::|
  -- payloads: ChatEdit_InsertLink accepts them, but Forever/Classic discard
  -- the chat message on send. See Services/Items_ChatLink.lua.
  itemId = tonumber(itemId)
  if not itemId then return nil end
  local _, link = safeGetItemInfo(itemId)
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
  local name, _, quality, ilvl, reqLevel, _, _, _, equipLoc, _, _, classId, subClassId = safeGetItemInfo(itemId)
  if not name then
    -- C_Item fallbacks when GetItemInfo unavailable (no reqLevel from C_Item alone)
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
      reqLevel = tonumber(reqLevel) or 0,
      equipLoc = equipLoc,
      classId = classId,
      subClassId = subClassId,
    }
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
