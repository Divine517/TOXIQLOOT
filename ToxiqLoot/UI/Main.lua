local _, ns = ...
local T = ns.Theme

ns.UI = {}
local UI = ns.UI

local CATEGORIES = {
  { id = "dungeons" },
  { id = "raids" },
  { id = "crafting" },
  { id = "pvp" },
  { id = "reputation" },
  { id = "collections" },
}

local QUESTION = "Interface\\Icons\\INV_Misc_QuestionMark"
local QUALITY = {
  [0] = { 0.62, 0.62, 0.62 },
  [1] = { 1.00, 1.00, 1.00 },
  [2] = { 0.12, 1.00, 0.00 },
  [3] = { 0.00, 0.44, 0.87 },
  [4] = { 0.64, 0.21, 0.93 },
  [5] = { 1.00, 0.50, 0.00 },
  [6] = { 0.90, 0.80, 0.50 },
  [7] = { 0.00, 0.80, 1.00 },
}
local ROW_H = 40
local BOSS_ROW_H = 56
local frame
local tabs = {}
local pools = { entries = {}, groups = {}, items = {} }
local state = {
  category = "dungeons",
  entry = nil,
  group = nil,
  query = "",
  offE = 0,
  offG = 0,
  offI = 0,
}

local function themeName()
  if ns.db and ns.db.theme == "warm" then
    return "warm"
  end
  return "cool"
end

local function applyTheme()
  T.Apply(themeName())
end

local function asText(value)
  if value == nil then
    return ""
  end
  return tostring(value)
end

local function fold(value)
  local text = asText(value)
  text = text:gsub("%a", string.lower)
  text = text:gsub("\195\132", "a"):gsub("\195\164", "a")
  text = text:gsub("\195\150", "o"):gsub("\195\182", "o")
  text = text:gsub("\195\156", "u"):gsub("\195\188", "u")
  text = text:gsub("\195\159", "ss")
  return text
end

local function useGerman()
  return not (ns.db and ns.db.lang == "en")
end

local function localName(row)
  if useGerman() and type(row.nameDe) == "string" and row.nameDe ~= "" then
    return row.nameDe
  end
  if type(row.name) == "string" and row.name ~= "" then
    return row.name
  end
end

local TEXT = {
  de = {
    dungeons = "Instanzen", raids = "Schlachtz\195\188ge", crafting = "Berufe",
    pvp = "PvP", reputation = "Ruf", collections = "Sammlungen",
    item = "Gegenstand %s", spell = "Zauber %s", items = "%s Gegenst\195\164nde",
    hint = "Shift-Klick: Link in den Chat  Strg-Klick: anprobieren",
    rank = "Rang %s", skill = "Fertigkeit %s", level = "Stufe %s", from = "ab %s",
    trainer = "Lehrer", automatic = "Automatisch", questVendor = "Quest, H\195\164ndler",
    rare = "Selten", quest = "Quest", both = "Beide", alliance = "Allianz", horde = "Horde",
    weapons = "Waffen", armor = "R\195\188stung", other = "Sonstiges",
    reagents = "Reagenzien: %s", crafted = "Hergestellter Gegenstand", spellHead = "Zauber",
    materials = "Ben\195\182tigte Materialien", questOf = "Quest: %s",
    containedIn = "Enthalten in: %s", fishedIn = "Geangelt in: %s", stock = "Vorrat %s",
    source = "Herkunft", recipe = "Rezept", cost = "Preis",
    noLoot = "%s  -  keine Beute", emptyLoot = "Keine Beute", lockedLoot = "Noch gesperrt",
    search = "Gegenstand, Boss oder Rezept suchen...", places = "Orte",
    classMine = "Klasse", classAll = "Alle", fav = "Favoriten",
    copper = "k",
    chanceOf = "Chance: %s", repOf = "Ruf: %s", bossOf = "Boss: %s",
    themeCool = "K\195\188hl", themeWarm = "Warm",
  },
  en = {
    dungeons = "Dungeons", raids = "Raids", crafting = "Professions",
    pvp = "PvP", reputation = "Reputation", collections = "Collections",
    item = "Item %s", spell = "Spell %s", items = "%s items",
    hint = "Shift-click: link to chat  Ctrl-click: try on",
    rank = "Rank %s", skill = "Skill %s", level = "Level %s", from = "%s+",
    trainer = "Trainer", automatic = "Automatic", questVendor = "Quest, Vendor",
    rare = "Rare", quest = "Quest", both = "Both", alliance = "Alliance", horde = "Horde",
    weapons = "Weapons", armor = "Armor", other = "Other",
    reagents = "Reagents: %s", crafted = "Crafted item", spellHead = "Spell",
    materials = "Reagents", questOf = "Quest: %s",
    containedIn = "Contained in: %s", fishedIn = "Fished in: %s", stock = "Stock %s",
    source = "Source", recipe = "Recipe", cost = "Cost",
    noLoot = "%s  -  no loot", emptyLoot = "No loot", lockedLoot = "Locked",
    search = "Search item, boss or recipe...", places = "Places",
    classMine = "Class", classAll = "All", fav = "Favorites",
    copper = "c",
    chanceOf = "Chance: %s", repOf = "Rep: %s", bossOf = "Boss: %s",
    themeCool = "Cool", themeWarm = "Warm",
  },
}

local CLASS_ARMOR = {
  WARRIOR = { ["Stoff"] = true, ["Leder"] = true, ["Kette"] = true, ["Platte"] = true, ["Schild"] = true },
  PALADIN = { ["Stoff"] = true, ["Leder"] = true, ["Kette"] = true, ["Platte"] = true, ["Schild"] = true },
  HUNTER = { ["Stoff"] = true, ["Leder"] = true, ["Kette"] = true },
  ROGUE = { ["Stoff"] = true, ["Leder"] = true },
  PRIEST = { ["Stoff"] = true },
  SHAMAN = { ["Stoff"] = true, ["Leder"] = true, ["Kette"] = true, ["Schild"] = true },
  MAGE = { ["Stoff"] = true },
  WARLOCK = { ["Stoff"] = true },
  DRUID = { ["Stoff"] = true, ["Leder"] = true },
}
local CLASS_WEAPON = {
  WARRIOR = { ["Axt"] = true, ["Schwert"] = true, ["Streitkolben"] = true, ["Dolch"] = true, ["Stangenwaffe"] = true, ["Stab"] = true, ["Faustwaffe"] = true, ["Bogen"] = true, ["Armbrust"] = true, ["Schusswaffe"] = true, ["Wurfwaffe"] = true },
  PALADIN = { ["Axt"] = true, ["Schwert"] = true, ["Streitkolben"] = true, ["Stangenwaffe"] = true, ["Buchband"] = true },
  HUNTER = { ["Axt"] = true, ["Schwert"] = true, ["Dolch"] = true, ["Stangenwaffe"] = true, ["Stab"] = true, ["Faustwaffe"] = true, ["Bogen"] = true, ["Armbrust"] = true, ["Schusswaffe"] = true, ["Wurfwaffe"] = true },
  ROGUE = { ["Schwert"] = true, ["Streitkolben"] = true, ["Dolch"] = true, ["Faustwaffe"] = true, ["Bogen"] = true, ["Armbrust"] = true, ["Schusswaffe"] = true, ["Wurfwaffe"] = true },
  PRIEST = { ["Streitkolben"] = true, ["Dolch"] = true, ["Stab"] = true, ["Zauberstab"] = true },
  SHAMAN = { ["Axt"] = true, ["Streitkolben"] = true, ["Dolch"] = true, ["Stangenwaffe"] = true, ["Stab"] = true, ["Faustwaffe"] = true, ["Totem"] = true },
  MAGE = { ["Schwert"] = true, ["Dolch"] = true, ["Stab"] = true, ["Zauberstab"] = true },
  WARLOCK = { ["Schwert"] = true, ["Dolch"] = true, ["Stab"] = true, ["Zauberstab"] = true },
  DRUID = { ["Streitkolben"] = true, ["Dolch"] = true, ["Stangenwaffe"] = true, ["Stab"] = true, ["Faustwaffe"] = true, ["G\195\182tze"] = true },
}
local CLASS_SECTION = {
  Warrior = "WARRIOR", Paladin = "PALADIN", Hunter = "HUNTER", Rogue = "ROGUE",
  Priest = "PRIEST", Shaman = "SHAMAN", Mage = "MAGE", Warlock = "WARLOCK", Druid = "DRUID",
  WARRIOR = "WARRIOR", PALADIN = "PALADIN", HUNTER = "HUNTER", ROGUE = "ROGUE",
  PRIEST = "PRIEST", SHAMAN = "SHAMAN", MAGE = "MAGE", WARLOCK = "WARLOCK", DRUID = "DRUID",
}

local function playerClass()
  local _, classFile = UnitClass("player")
  return classFile
end

local function classFilterOn()
  return ns.db and ns.db.classFilter == "mine"
end

local function favOn()
  return ns.db and ns.db.favOnly == true
end

local function isFav(itemId)
  return ns.db and type(ns.db.fav) == "table" and ns.db.fav[itemId] == true
end

local function toggleFav(itemId)
  if type(itemId) ~= "number" or itemId <= 0 or not ns.db then
    return
  end
  if type(ns.db.fav) ~= "table" then
    ns.db.fav = {}
  end
  if ns.db.fav[itemId] then
    ns.db.fav[itemId] = nil
  else
    ns.db.fav[itemId] = true
  end
end

local function itemFitsClass(item, classFile)
  if not classFile then
    return true
  end
  if type(item.section) == "string" and CLASS_SECTION[item.section] then
    return CLASS_SECTION[item.section] == classFile
  end
  if type(item.class) == "string" and CLASS_SECTION[item.class] then
    return CLASS_SECTION[item.class] == classFile
  end
  local kind = item.type
  if type(kind) ~= "string" or kind == "" then
    return true
  end
  local armor = CLASS_ARMOR[classFile]
  local weapon = CLASS_WEAPON[classFile]
  if armor and armor[kind] then
    return true
  end
  if weapon and weapon[kind] then
    return true
  end
  if armor and weapon and not armor[kind] and not weapon[kind] then
    -- known gear type the class cannot use
    if kind == "Stoff" or kind == "Leder" or kind == "Kette" or kind == "Platte" or kind == "Schild"
        or kind == "Axt" or kind == "Schwert" or kind == "Streitkolben" or kind == "Dolch"
        or kind == "Stangenwaffe" or kind == "Stab" or kind == "Faustwaffe" or kind == "Bogen"
        or kind == "Armbrust" or kind == "Schusswaffe" or kind == "Wurfwaffe" or kind == "Zauberstab"
        or kind == "Buchband" or kind == "Totem" or kind == "G\195\182tze" or kind == "Relikt" then
      return false
    end
  end
  return true
end

local function passFilters(item)
  if favOn() then
    if type(item.itemId) ~= "number" or not isFav(item.itemId) then
      return false
    end
  end
  if classFilterOn() and not itemFitsClass(item, playerClass()) then
    return false
  end
  return true
end

local function tr(key, ...)
  local text = (useGerman() and TEXT.de or TEXT.en)[key] or key
  if select("#", ...) > 0 then
    return string.format(text, ...)
  end
  return text
end

local SLOT_EN = {
  ["Kopf"] = "Head", ["Hals"] = "Neck", ["Schulter"] = "Shoulder", ["R\195\188cken"] = "Back",
  ["Brust"] = "Chest", ["Handgelenke"] = "Wrist", ["H\195\164nde"] = "Hands", ["Taille"] = "Waist",
  ["Beine"] = "Legs", ["F\195\188\195\159e"] = "Feet", ["Finger"] = "Finger", ["Schmuck"] = "Trinket",
  ["Zweih\195\164ndig"] = "Two-Hand", ["Waffenhand"] = "Main Hand", ["Einh\195\164ndig"] = "One-Hand",
  ["Schildhand"] = "Off Hand", ["In Schildhand gef\195\188hrt"] = "Held In Off-hand",
  ["Distanz"] = "Ranged", ["Wurfwaffe"] = "Thrown", ["Relikt"] = "Relic",
}
local TYPE_EN = {
  ["Stoff"] = "Cloth", ["Leder"] = "Leather", ["Kette"] = "Mail", ["Platte"] = "Plate",
  ["Axt"] = "Axe", ["Bogen"] = "Bow", ["Buchband"] = "Libram", ["Dolch"] = "Dagger",
  ["Faustwaffe"] = "Fist Weapon", ["Schild"] = "Shield", ["Schwert"] = "Sword", ["Stab"] = "Staff",
  ["Stangenwaffe"] = "Polearm", ["Streitkolben"] = "Mace", ["Totem"] = "Totem",
  ["Wurfwaffe"] = "Thrown", ["Zauberstab"] = "Wand",
}
local STANDING_DE = {
  Neutral = "Neutral",
  Friendly = "Freundlich",
  Honored = "Wohlwollend",
  Revered = "Respektvoll",
  Exalted = "Ehrf\195\188rchtig",
}
local STANDING_EN = {}
for en, de in pairs(STANDING_DE) do
  STANDING_EN[de] = en
end
local STANDING_RANK = {
  Neutral = 1,
  Friendly = 2,
  Honored = 3,
  Revered = 4,
  Exalted = 5,
  Freundlich = 2,
  Wohlwollend = 3,
  Respektvoll = 4,
  ["Ehrf\195\188rchtig"] = 5,
}
local SIDES = { Alliance = "alliance", Horde = "horde", Both = "both" }
local SOURCES = {
  Trainer = "trainer", Automatisch = "automatic", ["Quest, Vendor"] = "questVendor",
}

local function slotText(word, map)
  if useGerman() then
    return word
  end
  return map[word] or word
end

local function standingText(word)
  if useGerman() then
    return STANDING_DE[word] or word
  end
  return STANDING_EN[word] or word
end

local function sideText(word)
  return SIDES[word] and tr(SIDES[word]) or word
end

local function classText(word)
  local token = string.upper(word)
  if useGerman() then
    local names = LOCALIZED_CLASS_NAMES_MALE
    if type(GetLocale) == "function" and GetLocale() == "deDE" and type(names) == "table" and names[token] then
      return names[token]
    end
    return word
  end
  if word == token then
    return word:sub(1, 1) .. word:sub(2):lower()
  end
  return word
end

local function sourceWord(word)
  if SOURCES[word] then
    return tr(SOURCES[word])
  end
  if word == "Engineering" and useGerman() then
    return "Ingenieurskunst"
  end
  return word
end

local function iconRow(itemId)
  if type(ns.icons) ~= "table" or type(itemId) ~= "number" then
    return nil
  end
  local row = ns.icons[itemId]
  if type(row) == "table" then
    return row
  end
end

local function spellRow(spellId)
  if type(ns.spellIcons) ~= "table" or type(spellId) ~= "number" then
    return nil
  end
  local row = ns.spellIcons[spellId]
  if type(row) == "table" then
    return row
  end
end

local function germanName(itemId)
  if not useGerman() then
    return nil
  end
  local row = iconRow(itemId)
  if row and type(row.name) == "string" and row.name ~= "" then
    return row.name
  end
end

local function itemTitle(item)
  if type(item.itemId) == "number" and item.itemId > 0 then
    local name = germanName(item.itemId)
    if name then
      return name
    end
  elseif useGerman() then
    local row = spellRow(item.spell)
    if row and type(row.name) == "string" and row.name ~= "" then
      return row.name
    end
  end
  if type(item.sourceName) == "string" and item.sourceName ~= "" then
    if not useGerman() then
      return (item.sourceName:gsub("^%[(.*)%]$", "%1"))
    end
    return item.sourceName
  end
  return tr("item", asText(item.itemId))
end

local function itemIcon(itemId)
  local row = iconRow(itemId)
  if row and type(row.icon) == "string" and row.icon ~= "" then
    return "Interface\\Icons\\" .. row.icon
  end
  return QUESTION
end

local function rowIcon(item)
  if type(item.itemId) == "number" and item.itemId > 0 then
    return itemIcon(item.itemId)
  end
  local row = spellRow(item.spell)
  if row and type(row.icon) == "string" and row.icon ~= "" then
    return "Interface\\Icons\\" .. row.icon
  end
  return QUESTION
end

local function iconTag(itemId)
  return "|T" .. itemIcon(itemId) .. ":14:14|t "
end

local function itemColor(itemId)
  local row = iconRow(itemId)
  if row and QUALITY[row.quality] then
    return QUALITY[row.quality]
  end
  return T.TEXT
end

local function isCached(itemId)
  if type(C_Item) ~= "table" or type(C_Item.IsItemDataCachedByID) ~= "function" or type(itemId) ~= "number" then
    return false
  end
  return C_Item.IsItemDataCachedByID(itemId) and true or false
end

local function cachedLink(itemId)
  if not isCached(itemId) then
    return nil
  end
  local getInfo = (type(C_Item) == "table" and C_Item.GetItemInfo) or GetItemInfo
  if type(getInfo) ~= "function" then
    return nil
  end
  local _, link = getInfo(itemId)
  if type(link) == "string" and link ~= "" then
    return link
  end
end

local function insertLink(link)
  if type(ChatEdit_InsertLink) == "function" and ChatEdit_InsertLink(link) then
    return
  end
  if type(ChatFrame_OpenChat) == "function" then
    ChatFrame_OpenChat(link)
  end
end

local function dressUp(link)
  if type(DressUpItemLink) == "function" then
    DressUpItemLink(link)
  end
end

local linkWaitId
local linkWaitAction
local linkFrame

local function withLink(itemId, action)
  if type(itemId) ~= "number" or itemId <= 0 then
    return
  end
  local link = cachedLink(itemId)
  if link then
    action(link)
    return
  end
  if type(C_Item) ~= "table" or type(C_Item.RequestLoadItemDataByID) ~= "function" then
    return
  end
  if not linkFrame then
    linkFrame = CreateFrame("Frame")
    linkFrame:RegisterEvent("ITEM_DATA_LOAD_RESULT")
    linkFrame:SetScript("OnEvent", function(_, _, loadedId, success)
      if type(loadedId) ~= "number" or loadedId ~= linkWaitId then
        return
      end
      local act = linkWaitAction
      linkWaitId = nil
      linkWaitAction = nil
      if not success or not act then
        return
      end
      local function finish()
        local ready = cachedLink(loadedId)
        if ready then
          act(ready)
        end
      end
      if C_Timer and C_Timer.After then
        C_Timer.After(0, finish)
      else
        finish()
      end
    end)
  end
  linkWaitId = itemId
  linkWaitAction = action
  C_Item.RequestLoadItemDataByID(itemId)
end

local function clickItem(itemId)
  if IsShiftKeyDown() then
    withLink(itemId, insertLink)
    return true
  end
  if IsControlKeyDown() then
    withLink(itemId, dressUp)
    return true
  end
  return false
end

local knownNames

local function knownName(itemId)
  if type(itemId) ~= "number" then
    return nil
  end
  local german = germanName(itemId)
  if german then
    return german
  end
  if not knownNames then
    knownNames = {}
    for _, entry in ipairs(ns.rows) do
      for _, group in ipairs(entry.groups or {}) do
        for _, item in ipairs(group.items or {}) do
          if type(item.itemId) == "number" and type(item.sourceName) == "string" and item.sourceName ~= "" and not knownNames[item.itemId] then
            knownNames[item.itemId] = item.sourceName
          end
        end
      end
    end
  end
  local name = knownNames[itemId]
  if name and not useGerman() then
    name = name:gsub("^%[(.*)%]$", "%1")
  end
  return name
end

local function labeledItem(itemId, count)
  local name = knownName(itemId) or tr("item", asText(itemId))
  if type(count) == "number" then
    return count .. "  " .. name
  end
  return name
end

local function money(copper)
  copper = math.floor(copper)
  local gold = math.floor(copper / 10000)
  local silver = math.floor((copper % 10000) / 100)
  local rest = copper % 100
  if gold > 0 then
    return gold .. "g " .. silver .. "s"
  end
  if silver > 0 then
    return silver .. "s " .. rest .. tr("copper")
  end
  return rest .. tr("copper")
end

local function itemSub(item, group)
  local bits = {}
  if type(item.slot) == "string" and item.slot ~= "" then
    if type(item.type) == "string" and item.type ~= "" then
      bits[#bits + 1] = slotText(item.slot, SLOT_EN) .. ", " .. slotText(item.type, TYPE_EN)
    else
      bits[#bits + 1] = slotText(item.slot, SLOT_EN)
    end
  end
  if group and favOn() then
    local boss = groupTitle(group)
    if boss ~= "" then
      bits[#bits + 1] = tr("bossOf", boss)
    end
  end
  if type(item.chance) == "number" then
    local pct = item.chance
    if pct <= 1 then
      pct = pct * 100
    end
    bits[#bits + 1] = tr("chanceOf", string.format("%.1f%%", pct))
  end
  if type(item.standing) == "string" and item.standing ~= "" then
    bits[#bits + 1] = tr("repOf", standingText(item.standing))
  end
  if type(item.side) == "string" and item.side ~= "" then
    bits[#bits + 1] = sideText(item.side)
  end
  if type(item.rank) == "number" then
    bits[#bits + 1] = tr("rank", item.rank)
  end
  if type(item.section) == "string" and item.section ~= "" then
    bits[#bits + 1] = classText(item.section)
  end
  if type(item.skill) == "number" then
    bits[#bits + 1] = tr("skill", item.skill)
  elseif type(item.yellow) == "number" then
    bits[#bits + 1] = tr("skill", item.yellow)
  end
  if type(item.source) == "string" and item.source ~= "" then
    bits[#bits + 1] = sourceWord(item.source)
  end
  if type(item.costs) == "table" then
    for _, cost in ipairs(item.costs) do
      if type(cost) == "table" then
        if type(cost.copper) == "number" then
          bits[#bits + 1] = money(cost.copper)
        elseif type(cost.amount) == "number" and type(cost.name) == "string" then
          bits[#bits + 1] = cost.amount .. " " .. cost.name
        elseif type(cost.amount) == "number" and type(cost.item) == "number" then
          bits[#bits + 1] = cost.amount .. "x " .. cost.item
        end
      end
    end
  end
  return table.concat(bits, "  \194\183  ")
end

local function groupTitle(group)
  return localName(group) or asText(group.id)
end

local function groupLocked(group)
  return group and group.locked == true
end

local function groupEmpty(group)
  return group and #(group.items or {}) == 0
end

local portraitModel
local displayCache = {}

local function groupNpcId(group)
  if type(group.npc) == "number" and group.npc > 0 then
    return group.npc
  end
  if group.kind ~= "boss" then
    return
  end
  local id = tonumber(group.id)
  if type(id) == "number" and id > 0 then
    return id
  end
end

local function rememberDisplayId(npcId, displayId)
  if type(npcId) ~= "number" or type(displayId) ~= "number" or displayId <= 0 then
    return
  end
  displayCache[npcId] = displayId
  if ns.db then
    if type(ns.db.displayIds) ~= "table" then
      ns.db.displayIds = {}
    end
    ns.db.displayIds[npcId] = displayId
  end
end

-- Alte Cache-Eintraege koennen vom geteilten PlayerModel falsch gewesen sein.
local function purgePortraitCache()
  if not ns.db or ns.db.portraitCache == 3 then
    return
  end
  ns.db.displayIds = {}
  ns.db.portraitCache = 3
  wipe(displayCache)
end

local portraitQueue = {}
local portraitQueued = {}
local portraitBusy = false
local portraitPump

local function ensurePortraitModel()
  if portraitModel then
    return true
  end
  if type(CreateFrame) ~= "function" then
    return false
  end
  portraitModel = CreateFrame("PlayerModel")
  portraitModel:SetSize(1, 1)
  portraitModel:Hide()
  return type(portraitModel.SetCreature) == "function" and type(portraitModel.GetDisplayInfo) == "function"
end

local function portraitRefresh()
  if UI and UI.Refresh and frame and frame:IsShown() then
    UI:Refresh()
  end
end

local function pumpPortraitQueue()
  if portraitBusy then
    return
  end
  local npcId = table.remove(portraitQueue, 1)
  if not npcId then
    return
  end
  portraitQueued[npcId] = nil
  if displayCache[npcId] then
    pumpPortraitQueue()
    return
  end
  if ns.db and type(ns.db.displayIds) == "table" and type(ns.db.displayIds[npcId]) == "number" then
    displayCache[npcId] = ns.db.displayIds[npcId]
    portraitRefresh()
    pumpPortraitQueue()
    return
  end
  if not ensurePortraitModel() then
    pumpPortraitQueue()
    return
  end
  portraitBusy = true
  if type(portraitModel.ClearModel) == "function" then
    pcall(portraitModel.ClearModel, portraitModel)
  end
  local ok = pcall(portraitModel.SetCreature, portraitModel, npcId)
  if not ok then
    portraitBusy = false
    pumpPortraitQueue()
    return
  end
  if not portraitPump then
    portraitPump = CreateFrame("Frame")
  end
  portraitPump.t = 0
  portraitPump.npcId = npcId
  portraitPump:SetScript("OnUpdate", function(self, elapsed)
    self.t = self.t + elapsed
    -- SetCreature liefert die DisplayID oft erst einen Frame spaeter.
    if self.t < 0.08 then
      return
    end
    self:SetScript("OnUpdate", nil)
    local id = self.npcId
    local displayId = portraitModel:GetDisplayInfo()
    if type(displayId) == "number" and displayId > 0 then
      rememberDisplayId(id, displayId)
      portraitRefresh()
    end
    portraitBusy = false
    pumpPortraitQueue()
  end)
end

local function queuePortrait(npcId)
  if type(npcId) ~= "number" or npcId <= 0 or portraitQueued[npcId] then
    return
  end
  if displayCache[npcId] then
    return
  end
  if ns.db and type(ns.db.displayIds) == "table" and type(ns.db.displayIds[npcId]) == "number" then
    displayCache[npcId] = ns.db.displayIds[npcId]
    return
  end
  portraitQueued[npcId] = true
  portraitQueue[#portraitQueue + 1] = npcId
  pumpPortraitQueue()
end

local function resolveDisplayId(npcId)
  if type(npcId) ~= "number" or npcId <= 0 then
    return
  end
  purgePortraitCache()
  if displayCache[npcId] then
    return displayCache[npcId]
  end
  if ns.db and type(ns.db.displayIds) == "table" and type(ns.db.displayIds[npcId]) == "number" then
    displayCache[npcId] = ns.db.displayIds[npcId]
    return displayCache[npcId]
  end
  queuePortrait(npcId)
end

local function askPortraitAgain(npcId)
  queuePortrait(npcId)
end

local function setRowTexture(texture, path)
  -- Portrait-API klebt auf gepoolten Zeilen: Flat-Tex erzwingen, dann Zielpfad.
  texture:SetTexCoord(0, 1, 0, 1)
  pcall(texture.SetTexture, texture, "Interface\\Buttons\\WHITE8x8")
  pcall(texture.SetTexture, texture, QUESTION)
  local ok = pcall(texture.SetTexture, texture, path or QUESTION)
  if not ok then
    pcall(texture.SetTexture, texture, QUESTION)
  end
  texture:SetTexCoord(0, 1, 0, 1)
end

-- Boss: Target-Portrait (DisplayID). Trash/Rezepte/Sets: Raid-Icon. Nie Beute-Icon.
local function paintGroupFace(texture, group, entry)
  if type(group.icon) == "string" and group.icon ~= "" then
    setRowTexture(texture, group.icon)
    return
  end
  -- Trash / Rezepte / Sets: Raid-Icon, kein Boss-Portrait.
  if group.kind ~= "boss" then
    if entry and type(entry.icon) == "string" and entry.icon ~= "" then
      setRowTexture(texture, entry.icon)
      return
    end
    setRowTexture(texture, QUESTION)
    return
  end
  if groupLocked(group) then
    setRowTexture(texture, "Interface\\Buttons\\LockButton-Locked-Up")
    return
  end
  if groupEmpty(group) then
    setRowTexture(texture, "Interface\\TargetingFrame\\UI-TargetingFrame-Skull")
    return
  end
  local displayId = group.displayId
  local npcId = groupNpcId(group)
  if type(displayId) ~= "number" or displayId <= 0 then
    displayId = resolveDisplayId(npcId)
  end
  if type(displayId) == "number" and displayId > 0 and type(SetPortraitTextureFromCreatureDisplayID) == "function" then
    pcall(texture.SetTexture, texture, QUESTION)
    local ok = pcall(SetPortraitTextureFromCreatureDisplayID, texture, displayId)
    if ok then
      texture:SetTexCoord(0.06, 0.94, 0.06, 0.94)
      return
    end
  elseif npcId then
    askPortraitAgain(npcId)
  end
  -- Nicht aufs Raid-Icon fallen: sonst sehen mehrere Bosse gleich aus.
  setRowTexture(texture, "Interface\\TargetingFrame\\UI-TargetingFrame-Skull")
end

local function groupSub(group)
  if groupLocked(group) then
    return tr("lockedLoot")
  end
  if groupEmpty(group) then
    return tr("emptyLoot")
  end
  local bits = {}
  bits[#bits + 1] = tr("items", #(group.items or {}))
  if group.rare then
    bits[#bits + 1] = tr("rare")
  end
  if group.kind == "quest" then
    bits[#bits + 1] = tr("quest")
  end
  if type(group.level) == "number" then
    bits[#bits + 1] = tr("level", group.level)
  end
  if type(group.requiredLevel) == "number" then
    bits[#bits + 1] = tr("from", group.requiredLevel)
  end
  if type(group.side) == "string" and group.side ~= "" then
    bits[#bits + 1] = sideText(group.side)
  end
  if type(group.class) == "string" and group.class ~= "" then
    bits[#bits + 1] = classText(group.class)
  end
  return table.concat(bits, "  ")
end

local function entryTitle(entry)
  return localName(entry) or asText(entry.id)
end

local function entrySub(entry)
  if type(entry.levelMin) == "number" and type(entry.levelMax) == "number" then
    return entry.levelMin .. "-" .. entry.levelMax
  end
  if type(entry.levelMin) == "number" then
    return tr("from", entry.levelMin)
  end
  if type(entry.info) == "string" and entry.info ~= "" then
    return sideText(entry.info)
  end
  local items = 0
  for _, group in ipairs(entry.groups or {}) do
    items = items + #(group.items or {})
  end
  return tr("items", items)
end

local function itemBlob(item, group, entry)
  local de = item.itemId and item.itemId > 0 and iconRow(item.itemId) or spellRow(item.spell)
  return fold(asText(de and de.name) .. " " .. asText(item.sourceName) .. " " .. asText(item.itemId) .. " " .. asText(item.source) .. " " .. asText(item.standing) .. " " .. asText(group.name) .. " " .. asText(group.nameDe) .. " " .. asText(entry.name) .. " " .. asText(entry.nameDe))
end

local function queryHitsItem(item, group, entry, query)
  if query == "" then
    return true
  end
  return itemBlob(item, group, entry):find(query, 1, true) ~= nil
end

local function queryHitsGroup(group, entry, query)
  if query == "" then
    return true
  end
  if fold(asText(group.name) .. " " .. asText(group.nameDe) .. " " .. asText(group.setName) .. " " .. asText(group.npc)):find(query, 1, true) then
    return true
  end
  for _, item in ipairs(group.items or {}) do
    if queryHitsItem(item, group, entry, query) then
      return true
    end
  end
end

local function queryHitsEntry(entry, query)
  if query == "" then
    return true
  end
  if fold(asText(entry.name) .. " " .. asText(entry.nameDe)):find(query, 1, true) then
    return true
  end
  for _, group in ipairs(entry.groups or {}) do
    if queryHitsGroup(group, entry, query) then
      return true
    end
  end
end

local function categoryEntries()
  local list = {}
  local query = fold(state.query)
  for _, entry in ipairs(ns.rows) do
    if entry.category == state.category and queryHitsEntry(entry, query) then
      list[#list + 1] = entry
    end
  end
  table.sort(list, function(a, b)
    local aLevel = type(a.levelMin) == "number" and a.levelMin or 10000
    local bLevel = type(b.levelMin) == "number" and b.levelMin or 10000
    if aLevel ~= bLevel then
      return aLevel < bLevel
    end
    return fold(entryTitle(a)) < fold(entryTitle(b))
  end)
  return list
end

local function selectedEntry(list)
  for _, entry in ipairs(list) do
    if entry.id == state.entry then
      return entry
    end
  end
  return list[1]
end

local function groupKindRank(group)
  local kind = group.kind
  if kind == "boss" then
    return 1
  end
  if kind == "list" or group.id == "trash" then
    return 3
  end
  if kind == "quest" or (type(group.id) == "string" and group.id:find("^quest", 1, true) == 1) then
    return 4
  end
  return 2
end

local function visibleGroups(entry)
  local list = {}
  if not entry then
    return list
  end
  local query = fold(state.query)
  local entryMatch = query ~= "" and fold(entryTitle(entry)):find(query, 1, true) ~= nil
  for _, group in ipairs(entry.groups or {}) do
    if query == "" or entryMatch or queryHitsGroup(group, entry, query) then
      list[#list + 1] = group
    end
  end
  table.sort(list, function(a, b)
    -- Ruf / PvP: Neutral -> Exalted before numeric order
    if entry.category == "reputation" or entry.category == "pvp" then
      local ar = STANDING_RANK[a.name] or STANDING_RANK[a.nameDe]
      local br = STANDING_RANK[b.name] or STANDING_RANK[b.nameDe]
      if ar and br and ar ~= br then
        return ar < br
      end
      if ar and not br then
        return true
      end
      if br and not ar then
        return false
      end
    end
    local ao = type(a.order) == "number" and a.order or 100000
    local bo = type(b.order) == "number" and b.order or 100000
    if ao ~= bo then
      return ao < bo
    end
    local ak = groupKindRank(a)
    local bk = groupKindRank(b)
    if ak ~= bk then
      return ak < bk
    end
    return fold(groupTitle(a)) < fold(groupTitle(b))
  end)
  return list
end

local function selectedGroup(list)
  for _, group in ipairs(list) do
    if group.id == state.group then
      return group
    end
  end
  return list[1]
end

local WEAPON_SLOTS = {
  ["Zweih\195\164ndig"] = 1, ["Waffenhand"] = 2, ["Einh\195\164ndig"] = 3, ["Schildhand"] = 4,
  ["In Schildhand gef\195\188hrt"] = 5, ["Distanz"] = 6, ["Wurfwaffe"] = 7, ["Relikt"] = 8,
}
local ARMOR_SLOTS = {
  ["Kopf"] = 1, ["Hals"] = 2, ["Schulter"] = 3, ["R\195\188cken"] = 4, ["Brust"] = 5, ["Handgelenke"] = 6,
  ["H\195\164nde"] = 7, ["Taille"] = 8, ["Beine"] = 9, ["F\195\188\195\159e"] = 10, ["Finger"] = 11, ["Schmuck"] = 12,
}
local SECTIONS = { "weapons", "armor", "other" }

local function gearSection(item)
  if WEAPON_SLOTS[item.slot] then
    return 1, WEAPON_SLOTS[item.slot]
  end
  if ARMOR_SLOTS[item.slot] then
    return 2, ARMOR_SLOTS[item.slot]
  end
  return 3, 0
end

local function gearSections(items)
  local buckets = { {}, {}, {} }
  for index, item in ipairs(items) do
    local section, order = gearSection(item)
    local bucket = buckets[section]
    bucket[#bucket + 1] = { item = item, order = order, index = index }
  end
  local list = {}
  for section, bucket in ipairs(buckets) do
    if #bucket > 0 then
      table.sort(bucket, function(a, b)
        if a.order ~= b.order then
          return a.order < b.order
        end
        return a.index < b.index
      end)
      list[#list + 1] = { header = tr(SECTIONS[section]) }
      for _, row in ipairs(bucket) do
        list[#list + 1] = row.item
      end
    end
  end
  return list
end

local function craftSkill(item)
  -- Same number the row shows: learn skill, otherwise the yellow band.
  if type(item.skill) == "number" then
    return item.skill
  end
  if type(item.yellow) == "number" then
    return item.yellow
  end
  if type(item.minSkill) == "number" then
    return item.minSkill
  end
  return 0
end

local function sortByCraftSkill(items)
  local rows = {}
  for index, item in ipairs(items) do
    rows[#rows + 1] = { item = item, skill = craftSkill(item), index = index }
  end
  table.sort(rows, function(a, b)
    if a.skill ~= b.skill then
      return a.skill < b.skill
    end
    return a.index < b.index
  end)
  local list = {}
  for _, row in ipairs(rows) do
    list[#list + 1] = row.item
  end
  return list
end

local function collectFavItems(query)
  local list = {}
  for _, entry in ipairs(ns.rows) do
    for _, group in ipairs(entry.groups or {}) do
      for _, item in ipairs(group.items or {}) do
        if type(item.itemId) == "number" and isFav(item.itemId) and passFilters(item) then
          if query == "" or queryHitsItem(item, group, entry, query) then
            -- Soft link for detail line only; catalog rows stay unchanged.
            item._favGroup = group
            list[#list + 1] = item
          end
        end
      end
    end
  end
  return list
end

local function visibleItems(entry, group)
  local list = {}
  local query = fold(state.query)
  if favOn() then
    return collectFavItems(query)
  end
  if not entry or not group then
    return list
  end
  local broad = query == "" or fold(entryTitle(entry) .. " " .. groupTitle(group) .. " " .. asText(group.npc)):find(query, 1, true) ~= nil
  for _, item in ipairs(group.items or {}) do
    if (broad or queryHitsItem(item, group, entry, query)) and passFilters(item) then
      list[#list + 1] = item
    end
  end
  if entry.category == "raids" then
    local rows = gearSections(list)
    if type(group.setName) == "string" and group.setName ~= "" and #rows > 0 then
      local out = { { header = group.setName } }
      for _, row in ipairs(rows) do
        out[#out + 1] = row
      end
      return out
    end
    return rows
  end
  if entry.category == "crafting" then
    return sortByCraftSkill(list)
  end
  return list
end

local function paintIcon(texture, icon)
  local ok = pcall(texture.SetTexture, texture, icon or QUESTION)
  if not ok then
    pcall(texture.SetTexture, texture, QUESTION)
  end
end

-- Instanzen/Schlachtzuege: nur Namen links und in der Gruppenliste. Items behalten Icons.
local function categoryShowsNavIcons()
  local cat = state.category
  return cat ~= "dungeons" and cat ~= "raids"
end

local function setRowIconShown(row, shown, iconSize, textLeft)
  iconSize = iconSize or 24
  textLeft = textLeft or (shown and 36 or 8)
  row.icon:SetSize(iconSize, iconSize)
  if shown then
    row.icon:Show()
  else
    row.icon:SetTexture(nil)
    row.icon:Hide()
  end
  row.name:ClearAllPoints()
  row.name:SetPoint("TOPLEFT", textLeft, -4)
  row.name:SetPoint("RIGHT", row.star, "LEFT", -4, 0)
  row.sub:ClearAllPoints()
  row.sub:SetPoint("BOTTOMLEFT", textLeft, 4)
  row.sub:SetPoint("RIGHT", row.star, "LEFT", -4, 0)
end

local function showTip(owner, item)
  if not GameTooltip or not item then
    return
  end
  GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
  local link = cachedLink(item.itemId)
  if not (link and pcall(GameTooltip.SetHyperlink, GameTooltip, link)) then
    GameTooltip:ClearLines()
    local color = itemColor(item.itemId)
    GameTooltip:AddLine(itemTitle(item), color[1], color[2], color[3])
    if type(item.itemId) == "number" and item.itemId > 0 then
      GameTooltip:AddLine(tr("item", item.itemId), 0.8, 0.8, 0.8)
    elseif type(item.spell) == "number" then
      GameTooltip:AddLine(tr("spell", item.spell), 0.8, 0.8, 0.8)
    end
  end
  local sub = itemSub(item, item._favGroup)
  if sub ~= "" then
    GameTooltip:AddLine(sub, 0.75, 0.78, 0.82, true)
  end
  if type(item.reagents) == "table" and #item.reagents > 0 then
    local parts = {}
    for _, reagent in ipairs(item.reagents) do
      if type(reagent) == "table" and type(reagent.itemId) == "number" then
        local label = labeledItem(reagent.itemId)
        if type(reagent.count) == "number" then
          parts[#parts + 1] = reagent.count .. " " .. label
        else
          parts[#parts + 1] = label
        end
      end
    end
    if #parts > 0 then
      GameTooltip:AddLine(tr("reagents", table.concat(parts, ", ")), 0.8, 0.8, 0.8, true)
    end
  end
  GameTooltip:AddLine(tr("hint"), T.DIM[1], T.DIM[2], T.DIM[3])
  GameTooltip:Show()
end

local function showLinkTip(owner, itemId)
  if not GameTooltip or type(itemId) ~= "number" then
    return
  end
  GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
  local link = cachedLink(itemId)
  if not (link and pcall(GameTooltip.SetHyperlink, GameTooltip, link)) then
    GameTooltip:ClearLines()
    local color = itemColor(itemId)
    GameTooltip:AddLine(labeledItem(itemId), color[1], color[2], color[3])
    GameTooltip:AddLine(tr("item", itemId), 0.8, 0.8, 0.8)
  end
  GameTooltip:AddLine(tr("hint"), T.DIM[1], T.DIM[2], T.DIM[3])
  GameTooltip:Show()
end

local function ensureRow(pool, parent, index)
  local row = pool[index]
  if row then
    return row
  end
  row = CreateFrame("Button", nil, parent, "BackdropTemplate")
  row:SetHeight(ROW_H - 4)
  row:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8" })
  row:SetBackdropColor(0, 0, 0, 0)
  row.icon = row:CreateTexture(nil, "ARTWORK")
  row.icon:SetSize(24, 24)
  row.icon:SetPoint("LEFT", 8, 0)
  row.star = CreateFrame("Button", nil, row)
  row.star:SetSize(18, 18)
  row.star:SetPoint("RIGHT", -4, 0)
  row.star:SetNormalFontObject(GameFontHighlightSmall)
  row.star:SetText("|cff666666*|r")
  row.star:Hide()
  row.name = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  row.name:SetPoint("TOPLEFT", 36, -4)
  row.name:SetPoint("RIGHT", row.star, "LEFT", -4, 0)
  row.name:SetJustifyH("LEFT")
  row.name:SetWordWrap(false)
  row.sub = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  row.sub:SetPoint("BOTTOMLEFT", 36, 4)
  row.sub:SetPoint("RIGHT", row.star, "LEFT", -4, 0)
  row.sub:SetJustifyH("LEFT")
  row.sub:SetWordWrap(false)
  row:SetScript("OnEnter", function(self)
    self:SetBackdropColor(T.HOVER[1], T.HOVER[2], T.HOVER[3], T.HOVER[4])
    if self.item then
      showTip(self, self.item)
    end
  end)
  row:SetScript("OnLeave", function(self)
    if self.selected then
      self:SetBackdropColor(T.SELECTED[1], T.SELECTED[2], T.SELECTED[3], T.SELECTED[4] or 0.14)
    else
      self:SetBackdropColor(0, 0, 0, 0)
    end
    GameTooltip:Hide()
  end)
  pool[index] = row
  return row
end

local function slotsFor(box, rowH)
  rowH = rowH or ROW_H
  local height = box:GetHeight() - 32
  if height < rowH then
    return 1
  end
  return math.floor(height / rowH)
end

local function fill(pool, box, rows, offset, selectedId, bind, rowH)
  rowH = rowH or ROW_H
  local slots = slotsFor(box, rowH)
  local maxOff = math.max(0, #rows - slots)
  if offset > maxOff then
    offset = maxOff
  end
  if offset < 0 then
    offset = 0
  end
  for index = 1, math.max(#pool, slots) do
    local row = ensureRow(pool, box, index)
    local data = rows[offset + index]
    row:ClearAllPoints()
    if index <= slots and data then
      row:SetHeight(rowH - 4)
      row:SetPoint("TOPLEFT", 4, -28 - (index - 1) * rowH)
      row:SetPoint("TOPRIGHT", -8, -28 - (index - 1) * rowH)
      bind(row, data, selectedId)
      row:Show()
    else
      row.item = nil
      row.selected = false
      row:Hide()
    end
  end
  return offset
end

local function bossCardMode()
  return state.category == "dungeons" or state.category == "raids"
end

local function repaintChrome()
  if not frame then
    return
  end
  applyTheme()
  T.Paint(frame, T.WINDOW, 0.97)
  if frame.entries then
    T.Paint(frame.entries, T.TRACK, 0.95)
    T.Color(frame.entryTitle, T.TITLE)
  end
  if frame.groups then
    T.Paint(frame.groups, T.TRACK, 0.9)
    T.Color(frame.groupTitle, T.TITLE)
  end
  if frame.items then
    T.Paint(frame.items, T.CARD, 0.92)
    T.Color(frame.itemTitle, T.TITLE)
  end
  if frame.search then
    T.Paint(frame.search, T.SURFACE, 1)
  end
  if frame.classBtn then
    T.Paint(frame.classBtn, T.SURFACE, 1)
  end
  if frame.favBtn then
    T.Paint(frame.favBtn, T.SURFACE, 1)
  end
  if frame.langBtn then
    T.Paint(frame.langBtn, T.SURFACE, 1)
  end
  if frame.themeBtn then
    T.Paint(frame.themeBtn, T.SURFACE, 1)
    frame.themeBtn.text:SetText(themeName() == "cool" and tr("themeCool") or tr("themeWarm"))
    T.Color(frame.themeBtn.text, T.ACCENT)
  end
  if frame.closeBtn then
    T.Paint(frame.closeBtn, T.SURFACE, 1)
  end
end

local detail
local detailLines = {}

local function ensureDetail()
  if detail then
    return detail
  end
  detail = CreateFrame("Frame", "ToxiqLootDetail", UIParent, "BackdropTemplate")
  detail:SetFrameStrata("HIGH")
  detail:SetWidth(340)
  detail:SetHeight(240)
  detail:SetClampedToScreen(true)
  detail:EnableMouse(true)
  detail:SetMovable(true)
  detail:Hide()
  T.Paint(detail, T.WINDOW, 0.98)
  if type(UISpecialFrames) == "table" then
    table.insert(UISpecialFrames, "ToxiqLootDetail")
  end
  local bar = CreateFrame("Frame", nil, detail)
  bar:SetPoint("TOPLEFT", 1, -1)
  bar:SetPoint("TOPRIGHT", -1, -1)
  bar:SetHeight(36)
  bar:EnableMouse(true)
  bar:RegisterForDrag("LeftButton")
  bar:SetScript("OnDragStart", function()
    detail:StartMoving()
  end)
  bar:SetScript("OnDragStop", function()
    detail:StopMovingOrSizing()
  end)
  detail.icon = bar:CreateTexture(nil, "ARTWORK")
  detail.icon:SetSize(24, 24)
  detail.icon:SetPoint("LEFT", 8, 0)
  paintIcon(detail.icon, QUESTION)
  local iconHit = CreateFrame("Button", nil, bar)
  iconHit:SetAllPoints(detail.icon)
  iconHit:SetScript("OnEnter", function(self)
    showLinkTip(self, detail.pendingId)
  end)
  iconHit:SetScript("OnLeave", function()
    GameTooltip:Hide()
  end)
  iconHit:SetScript("OnClick", function()
    clickItem(detail.pendingId)
  end)
  detail.title = bar:CreateFontString(nil, "OVERLAY", "GameFontNormal")
  detail.title:SetPoint("LEFT", 40, 0)
  detail.title:SetPoint("RIGHT", -36, 0)
  detail.title:SetJustifyH("LEFT")
  detail.title:SetWordWrap(false)
  T.Color(detail.title, T.TITLE)
  local close = CreateFrame("Button", nil, bar, "BackdropTemplate")
  close:SetSize(24, 24)
  close:SetPoint("RIGHT", -6, 0)
  T.Paint(close, T.SURFACE, 1)
  close.text = close:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  close.text:SetPoint("CENTER")
  close.text:SetText("X")
  close:SetScript("OnClick", function()
    detail:Hide()
  end)
  detail.scroll = CreateFrame("ScrollFrame", nil, detail)
  detail.scroll:SetPoint("TOPLEFT", 12, -44)
  detail.scroll:SetPoint("BOTTOMRIGHT", -12, 12)
  detail.scroll:EnableMouseWheel(true)
  detail.scroll:SetScript("OnMouseWheel", function(self, delta)
    local child = self:GetScrollChild()
    local limit = 0
    if child then
      limit = child:GetHeight() - self:GetHeight()
      if limit < 0 then
        limit = 0
      end
    end
    local offset = self:GetVerticalScroll() - (delta * 36)
    if offset < 0 then
      offset = 0
    end
    if offset > limit then
      offset = limit
    end
    self:SetVerticalScroll(offset)
  end)
  detail.body = CreateFrame("Frame", nil, detail.scroll)
  detail.body:SetSize(310, 40)
  detail.scroll:SetScrollChild(detail.body)
  return detail
end

local function detailLine(index)
  local line = detailLines[index]
  if line then
    return line
  end
  local hit = CreateFrame("Button", nil, detail.body)
  hit:SetSize(310, 18)
  line = hit:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  line:SetAllPoints(hit)
  line:SetJustifyH("LEFT")
  line:SetWordWrap(false)
  line.hit = hit
  hit:SetScript("OnEnter", function(self)
    if self.itemId then
      showLinkTip(self, self.itemId)
    end
  end)
  hit:SetScript("OnLeave", function()
    GameTooltip:Hide()
  end)
  hit:SetScript("OnClick", function(self)
    if self.itemId then
      clickItem(self.itemId)
    end
  end)
  detailLines[index] = line
  return line
end

local clientAsk

local function applyClientItem(itemId, name, icon)
  if not detail or not detail:IsShown() or detail.pendingId ~= itemId then
    return
  end
  detail.title:SetText(name)
  local font = detailLines[detail.nameIndex]
  if font then
    font:SetText(iconTag(itemId) .. name .. "   #" .. itemId)
  end
  if icon ~= nil and icon ~= "" then
    paintIcon(detail.icon, icon)
  end
end

local function applyNamedLines(itemId, name)
  if not detail or type(detail.lineItems) ~= "table" then
    return
  end
  for _, row in ipairs(detail.lineItems) do
    if row.itemId == itemId then
      local font = detailLines[row.index]
      if font then
        if row.kind == "recipe" then
          font:SetText(iconTag(itemId) .. name .. "   #" .. itemId)
        elseif type(row.count) == "number" then
          font:SetText(iconTag(itemId) .. row.count .. "  " .. name)
        else
          font:SetText(iconTag(itemId) .. name)
        end
      end
    end
  end
end

local function takeClientName(itemId)
  if type(C_Item) ~= "table" or not detail or type(C_Item.GetItemNameByID) ~= "function" then
    return
  end
  local name = C_Item.GetItemNameByID(itemId)
  if not useGerman() then
    name = knownName(itemId) or name
  end
  if type(name) ~= "string" or name == "" then
    return
  end
  if detail.pendingId == itemId then
    local icon
    if type(C_Item.GetItemIconByID) == "function" then
      icon = C_Item.GetItemIconByID(itemId)
    end
    applyClientItem(itemId, name, icon)
  end
  applyNamedLines(itemId, name)
end

local function askNext(token)
  if not detail or detail.askToken ~= token or detail.askingId then
    return
  end
  local queue = detail.nameQueue
  if type(queue) ~= "table" or #queue == 0 then
    return
  end
  if type(C_Item) ~= "table" or type(C_Item.RequestLoadItemDataByID) ~= "function" then
    return
  end
  local itemId = table.remove(queue, 1)
  detail.askingId = itemId
  local function finish()
    if not detail or detail.askToken ~= token or detail.askingId ~= itemId then
      return
    end
    takeClientName(itemId)
    detail.askingId = nil
    askNext(token)
  end
  local cached = false
  if type(C_Item.IsItemDataCachedByID) == "function" then
    cached = C_Item.IsItemDataCachedByID(itemId) and true or false
  end
  if cached then
    if C_Timer and C_Timer.After then
      C_Timer.After(0, finish)
    else
      finish()
    end
    return
  end
  C_Item.RequestLoadItemDataByID(itemId)
end

local function ensureClientAsk()
  if clientAsk then
    return
  end
  clientAsk = CreateFrame("Frame")
  clientAsk:RegisterEvent("ITEM_DATA_LOAD_RESULT")
  clientAsk:SetScript("OnEvent", function(_, _, itemId, success)
    if type(itemId) ~= "number" or not detail or detail.askingId ~= itemId then
      return
    end
    local token = detail.askToken
    local seen = itemId
    local function finish()
      if not detail or detail.askToken ~= token or detail.askingId ~= seen then
        return
      end
      if success then
        takeClientName(seen)
      end
      detail.askingId = nil
      askNext(token)
    end
    if C_Timer and C_Timer.After then
      C_Timer.After(0, finish)
    else
      finish()
    end
  end)
end

local function askClient(itemId, extraIds)
  if type(C_Item) ~= "table" or type(C_Item.RequestLoadItemDataByID) ~= "function" or not detail then
    return
  end
  ensureClientAsk()
  local queue = {}
  local function push(id)
    if type(id) ~= "number" or id <= 0 then
      return
    end
    for index = 1, #queue do
      if queue[index] == id then
        return
      end
    end
    queue[#queue + 1] = id
  end
  push(itemId)
  if type(extraIds) == "table" then
    for index = 1, #extraIds do
      push(extraIds[index])
    end
  end
  detail.askToken = (detail.askToken or 0) + 1
  detail.askingId = nil
  detail.nameQueue = queue
  askNext(detail.askToken)
end

function UI:ShowDetail(item, group, entry)
  if type(item) ~= "table" or type(item.itemId) ~= "number" then
    return
  end
  local panel = ensureDetail()
  if frame and not panel.placed then
    panel:ClearAllPoints()
    panel:SetPoint("TOPLEFT", frame, "TOPRIGHT", 8, 0)
    panel.placed = true
  end
  panel.pendingId = item.itemId
  panel.lineItems = {}
  panel.title:SetText(itemTitle(item))
  T.Color(panel.title, itemColor(item.itemId))
  paintIcon(panel.icon, rowIcon(item))
  local lines = {}
  local extraIds = {}
  local function watchItem(itemId, count, kind)
    if type(itemId) ~= "number" then
      return
    end
    panel.lineItems[#panel.lineItems + 1] = {
      index = #lines,
      itemId = itemId,
      count = count,
      kind = kind,
    }
    extraIds[#extraIds + 1] = itemId
  end
  local function add(text, color, itemId)
    lines[#lines + 1] = { text = text, color = color or T.TEXT, itemId = itemId, height = 18 }
  end
  local function addSection(text)
    if #lines > 0 then
      lines[#lines + 1] = { text = " ", color = T.DIM, height = 10 }
    end
    lines[#lines + 1] = { text = text, color = T.TITLE, height = 20, section = true }
  end
  local crafted = type(item.spell) == "number" or type(item.skill) == "number" or type(item.reagents) == "table"
  local madeItem = type(item.itemId) == "number" and item.itemId > 0
  if crafted then
    addSection(madeItem and tr("crafted") or tr("spellHead"))
  end
  local nameIndex = #lines + 1
  if madeItem then
    add(iconTag(item.itemId) .. itemTitle(item) .. "   #" .. item.itemId, itemColor(item.itemId), item.itemId)
  else
    add("|T" .. rowIcon(item) .. ":14:14|t " .. itemTitle(item), T.TEXT)
  end
  panel.nameIndex = nameIndex
  if entry then
    add(entryTitle(entry), T.DIM)
  end
  if group then
    add(groupTitle(group), T.DIM)
  end
  if type(item.chance) == "number" then
    local pct = item.chance
    if pct <= 1 then
      pct = pct * 100
    end
    add(string.format("%.1f%%", pct), T.TEXT)
  end
  if type(item.skill) == "number" then
    add(tr("skill", item.skill), T.TEXT)
  elseif type(item.yellow) == "number" then
    add(tr("skill", item.yellow), T.TEXT)
  end
  if type(item.source) == "string" and item.source ~= "" then
    add(sourceWord(item.source), T.TEXT)
  end
  if type(item.standing) == "string" and item.standing ~= "" then
    add(standingText(item.standing), T.TEXT)
  end
  if type(item.side) == "string" and item.side ~= "" then
    add(sideText(item.side), T.TEXT)
  end
  if type(item.rank) == "number" then
    add(tr("rank", item.rank), T.TEXT)
  end
  if type(item.section) == "string" and item.section ~= "" then
    add(classText(item.section), T.TEXT)
  end
  if type(item.reagents) == "table" and #item.reagents > 0 then
    addSection(tr("materials"))
    for _, reagent in ipairs(item.reagents) do
      if type(reagent) == "table" and type(reagent.itemId) == "number" then
        add(iconTag(reagent.itemId) .. labeledItem(reagent.itemId, reagent.count), itemColor(reagent.itemId), reagent.itemId)
        watchItem(reagent.itemId, reagent.count, "reagent")
      end
    end
  end
  local function rowPercent(row)
    if type(row.count) == "number" and type(row.outof) == "number" and row.outof > 0 then
      return row.count / row.outof * 100
    end
    if type(row.chance) == "number" then
      return row.chance
    end
  end
  local function percentText(pct)
    if pct >= 0.1 then
      return string.format("%.1f%%", pct)
    end
    return string.format("%.2f%%", pct)
  end
  local function sourceText(row)
    if type(row) ~= "table" then
      return ""
    end
    local bits = {}
    if type(row.name) == "string" and row.name ~= "" then
      if row.kind == "quest" then
        bits[#bits + 1] = tr("questOf", row.name)
      elseif row.kind == "item" then
        bits[#bits + 1] = tr("containedIn", row.name)
      elseif row.kind == "fish" then
        bits[#bits + 1] = tr("fishedIn", row.name)
      else
        bits[#bits + 1] = row.name
      end
    end
    if row.kind == "faction" and type(row.standing) == "string" and row.standing ~= "" then
      bits[#bits + 1] = standingText(row.standing)
    end
    if row.kind == "rank" and type(row.rank) == "number" then
      bits[#bits + 1] = tr("rank", row.rank)
    end
    if (row.kind == "vendor" or row.kind == "trainer") and type(row.tag) == "string" and row.tag ~= "" then
      bits[#bits + 1] = row.tag
    end
    if type(row.zoneName) == "string" and row.zoneName ~= "" and not (row.kind == "fish" and row.zoneName == row.name) then
      bits[#bits + 1] = row.zoneName
    end
    local pct = rowPercent(row)
    if pct then
      bits[#bits + 1] = percentText(pct)
    end
    if row.kind == "vendor" and type(row.copper) == "number" then
      bits[#bits + 1] = money(row.copper)
    end
    if row.kind == "vendor" and type(row.stock) == "number" and row.stock >= 0 then
      bits[#bits + 1] = tr("stock", row.stock)
    end
    return table.concat(bits, ", ")
  end
  local headed = false
  local function showSources(itemId)
    if type(ns.sources) ~= "table" or type(itemId) ~= "number" then
      return
    end
    local src = ns.sources[itemId]
    if type(src) ~= "table" or type(src.rows) ~= "table" then
      return
    end
    for _, row in ipairs(src.rows) do
      local text = sourceText(row)
      if text ~= "" then
        if not headed then
          addSection(tr("source"))
          headed = true
        end
        add(text, T.TEXT)
      end
    end
  end
  if type(item.taughtBy) == "number" then
    showSources(item.taughtBy)
  end
  if item.itemId ~= item.taughtBy then
    showSources(item.itemId)
  end
  if type(item.places) == "table" and #item.places > 0 then
    for _, place in ipairs(item.places) do
      if type(place) == "string" and place ~= "" then
        if not headed then
          addSection(tr("source"))
          headed = true
        end
        add(place, T.TEXT)
      end
    end
  end
  if type(item.taughtBy) == "number" then
    addSection(tr("recipe"))
    if not germanName(item.taughtBy) and type(item.taughtName) == "string" and item.taughtName ~= "" then
      add(iconTag(item.taughtBy) .. item.taughtName .. "   #" .. item.taughtBy, itemColor(item.taughtBy), item.taughtBy)
    else
      add(iconTag(item.taughtBy) .. labeledItem(item.taughtBy), itemColor(item.taughtBy), item.taughtBy)
    end
    watchItem(item.taughtBy, nil, "recipe")
  end
  if type(item.spell) == "number" then
    add(tr("spell", item.spell), T.DIM)
  end
  if type(item.costs) == "table" then
    local priced = false
    for _, cost in ipairs(item.costs) do
      if type(cost) == "table" then
        local text
        local costItem
        if type(cost.copper) == "number" then
          text = money(cost.copper)
        elseif type(cost.amount) == "number" and type(cost.name) == "string" then
          text = cost.amount .. " " .. cost.name
        elseif type(cost.amount) == "number" and type(cost.item) == "number" then
          costItem = cost.item
          text = iconTag(cost.item) .. labeledItem(cost.item, cost.amount)
        end
        if text then
          if not priced then
            addSection(tr("cost"))
            priced = true
          end
          add(text, costItem and itemColor(costItem) or T.TEXT, costItem)
          if type(cost.item) == "number" and type(cost.copper) ~= "number" and type(cost.name) ~= "string" then
            watchItem(cost.item, cost.amount, "cost")
          end
        end
      end
    end
  end
  lines[#lines + 1] = { text = " ", color = T.DIM, height = 8 }
  add(tr("hint"), T.DIM)
  local y = 0
  for index = 1, math.max(#detailLines, #lines) do
    local font = detailLine(index)
    local row = lines[index]
    if row then
      local h = row.height or 18
      font.hit:ClearAllPoints()
      font.hit:SetPoint("TOPLEFT", 0, -y)
      font.hit:SetHeight(h)
      font.hit.itemId = row.itemId
      font:SetText(row.text)
      if row.section then
        font:SetFontObject(GameFontNormalSmall)
      else
        font:SetFontObject(GameFontHighlightSmall)
      end
      T.Color(font, row.color)
      font.hit:Show()
      y = y + h
    else
      font.hit.itemId = nil
      font.hit:Hide()
    end
  end
  local height = 60 + y
  if height < 160 then
    height = 160
  end
  if height > 640 then
    height = 640
  end
  panel:SetHeight(height)
  panel.body:SetHeight(math.max(40, y))
  panel.scroll:SetVerticalScroll(0)
  panel:Show()
  askClient(item.itemId, extraIds)
end

local function savePos()
  if not frame or not ns.db then
    return
  end
  local point, _, _, x, y = frame:GetPoint(1)
  if type(point) == "string" and type(x) == "number" and type(y) == "number" then
    ns.db.point, ns.db.x, ns.db.y = point, x, y
  end
end

function UI:Refresh()
  if not frame or not frame.entries or not frame.groups or not frame.items then
    return
  end
  local entries = categoryEntries()
  local entry = selectedEntry(entries)
  state.entry = entry and entry.id or nil
  local groups = visibleGroups(entry)
  local group = selectedGroup(groups)
  state.group = group and group.id or nil
  local items = visibleItems(entry, group)

  for _, tab in pairs(tabs) do
    local on = tab.cat == state.category
    tab.accent:SetColorTexture(T.ACCENT[1], T.ACCENT[2], T.ACCENT[3], on and 1 or 0)
    T.Color(tab.text, on and T.TEXT or T.DIM)
  end

  frame.entryTitle:SetText(tr(state.category))
  frame.groupTitle:SetText(entry and entryTitle(entry) or "")
  if favOn() then
    frame.itemTitle:SetText(tr("fav"))
  elseif group and groupLocked(group) then
    frame.itemTitle:SetText(groupTitle(group) .. "  -  " .. tr("lockedLoot"))
  elseif group and groupEmpty(group) then
    frame.itemTitle:SetText(tr("noLoot", groupTitle(group)))
  elseif group then
    frame.itemTitle:SetText(groupTitle(group))
  else
    frame.itemTitle:SetText("")
  end
  if frame.classBtn then
    frame.classBtn.text:SetText(classFilterOn() and tr("classMine") or tr("classAll"))
  end
  if frame.favBtn then
    T.Color(frame.favBtn.text, favOn() and T.ACCENT or T.TEXT)
  end

  local navIcons = categoryShowsNavIcons()

  state.offE = fill(pools.entries, frame.entries, entries, state.offE, state.entry, function(row, data, selected)
    row.selected = data.id == selected
    row.item = nil
    row:SetBackdropColor(T.SELECTED[1], T.SELECTED[2], T.SELECTED[3], row.selected and T.SELECTED[4] or 0)
    setRowIconShown(row, navIcons)
    if navIcons then
      paintIcon(row.icon, type(data.icon) == "string" and data.icon ~= "" and data.icon or QUESTION)
    end
    row.name:SetText(entryTitle(data))
    T.Color(row.name, row.selected and T.TEXT or T.DIM)
    row.sub:SetText(entrySub(data))
    row:SetScript("OnClick", function()
      state.entry = data.id
      state.group = nil
      if ns.db then
        ns.db.favOnly = nil
      end
      state.offG = 0
      state.offI = 0
      UI:Refresh()
    end)
  end)

  local groupRowH = bossCardMode() and BOSS_ROW_H or ROW_H
  state.offG = fill(pools.groups, frame.groups, groups, state.offG, state.group, function(row, data, selected)
    row.selected = data.id == selected
    row.item = nil
    if row.star then
      row.star:Hide()
    end
    row:SetBackdropColor(T.SELECTED[1], T.SELECTED[2], T.SELECTED[3], row.selected and (T.SELECTED[4] or 0.14) or 0)
    local muted = groupEmpty(data) or groupLocked(data)
    if bossCardMode() then
      setRowIconShown(row, true, 40, 56)
      paintGroupFace(row.icon, data, entry)
    else
      setRowIconShown(row, navIcons)
      if navIcons then
        paintGroupFace(row.icon, data, entry)
      end
    end
    row.name:SetText(groupTitle(data))
    T.Color(row.name, muted and T.DIM or T.TEXT)
    row.sub:SetText(groupSub(data))
    T.Color(row.sub, T.DIM)
    row:SetScript("OnClick", function()
      state.group = data.id
      if ns.db then
        ns.db.favOnly = nil
      end
      state.offI = 0
      UI:Refresh()
    end)
  end, groupRowH)

  if #items == 0 and group and groupLocked(group) and not favOn() then
    items = { { header = tr("lockedLoot") } }
  elseif #items == 0 and group and groupEmpty(group) and not favOn() then
    items = { { header = tr("emptyLoot") } }
  elseif #items == 0 and favOn() then
    items = { { header = tr("fav") } }
  end

  state.offI = fill(pools.items, frame.items, items, state.offI, nil, function(row, data)
    row.selected = false
    row:SetBackdropColor(0, 0, 0, 0)
    if data.header then
      row.item = nil
      setRowIconShown(row, false)
      if row.star then
        row.star:Hide()
      end
      row.name:SetText(data.header)
      row.name:SetFontObject(GameFontNormalSmall)
      T.Color(row.name, T.TITLE)
      row.sub:SetText("")
      row:SetScript("OnClick", nil)
      return
    end
    row.item = data
    setRowIconShown(row, true, 28, 42)
    paintIcon(row.icon, rowIcon(data))
    row.name:SetFontObject(GameFontHighlightSmall)
    row.name:SetText(itemTitle(data))
    T.Color(row.name, itemColor(data.itemId))
    row.sub:SetText(itemSub(data, favOn() and data._favGroup or group))
    T.Color(row.sub, T.DIM)
    if row.star then
      row.star:Show()
      row.star:SetText(isFav(data.itemId) and "|cff33ff99*|r" or "|cff666666*|r")
      row.star:SetScript("OnClick", function()
        toggleFav(data.itemId)
        UI:Refresh()
      end)
    end
    row:SetScript("OnClick", function()
      if clickItem(data.itemId) then
        return
      end
      GameTooltip:Hide()
      UI:ShowDetail(data, group, entry)
    end)
  end)
end

function UI:Create()
  if frame then
    return frame
  end
  applyTheme()
  local point, x, y = "CENTER", 0, 0
  local anchors = {
    CENTER = true, TOP = true, BOTTOM = true, LEFT = true, RIGHT = true,
    TOPLEFT = true, TOPRIGHT = true, BOTTOMLEFT = true, BOTTOMRIGHT = true,
  }
  if ns.db and anchors[ns.db.point] then
    point = ns.db.point
    if type(ns.db.x) == "number" then
      x = ns.db.x
    end
    if type(ns.db.y) == "number" then
      y = ns.db.y
    end
  end

  frame = CreateFrame("Frame", "ToxiqLootFrame", UIParent, "BackdropTemplate")
  frame:SetFrameStrata("HIGH")
  frame:SetSize(1100, 700)
  frame:SetPoint(point, UIParent, point, x, y)
  frame:SetMovable(true)
  frame:SetClampedToScreen(true)
  frame:EnableMouse(true)
  if frame.SetResizeBounds then
    frame:SetResizeBounds(860, 480, 1600, 1000)
    frame:SetResizable(true)
  end
  frame:Hide()
  if type(UISpecialFrames) == "table" then
    table.insert(UISpecialFrames, "ToxiqLootFrame")
  end
  T.Paint(frame, T.WINDOW, 0.97)

  local titleBar = CreateFrame("Frame", nil, frame)
  titleBar:SetPoint("TOPLEFT", 1, -1)
  titleBar:SetPoint("TOPRIGHT", -1, -1)
  titleBar:SetHeight(40)
  titleBar:EnableMouse(true)
  titleBar:RegisterForDrag("LeftButton")
  titleBar:SetScript("OnDragStart", function()
    frame:StartMoving()
  end)
  titleBar:SetScript("OnDragStop", function()
    frame:StopMovingOrSizing()
    savePos()
  end)

  local title = titleBar:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
  title:SetPoint("LEFT", 14, 0)
  title:SetText("|cff33ff99TOXIQ|r|cffffffffLOOT|r")
  local version = titleBar:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
  version:SetPoint("LEFT", title, "RIGHT", 10, 0)
  version:SetText("Forever  " .. asText(ns.version))
  T.Color(version, T.DIM)

  local close = CreateFrame("Button", nil, titleBar, "BackdropTemplate")
  close:SetSize(28, 28)
  close:SetPoint("RIGHT", -8, 0)
  T.Paint(close, T.SURFACE, 1)
  close.text = close:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  close.text:SetPoint("CENTER")
  close.text:SetText("X")
  close:SetScript("OnClick", function()
    frame:Hide()
  end)
  frame.closeBtn = close

  -- Suche dominant unter dem Titel
  local search = CreateFrame("EditBox", nil, frame, "BackdropTemplate")
  search:SetHeight(30)
  search:SetPoint("TOPLEFT", 12, -48)
  search:SetPoint("TOPRIGHT", -12, -48)
  search:SetAutoFocus(false)
  search:SetFontObject(GameFontHighlight)
  search:SetTextInsets(10, 10, 0, 0)
  T.Paint(search, T.SURFACE, 1)
  search.placeholder = search:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  search.placeholder:SetPoint("LEFT", 10, 0)
  search.placeholder:SetText(tr("search"))
  T.Color(search.placeholder, T.DIM)
  search:SetScript("OnEscapePressed", function(self)
    self:ClearFocus()
  end)
  search:SetScript("OnTextChanged", function(self)
    state.query = self:GetText() or ""
    self.placeholder:SetShown(state.query == "")
    state.offE, state.offG, state.offI = 0, 0, 0
    UI:Refresh()
  end)
  frame.search = search

  -- Duenne Filterleiste: Tabs links, Klasse/Favoriten/Theme/Sprache rechts
  local filterBar = CreateFrame("Frame", nil, frame)
  filterBar:SetPoint("TOPLEFT", 12, -86)
  filterBar:SetPoint("TOPRIGHT", -12, -86)
  filterBar:SetHeight(28)

  local themeBtn = CreateFrame("Button", nil, filterBar, "BackdropTemplate")
  themeBtn:SetSize(52, 26)
  themeBtn:SetPoint("RIGHT", 0, 0)
  T.Paint(themeBtn, T.SURFACE, 1)
  themeBtn.text = themeBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  themeBtn.text:SetPoint("CENTER")
  themeBtn.text:SetText(themeName() == "cool" and tr("themeCool") or tr("themeWarm"))
  T.Color(themeBtn.text, T.ACCENT)
  themeBtn:SetScript("OnClick", function()
    if ns.db then
      ns.db.theme = themeName() == "cool" and "warm" or "cool"
    end
    repaintChrome()
    UI:Refresh()
  end)
  frame.themeBtn = themeBtn

  local lang = CreateFrame("Button", nil, filterBar, "BackdropTemplate")
  lang:SetSize(40, 26)
  lang:SetPoint("RIGHT", themeBtn, "LEFT", -6, 0)
  T.Paint(lang, T.SURFACE, 1)
  lang.text = lang:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  lang.text:SetPoint("CENTER")
  lang.text:SetText(useGerman() and "DE" or "EN")
  lang:SetScript("OnClick", function(self)
    if ns.db then
      ns.db.lang = useGerman() and "en" or "de"
    end
    self.text:SetText(useGerman() and "DE" or "EN")
    if detail then
      detail:Hide()
    end
    frame.relabel()
    UI:Refresh()
  end)
  frame.langBtn = lang

  local favBtn = CreateFrame("Button", nil, filterBar, "BackdropTemplate")
  favBtn:SetSize(72, 26)
  favBtn:SetPoint("RIGHT", lang, "LEFT", -6, 0)
  T.Paint(favBtn, T.SURFACE, 1)
  favBtn.text = favBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  favBtn.text:SetPoint("CENTER")
  favBtn.text:SetText(tr("fav"))
  favBtn:SetScript("OnClick", function()
    if ns.db then
      ns.db.favOnly = not favOn()
    end
    state.offI = 0
    UI:Refresh()
  end)
  frame.favBtn = favBtn

  local classBtn = CreateFrame("Button", nil, filterBar, "BackdropTemplate")
  classBtn:SetSize(56, 26)
  classBtn:SetPoint("RIGHT", favBtn, "LEFT", -6, 0)
  T.Paint(classBtn, T.SURFACE, 1)
  classBtn.text = classBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  classBtn.text:SetPoint("CENTER")
  classBtn.text:SetText(classFilterOn() and tr("classMine") or tr("classAll"))
  classBtn:SetScript("OnClick", function(self)
    if ns.db then
      ns.db.classFilter = classFilterOn() and "all" or "mine"
    end
    self.text:SetText(classFilterOn() and tr("classMine") or tr("classAll"))
    state.offI = 0
    UI:Refresh()
  end)
  frame.classBtn = classBtn

  local tabBar = CreateFrame("Frame", nil, filterBar)
  tabBar:SetPoint("TOPLEFT", 0, 0)
  tabBar:SetPoint("RIGHT", classBtn, "LEFT", -8, 0)
  tabBar:SetHeight(28)
  for _, cat in ipairs(CATEGORIES) do
    local tab = CreateFrame("Button", nil, tabBar, "BackdropTemplate")
    tab:SetHeight(26)
    tab.cat = cat.id
    tab.accent = tab:CreateTexture(nil, "ARTWORK")
    tab.accent:SetHeight(2)
    tab.accent:SetPoint("BOTTOMLEFT", 4, 0)
    tab.accent:SetPoint("BOTTOMRIGHT", -4, 0)
    tab.accent:SetColorTexture(T.ACCENT[1], T.ACCENT[2], T.ACCENT[3], 0)
    tab.text = tab:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    tab.text:SetPoint("CENTER")
    tab:SetScript("OnClick", function()
      state.category = cat.id
      state.entry = nil
      state.group = nil
      state.offE, state.offG, state.offI = 0, 0, 0
      UI:Refresh()
    end)
    tabs[cat.id] = tab
  end

  function frame.relabel()
    search.placeholder:SetText(tr("search"))
    favBtn.text:SetText(tr("fav"))
    classBtn.text:SetText(classFilterOn() and tr("classMine") or tr("classAll"))
    themeBtn.text:SetText(themeName() == "cool" and tr("themeCool") or tr("themeWarm"))
    if frame.placesLabel then
      frame.placesLabel:SetText(tr("places"))
    end
    local xTab = 0
    for _, cat in ipairs(CATEGORIES) do
      local tab = tabs[cat.id]
      tab.text:SetText(tr(cat.id))
      local width = math.max(40, math.ceil(tab.text:GetStringWidth()) + 24)
      tab:SetWidth(width)
      tab:ClearAllPoints()
      tab:SetPoint("LEFT", xTab, 0)
      xTab = xTab + width + 4
    end
  end
  frame.relabel()

  local entries = CreateFrame("Frame", nil, frame, "BackdropTemplate")
  entries:SetPoint("TOPLEFT", 12, -122)
  entries:SetPoint("BOTTOMLEFT", 12, 12)
  entries:SetWidth(250)
  T.Paint(entries, T.TRACK, 0.95)
  entries.title = entries:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
  entries.title:SetPoint("TOPLEFT", 8, -8)
  entries.title:SetText(tr("places"))
  T.Color(entries.title, T.TITLE)
  frame.entries = entries
  frame.entryTitle = entries.title
  frame.placesLabel = entries.title

  local groups = CreateFrame("Frame", nil, frame, "BackdropTemplate")
  groups:SetPoint("TOPLEFT", entries, "TOPRIGHT", 8, 0)
  groups:SetPoint("BOTTOMLEFT", entries, "BOTTOMRIGHT", 8, 0)
  groups:SetWidth(280)
  T.Paint(groups, T.TRACK, 0.9)
  groups.title = groups:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
  groups.title:SetPoint("TOPLEFT", 8, -8)
  groups.title:SetPoint("TOPRIGHT", -8, -8)
  groups.title:SetJustifyH("LEFT")
  groups.title:SetWordWrap(false)
  T.Color(groups.title, T.TITLE)
  frame.groups = groups
  frame.groupTitle = groups.title

  local items = CreateFrame("Frame", nil, frame, "BackdropTemplate")
  items:SetPoint("TOPLEFT", groups, "TOPRIGHT", 8, 0)
  items:SetPoint("BOTTOMRIGHT", -12, 12)
  T.Paint(items, T.CARD, 0.92)
  items.title = items:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
  items.title:SetPoint("TOPLEFT", 8, -8)
  items.title:SetPoint("TOPRIGHT", -8, -8)
  items.title:SetJustifyH("LEFT")
  items.title:SetWordWrap(false)
  T.Color(items.title, T.TITLE)
  frame.items = items
  frame.itemTitle = items.title

  local function wheel(box, key)
    box:EnableMouseWheel(true)
    box:SetScript("OnMouseWheel", function(_, delta)
      state[key] = state[key] - delta
      UI:Refresh()
    end)
  end
  wheel(entries, "offE")
  wheel(groups, "offG")
  wheel(items, "offI")

  local grip = CreateFrame("Button", nil, frame)
  grip:SetSize(16, 16)
  grip:SetPoint("BOTTOMRIGHT", -2, 2)
  grip:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
  grip:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")
  grip:SetScript("OnMouseDown", function()
    frame:StartSizing("BOTTOMRIGHT")
  end)
  grip:SetScript("OnMouseUp", function()
    frame:StopMovingOrSizing()
    savePos()
    UI:Refresh()
  end)

  frame:SetScript("OnShow", function()
    repaintChrome()
    UI:Refresh()
  end)
  frame:SetScript("OnHide", function()
    if detail then
      detail:Hide()
    end
  end)

  return frame
end

function UI:Toggle()
  print("|cff33ff99TOXIQ|rLOOT " .. asText(ns.version))
  local window = self:Create()
  if window:IsShown() then
    window:Hide()
  else
    window:Show()
  end
end
