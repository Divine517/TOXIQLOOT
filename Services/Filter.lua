local _, ns = ...

-- Soft filters: if item info not cached yet, KEEP the row (never empty a full list by accident).

local SLOT = {
  INVTYPE_HEAD = "HEAD", INVTYPE_NECK = "NECK", INVTYPE_SHOULDER = "SHOULDER",
  INVTYPE_CLOAK = "BACK", INVTYPE_CHEST = "CHEST", INVTYPE_ROBE = "CHEST",
  INVTYPE_WRIST = "WRIST", INVTYPE_HAND = "HANDS", INVTYPE_WAIST = "WAIST",
  INVTYPE_LEGS = "LEGS", INVTYPE_FEET = "FEET", INVTYPE_FINGER = "FINGER",
  INVTYPE_TRINKET = "TRINKET", INVTYPE_WEAPON = "WEAPON", INVTYPE_2HWEAPON = "WEAPON",
  INVTYPE_WEAPONMAINHAND = "WEAPON", INVTYPE_WEAPONOFFHAND = "WEAPON",
  INVTYPE_RANGED = "WEAPON", INVTYPE_RANGEDRIGHT = "WEAPON",
  INVTYPE_HOLDABLE = "OFFHAND", INVTYPE_SHIELD = "OFFHAND",
}

local function armorType(classId, subClassId)
  if classId == 4 then
    if subClassId == 1 then return "CLOTH" end
    if subClassId == 2 then return "LEATHER" end
    if subClassId == 3 then return "MAIL" end
    if subClassId == 4 then return "PLATE" end
  end
  if classId == 2 then return "WEAPON" end
  return "OTHER"
end

-- No quality filter anymore; an old saved filters.quality key is dropped by SanitizeFilters.
function ns:DefaultFilters()
  return { slot = "ALL", itype = "ALL" }
end

function ns:SanitizeFilters(filters)
  local d = self:DefaultFilters()
  if type(filters) ~= "table" then return d end
  local slot = filters.slot
  if type(slot) ~= "string" then slot = "ALL" end
  local itype = filters.itype
  if type(itype) ~= "string" then itype = "ALL" end
  return { slot = slot, itype = itype }
end

function ns:FiltersActive(filters)
  filters = filters or (ns.db and ns.db.filters)
  if not filters then return false end
  return (filters.slot or "ALL") ~= "ALL" or (filters.itype or "ALL") ~= "ALL"
end

function ns:PassFilter(itemId, filters)
  if not filters then return true end
  if not self:FiltersActive(filters) then return true end
  local meta = ns:ItemMeta(itemId)
  if not meta then return true end -- keep until cached
  if (filters.slot or "ALL") ~= "ALL" then
    local s = SLOT[meta.equipLoc or ""]
    if s ~= filters.slot then return false end
  end
  if (filters.itype or "ALL") ~= "ALL" then
    if armorType(meta.classId, meta.subClassId) ~= filters.itype then return false end
  end
  return true
end

function ns:FilterRows(rows, filters)
  local out = {}
  for _, row in ipairs(rows or {}) do
    if row.spellId or self:PassFilter(row.itemId, filters) then
      table.insert(out, row)
    end
  end
  return out
end
