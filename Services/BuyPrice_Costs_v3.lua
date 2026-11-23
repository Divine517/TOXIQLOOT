--[[ TOXIQLOOT – Tooltip-Zusatz für Kaufpreise aus Data/VendorBuyPrices_v3.lua (ev="forever_itemsparse_buyprice").
  Lädt nach Services/BuyPrice_Costs.lua und erweitert nur den Tooltip solcher Zeilen: Quellenname deutsch,
  Stückzahl, benötigter Ruf, Rufrabatt-Hinweis und Kennzeichnung als Client-Grundpreis (kein Ingame-Scan).
  Die Kompaktzeile bleibt der Grundpreis.
]]
local _, ns = ...

local DIM = "|cff999999"
local NOTE = "|cffc0a060"
local REP_DE = { Friendly = "Freundlich", Honored = "Wohlwollend", Revered = "Respektvoll", Exalted = "Ehrfürchtig" }
-- Classic-Rufrabatt: ab Wohlwollend 10 % beim Händler dieser Fraktion (Tradebook: 452 Scans exakt −10 %, keine
-- weiteren Stufen beobachtet).
local DISCOUNT_FROM = { Honored = true, Revered = true, Exalted = true }
local SRC_V3_DE = {
  itemsparse = "Forever-Client (ItemSparse)",
  att_vendor = "AllTheThings-Händlerliste",
  spyglass_av = "Spyglass Alteractal",
  spyglass_ab = "Spyglass Arathibecken",
  spyglass_wsg = "Spyglass Kriegshymnenschlucht",
}

local function row(itemId)
  local V = ns.VendorBuyPrices
  itemId = tonumber(itemId)
  return itemId and V and V.byItem and V.byItem[itemId] or nil
end

local baseTooltip = ns.GetItemBuyPriceTooltip

function ns:GetItemBuyPriceTooltip(itemId)
  local t = baseTooltip(self, itemId)
  local r = row(itemId)
  if not t or not r or r.ev ~= "forever_itemsparse_buyprice" then return t end
  t = t:gsub("Quelle: ([^|\n]*)", function(list)
    local s = {}
    for part in string.gmatch(list, "[^,]+") do
      part = part:gsub("^%s+", ""):gsub("%s+$", "")
      s[#s + 1] = SRC_V3_DE[part] or part
    end
    return "Quelle: " .. table.concat(s, ", ")
  end)
  local extra = {}
  if r.stack and r.stack > 1 then extra[#extra + 1] = DIM .. "Preis gilt für " .. r.stack .. " Stück|r" end
  if r.rep and REP_DE[r.rep] then
    extra[#extra + 1] = DIM .. "Benötigt Ruf: " .. REP_DE[r.rep] .. "|r"
    if DISCOUNT_FROM[r.rep] and r.copper then
      local disc = ns:FormatCopper(math.floor(r.copper * 0.9 + 0.5))
      if disc then extra[#extra + 1] = DIM .. "Mit Rufrabatt (−10 %): " .. disc .. DIM .. " (rechnerisch)|r" end
    end
  end
  extra[#extra + 1] = NOTE .. "Grundpreis aus Forever-Clientdaten, Händler belegt – nicht ingame gescannt|r"
  return t .. "\n" .. table.concat(extra, "\n")
end
