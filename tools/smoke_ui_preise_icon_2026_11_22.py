"""Offline smoke: quality filter removed, vendor buy prices in rows, TOXIQLOOT minimap icon.

Reuses the WoW mocks + TOC loader of tools/smoke_nav3_repair_2026_11_22.lua (up to the
`loadErrors=` line). Not loaded by the addon. Also cross-checks Data/VendorBuyPrices_v1.lua
against Wago ItemSparse BuyPrice/SellPrice (buy must match, sell must not be the source).
Usage: py tools/smoke_ui_preise_icon_2026_11_22.py [addon_root] [lupa_dir]
"""
import csv
import pathlib
import re
import sys

root = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else pathlib.Path(__file__).resolve().parents[1])
if len(sys.argv) > 2:
    sys.path.insert(0, sys.argv[2])
import lupa.lua51 as lupa_mod  # noqa: E402

tools = pathlib.Path(__file__).resolve().parent
fails = 0
checks = 0


def check(cond, msg):
    global fails, checks
    checks += 1
    if not cond:
        fails += 1
        print("FAIL " + msg)


files = []
for line in (root / "TOXIQLOOT.toc").read_text(encoding="utf-8").splitlines():
    s = line.strip()
    if s and not s.startswith("#"):
        files.append(s.replace("\\", "/"))

base = (tools / "smoke_nav3_repair_2026_11_22.lua").read_text(encoding="utf-8")
cut = base.index('log("loadErrors=" .. loadErr)')
prefix = base[:cut] + 'log("loadErrors=" .. loadErr)\n'

lua_checks = r'''
local fails, checks = 0, 0
local function check(cond, msg) checks = checks + 1 if not cond then fails = fails + 1 log("FAIL " .. msg) end end
check(loadErr == 0, "toc loads")
local sellCalls = 0
_G.GetSellPrice = function() sellCalls = sellCalls + 1 return 1 end
local function upv(fn, name)
  local i = 1
  while fn do
    local n, v = debug.getupvalue(fn, i)
    if not n then return nil end
    if n == name then return v end
    i = i + 1
  end
end
local UI = ns.UI

-- 1) quality filter gone
local d = ns:DefaultFilters()
check(d.quality == nil and d.slot == "ALL" and d.itype == "ALL", "defaults without quality")
local s = ns:SanitizeFilters({ quality = 1, slot = "ALL", itype = "ALL" })
check(s.quality == nil, "old saved quality key dropped")
check(not ns:FiltersActive({ quality = 2, slot = "ALL", itype = "ALL" }), "old quality key inactive")
check(ns:FiltersActive({ slot = "HEAD", itype = "ALL" }), "slot filter still active")
UI:Toggle()
local frame = UI.frame
check(frame and frame.filterQuality == nil, "frame.filterQuality removed")
check(frame and frame.filterReset ~= nil, "Zuruecksetzen kept")
check(UI.UpdateFilterLabel == nil, "UpdateFilterLabel removed")

-- 2) buy prices
local function plain(t) return t and (t:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) or nil end
local t85, t159 = ns:GetItemBuyPriceText(85), ns:GetItemBuyPriceText(159)
log("SAMPLE item 85 single=" .. tostring(plain(t85)) .. " | " .. tostring(plain(ns:GetItemBuyPriceTooltip(85))))
log("SAMPLE item 159 range=" .. tostring(plain(t159)) .. " | " .. tostring(plain(ns:GetItemBuyPriceTooltip(159))))
check(plain(t85) == "62k", "85 = 62 copper")
check(plain(t159) == "ab 23k", "159 range compact")
check(plain(ns:GetItemBuyPriceTooltip(159)):find("23k – 25k", 1, true), "159 range tooltip")
check(plain(ns:FormatCopper(125050)) == "12g 50s 50k", "copper format g/s/k")
check(ns:GetItemBuyPriceText(18832) == nil, "MC drop 18832 has no price")
local fv = ns:GetRecipeBuyPriceText(1213622)
log("SAMPLE recipe 1213622 fv=" .. tostring(plain(fv)))
check(plain(fv) == "240 Gunst", "recipe fv 240 Gunst")
local r2542 = ns:GetRecipeBuyPriceText(2542)
log("SAMPLE recipe 2542 (ri 2697)=" .. tostring(plain(r2542)))
check(plain(r2542) == "4s", "recipe 2542 via recipe item 2697 = 4s")
check(ns:GetRecipeBuyPriceText(2149) == nil, "trainer-only recipe without price")

local itemsAll, itemsPriced, spellsAll, spellsPriced, seenI, seenS = 0, 0, 0, 0, {}, {}
local dropNoPrice
for _, cat in ipairs(ns.CATEGORY_ORDER) do
  if cat ~= "favourites" and cat ~= "search" then
    for _, e in ipairs(ns:GetCategoryEntries(cat) or {}) do
      for _, r in ipairs(ns:CollectEntryItems(e, nil) or {}) do
        if r.spellId and not seenS[r.spellId] then
          seenS[r.spellId] = true spellsAll = spellsAll + 1
          if ns:GetRecipeBuyPriceText(r.spellId) then spellsPriced = spellsPriced + 1 end
        elseif r.itemId and not seenI[r.itemId] then
          seenI[r.itemId] = true itemsAll = itemsAll + 1
          if ns:GetItemBuyPriceText(r.itemId) then itemsPriced = itemsPriced + 1
          elseif not dropNoPrice and cat == "raids" then dropNoPrice = r.itemId end
        end
      end
    end
  end
end
log(string.format("COVERAGE itemRows unique=%d priced=%d without=%d | recipeSpells=%d priced=%d without=%d",
  itemsAll, itemsPriced, itemsAll - itemsPriced, spellsAll, spellsPriced, spellsAll - spellsPriced))
log("SAMPLE raid drop without price=" .. tostring(dropNoPrice))
check(itemsPriced > 0 and spellsPriced > 0, "coverage > 0")

-- UI rows: favourites (same painter as search/loot)
ns.db.favourites = { [159] = { t = 1 }, [18832] = { t = 1 } }
UI:SelectCategory("favourites")
local itemRows = upv(upv(UI.PaintItems, "paintItemsCore"), "itemRows")
local withP, withoutP = 0, 0
for _, row in ipairs(itemRows or {}) do
  if row._shown and row.itemId == 159 then
    check(row.buyPrice and row.buyPrice._shown and plain(row.buyPrice._text) == "ab 23k", "fav row 159 shows price")
    withP = withP + 1
  elseif row._shown and row.itemId == 18832 then
    check(not (row.buyPrice and row.buyPrice._shown), "fav row 18832 no price")
    withoutP = withoutP + 1
  end
end
check(withP == 1 and withoutP == 1, "both favourite rows painted")

-- recipe row with Gunst
local state = upv(UI.SelectEntry, "state")
local found = false
UI:SelectCategory("crafting")
for _, e in ipairs(ns:GetCategoryEntries("crafting")) do
  local rows = ns:CollectEntryItems(e, nil)
  for k, r in ipairs(rows) do
    if r.spellId == 1213622 then
      UI:SelectEntry(e.id) UI:SelectGroup(nil)
      for j, sr in ipairs(state.rows) do
        if sr.spellId == 1213622 then state.itemOff = j - 1 break end
      end
      UI:PaintItems()
      local row = itemRows[1]
      log("SAMPLE recipe row entry=" .. e.id .. " spell=" .. tostring(row.spellId) .. " price=" .. tostring(plain(row.buyPrice and row.buyPrice._text)))
      check(row.spellId == 1213622 and row.buyPrice and row.buyPrice._shown and plain(row.buyPrice._text) == "240 Gunst", "recipe row shows Gunst")
      found = true
      break
    end
  end
  if found then break end
end
check(found, "recipe 1213622 found in crafting")
check(pcall(function() UI:SetRightMode("groups") UI:SetRightMode("items") UI:RelayoutLists() end), "right mode switch without quality")
check(sellCalls == 0, "GetSellPrice never called")
log("checks=" .. checks .. " fails=" .. fails)
return table.concat(out, "\n")
'''

L = lupa_mod.LuaRuntime(unpack_returned_tuples=True)
fn = L.execute("return function(src, root, files) local f = assert(loadstring(src, '@smoke_ui')) return f(root, files) end")
res = fn(prefix + lua_checks, str(root).replace("\\", "/"), L.table_from(files))
lines = [ln for ln in str(res).splitlines() if not ln.startswith("PRINT")]
print("\n".join(lines))
m = re.search(r"checks=(\d+) fails=(\d+)", str(res))
check(m and m.group(2) == "0", "lua smoke has no fails")

# static checks
ui = (root / "UI/Main-nav3-dyn.lua").read_text(encoding="utf-8")
check("filterQuality" not in ui and "Alle Qualitäten" not in ui, "no quality button source")
for rel in ("UI/Main-nav3-dyn.lua", "Services/BuyPrice.lua", "Data/VendorBuyPrices_v1.lua", "Services/Filter.lua"):
    txt = (root / rel).read_text(encoding="utf-8")
    check(not re.search(r"GetSellPrice|sellPrice|SellPrice", txt), rel + " never uses sell price")
mm = (root / "Core/Minimap.lua").read_text(encoding="utf-8")
check('SetTexture("Interface\\\\AddOns\\\\TOXIQLOOT\\\\Media\\\\TOXIQLOOT_Icon")' in mm, "minimap texture path")
check("SetTexCoord(0, 1, 0, 1)" in mm and 'AddLine("TOXIQLOOT"' in mm, "minimap texcoord + tooltip")
for toc in ("TOXIQLOOT.toc", "TOXIQLOOT_Forever.toc"):
    tt = (root / toc).read_text(encoding="utf-8")
    check("## IconTexture: Interface\\AddOns\\TOXIQLOOT\\Media\\TOXIQLOOT_Icon" in tt, toc + " IconTexture")
tga = (root / "Media/TOXIQLOOT_Icon.tga").read_bytes()
w, h = tga[12] | tga[13] << 8, tga[14] | tga[15] << 8
print(f"ICON Media/TOXIQLOOT_Icon.tga type={tga[2]} bpp={tga[16]} size={w}x{h} bytes={len(tga)}")
check(tga[2] == 2 and tga[16] == 32 and (w, h) == (64, 64), "tga uncompressed 32bit 64x64")

# buy != sell: cross-check against Wago ItemSparse
lua = (root / "Data/VendorBuyPrices_v1.lua").read_text(encoding="utf-8")
prices = {}
for iid, body in re.findall(r"^P\[(\d+)\]=\{([^}]*)\}", lua, re.M):
    kv = dict(re.findall(r"(\w+)=(\d+)", body))
    c = kv.get("copper") or kv.get("copperMax")
    if c:
        prices[int(iid)] = int(c)
sparse = {}
with open(root / "tools/cache/wago/ItemSparse_1.60.1.70790.csv", encoding="utf-8", newline="") as fh:
    for row in csv.DictReader(fh):
        iid = int(row["ID"])
        if iid in prices:
            sparse[iid] = (int(row["BuyPrice"] or 0), int(row["SellPrice"] or 0))
eq_buy = sum(1 for i, (b, _) in sparse.items() if prices[i] == b)
eq_sell = sum(1 for i, (b, s) in sparse.items() if prices[i] == s and s != b)
print(f"BUYCHECK priced={len(prices)} inSparse={len(sparse)} equalsBuyPrice={eq_buy} equalsSellPrice(only)={eq_sell}")
for iid in (85, 159, 2697):
    if iid in sparse:
        print(f"BUYCHECK item {iid}: ours={prices[iid]} sparseBuy={sparse[iid][0]} sparseSell={sparse[iid][1]}")
check(eq_sell == 0, "no price equals client sell price only")
print(f"PY checks={checks} fails={fails}")
sys.exit(1 if fails else 0)
