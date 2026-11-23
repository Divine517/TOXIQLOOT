--[[ TOXIQLOOT – Mehrteilige Kaufkosten (Ehre, Abzeichen, Händlerwährungen, Tausch) für Item-/Rezeptzeilen.
  Lädt nach Services/BuyPrice.lua und ersetzt ns:GetItemBuyPriceText/-Tooltip; die Rezeptfunktionen
  dort laufen über diese beiden. Daten: Data/VendorBuyPrices_v2.lua (Tradebook + Spyglass + AllTheThings
  + AtlasLoot-Düsterbruch). Nur belegte Kaufkosten – der Client-Verkaufspreis ist KEINE Quelle.
]]
local _, ns = ...

local DIM = "|cff999999"
local HONOR_COLOR = "|cffe6cc80"
local FAVOR_COLOR = "|cffb48cff"
local TOKEN_COLOR = "|cffffffff"
local TRADE_COLOR = "|cff66bbff"
local WARN_COLOR = "|cffff8040"
local MAX_COMPACT_PARTS = 2

local TOKEN_DE = {
  [20558] = { "WSG", "WSG-Abzeichen" },
  [20559] = { "AB", "AB-Abzeichen" },
  [20560] = { "AV", "AV-Abzeichen" },
  [274895] = { "Darkspear", "Darkspear-Abzeichen" },
  [226404] = { "Real", "Angelaufener Untermine-Real" },
  [19182] = { "Ticket", "Dunkelmond-Preisticket" },
}
local CURRENCY_DE = { [515] = "Dunkelmond-Ticket" }
local SIDE_DE = { A = "Allianz", H = "Horde" }
local SRC_DE = { tradebook = "Tradebook", spyglass = "Spyglass", att = "AllTheThings", atlasloot = "AtlasLoot" }

local function data() return ns.VendorBuyPrices end

local function row(itemId)
  local V = data()
  itemId = tonumber(itemId)
  return itemId and V and V.byItem and V.byItem[itemId] or nil
end

local function costItem(id)
  local V = data()
  return V and V.costItems and V.costItems[id] or nil
end

local function itemIcon(id)
  local ci = costItem(id)
  if ci and ci.ic then return ci.ic end
  if GetItemIcon then
    local ok, ic = pcall(GetItemIcon, id)
    if ok and ic then return ic end
  end
end

local function itemName(id)
  if GetItemInfo then
    local ok, n = pcall(GetItemInfo, id)
    if ok and type(n) == "string" and n ~= "" then return n end
  end
  local ci = costItem(id)
  return ci and ci.n or ("Gegenstand " .. id)
end

local function iconTag(id, size)
  local ic = itemIcon(id)
  return ic and ("|T" .. ic .. ":" .. (size or 0) .. "|t") or nil
end

-- One item component: compact "10×AV" / "8×<icon>", full "10× <icon> AV-Abzeichen".
local function itemPart(id, count, full)
  local de = TOKEN_DE[id]
  if full then
    local ic = iconTag(id, 14)
    return TOKEN_COLOR .. count .. "×|r " .. (ic and (ic .. " ") or "") .. (de and de[2] or itemName(id))
  end
  if de then return TOKEN_COLOR .. count .. "×" .. de[1] .. "|r" end
  local ci = costItem(id)
  if ci and ci.short then return TOKEN_COLOR .. count .. "×" .. ci.short .. "|r" end
  local ic = iconTag(id, 0)
  return TOKEN_COLOR .. count .. "×|r" .. (ic or itemName(id))
end

local function copperPart(c, full)
  if c.copper then return ns:FormatCopper(c.copper) end
  if c.copperMin and c.copperMax then
    if full then return ns:FormatCopper(c.copperMin) .. DIM .. " – |r" .. ns:FormatCopper(c.copperMax) end
    return DIM .. "ab |r" .. ns:FormatCopper(c.copperMin)
  end
end

local function favorPart(c, full)
  if c.favor then return ns:FormatFavor(c.favor) end
  if c.favorMin and c.favorMax then
    if full then return FAVOR_COLOR .. c.favorMin .. " – " .. c.favorMax .. " Gunst|r" end
    return DIM .. "ab |r" .. ns:FormatFavor(c.favorMin)
  end
end

local function currencyName(id)
  local V = data()
  return CURRENCY_DE[id] or (V and V.currencies and V.currencies[id]) or ("Währung " .. id)
end

-- Ordered list of display parts for one cost table (top-level row or one variant).
local function parts(c, full, out)
  out = out or {}
  if c.items then
    for _, it in ipairs(c.items) do out[#out + 1] = itemPart(it[1], it[2], full) end
  end
  if c.honor then out[#out + 1] = HONOR_COLOR .. c.honor .. " Ehre|r" end
  local cp = copperPart(c, full)
  if cp then out[#out + 1] = cp end
  local fp = favorPart(c, full)
  if fp then out[#out + 1] = fp end
  if c.cur then
    for _, cu in ipairs(c.cur) do out[#out + 1] = TOKEN_COLOR .. cu[2] .. "|r " .. currencyName(cu[1]) end
  end
  return out
end

local function variantList(r, tag)
  local v = r[tag]
  if not v then return nil end
  if r[tag .. "multi"] then return v end
  return { v }
end

-- Variants that apply to the current faction view; second value = more variants exist (tooltip only).
local function pickVariants(r)
  if not (r.A or r.H or r.X) then return nil, false end
  local fac = ns.GetResolvedFaction and ns:GetResolvedFaction() or "both"
  local list
  if fac == "Alliance" and r.A then list = variantList(r, "A")
  elseif fac == "Horde" and r.H then list = variantList(r, "H")
  else list = variantList(r, "A") or variantList(r, "H") or variantList(r, "X") end
  if not list then list = variantList(r, "X") or variantList(r, "A") or variantList(r, "H") end
  local more = #list > 1 or (r.A ~= nil and r.H ~= nil and fac ~= "Alliance" and fac ~= "Horde")
  return list, more
end

local function isTrade(r, v)
  return (v and v.trade) or (r.trade and not v)
end

local function join(list, sep)
  return table.concat(list, DIM .. (sep or " + ") .. "|r")
end

function ns:GetItemBuyPriceText(itemId)
  local r = row(itemId)
  if not r then return nil end
  local list, more = pickVariants(r)
  local v = list and list[1]
  local p = parts(r, false)
  if v then parts(v, false, p) end
  if #p == 0 then return nil end
  if #p > MAX_COMPACT_PARTS then
    local cut = {}
    for i = 1, MAX_COMPACT_PARTS do cut[i] = p[i] end
    p, more = cut, true
  end
  local t = join(p)
  if isTrade(r, v) then t = TRADE_COLOR .. "Tausch:|r " .. t end
  if r.unc then t = t .. WARN_COLOR .. "?|r" end
  if more then t = t .. DIM .. " …|r" end
  return t
end

local function variantLine(r, v)
  local p = parts(r, true)
  parts(v, true, p)
  if #p == 0 then return nil end
  return (isTrade(r, v) and (TRADE_COLOR .. "Tausch:|r ") or "") .. join(p)
end

function ns:GetItemBuyPriceTooltip(itemId)
  local r = row(itemId)
  if not r then return nil end
  local lines = {}
  if r.A or r.H or r.X then
    for _, tag in ipairs({ "A", "H", "X" }) do
      local list = variantList(r, tag)
      if list then
        local txt = {}
        for _, v in ipairs(list) do txt[#txt + 1] = variantLine(r, v) end
        local label = SIDE_DE[tag] and (" " .. SIDE_DE[tag]) or ""
        local sep = r.unc and (DIM .. " oder |r") or (DIM .. " / |r")
        lines[#lines + 1] = "Kaufpreis" .. label .. ": " .. table.concat(txt, sep)
      end
    end
    if r.unc then
      lines[#lines + 1] = WARN_COLOR .. "Quellen widersprechen sich – Preis unbestätigt|r"
    elseif r.Amulti or r.Hmulti or r.Xmulti then
      lines[#lines + 1] = DIM .. "Preis je nach Händler|r"
    end
  else
    local p = parts(r, true)
    if #p == 0 then return nil end
    lines[1] = (isTrade(r) and (TRADE_COLOR .. "Tausch:|r ") or "Kaufpreis: ") .. join(p)
    if r.n and r.n > 1 then lines[1] = lines[1] .. string.format(" %s(%d Händler)|r", DIM, r.n) end
  end
  if #lines == 0 then return nil end
  if r.side and SIDE_DE[r.side] then lines[#lines + 1] = DIM .. "Händler: nur " .. SIDE_DE[r.side] .. "|r" end
  if r.rank then lines[#lines + 1] = DIM .. "Benötigt PvP-Rang " .. r.rank .. "|r" end
  if r.src then
    local s = {}
    for part in string.gmatch(r.src, "[^+]+") do s[#s + 1] = SRC_DE[part] or part end
    lines[#lines + 1] = DIM .. "Quelle: " .. table.concat(s, ", ") .. "|r"
  end
  return table.concat(lines, "\n")
end
