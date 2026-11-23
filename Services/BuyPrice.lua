--[[ TOXIQLOOT – Kaufpreise (Händler) für Item- und Rezeptzeilen.
  Daten: Data/VendorBuyPrices_v1.lua (Tradebook CommunityVendors, MIT) und fv= aus
  Data/Crafting/RecipeSourceDetails_v1.lua (Händlergunst). Nur gescannte Kaufpreise –
  der Client-Verkaufspreis eines Items ist bewusst KEINE Quelle.
  Preise sind Item-Eigenschaften; der Fraktionsblick ändert sie nicht.
]]
local _, ns = ...

local FAVOR_COLOR = "|cffb48cff"
local DIM = "|cff999999"

local function priceRow(itemId)
  local V = ns.VendorBuyPrices
  itemId = tonumber(itemId)
  return itemId and V and V.byItem and V.byItem[itemId] or nil
end

function ns:FormatCopper(copper)
  copper = tonumber(copper)
  if not copper or copper <= 0 then return nil end
  if GetCoinTextureString then
    local ok, s = pcall(GetCoinTextureString, copper)
    if ok and type(s) == "string" and s ~= "" then return s end
  end
  local g, s, c = math.floor(copper / 10000), math.floor(copper / 100) % 100, copper % 100
  local parts = {}
  if g > 0 then parts[#parts + 1] = "|cffffd700" .. g .. "g|r" end
  if s > 0 then parts[#parts + 1] = "|cffc7c7cf" .. s .. "s|r" end
  if c > 0 then parts[#parts + 1] = "|cffeda55f" .. c .. "k|r" end
  return table.concat(parts, " ")
end

function ns:FormatFavor(n)
  n = tonumber(n)
  if not n or n <= 0 then return nil end
  return FAVOR_COLOR .. n .. " Gunst|r"
end

local function copperText(r, full)
  if r.copper then return ns:FormatCopper(r.copper) end
  if r.copperMin and r.copperMax then
    if full then
      return ns:FormatCopper(r.copperMin) .. DIM .. " – |r" .. ns:FormatCopper(r.copperMax)
    end
    return DIM .. "ab |r" .. ns:FormatCopper(r.copperMin)
  end
end

local function favorText(r, full)
  if r.favor then return ns:FormatFavor(r.favor) end
  if r.favorMin and r.favorMax then
    if full then return FAVOR_COLOR .. r.favorMin .. " – " .. r.favorMax .. " Gunst|r" end
    return DIM .. "ab |r" .. ns:FormatFavor(r.favorMin)
  end
end

local function joinCosts(a, b)
  if a and b then return a .. DIM .. " + |r" .. b end
  return a or b
end

-- Kompakter Zeilentext (Spanne als "ab X") oder nil.
function ns:GetItemBuyPriceText(itemId)
  local r = priceRow(itemId)
  if not r then return nil end
  return joinCosts(copperText(r, false), favorText(r, false))
end

-- Tooltipzeile mit voller Spanne oder nil.
function ns:GetItemBuyPriceTooltip(itemId)
  local r = priceRow(itemId)
  if not r then return nil end
  local t = joinCosts(copperText(r, true), favorText(r, true))
  if not t then return nil end
  local n = r.n and r.n > 1 and string.format(" %s(%d Händler)|r", DIM, r.n) or ""
  return "Kaufpreis: " .. t .. n
end

local function recipeItemFor(spellId)
  local pdb = ns.ProfessionDB
  local ri = pdb and pdb.recipeItemForSpell and pdb.recipeItemForSpell[spellId]
  if ri then return ri end
  local det = ns.RecipeSourceDetails and ns.RecipeSourceDetails.bySpell
  if det and det[spellId] and det[spellId].ri then return det[spellId].ri end
  local V = ns.VendorBuyPrices
  return V and V.recipeItemBySpell and V.recipeItemBySpell[spellId] or nil
end

function ns:GetRecipeBuyPriceText(spellId)
  spellId = tonumber(spellId)
  if not spellId then return nil end
  local ri = recipeItemFor(spellId)
  local t = ri and self:GetItemBuyPriceText(ri)
  if t then return t end
  local det = ns.RecipeSourceDetails and ns.RecipeSourceDetails.bySpell
  local d = det and det[spellId]
  if d and d.fv then return self:FormatFavor(d.fv) end
  return nil
end

function ns:GetRecipeBuyPriceTooltip(spellId)
  spellId = tonumber(spellId)
  if not spellId then return nil end
  local ri = recipeItemFor(spellId)
  local t = ri and self:GetItemBuyPriceTooltip(ri)
  if t then return t end
  local det = ns.RecipeSourceDetails and ns.RecipeSourceDetails.bySpell
  local d = det and det[spellId]
  if d and d.fv then return "Kaufpreis: " .. self:FormatFavor(d.fv) .. DIM .. " (Händlergunst)|r" end
  return nil
end
