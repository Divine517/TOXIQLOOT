--[[ Extend recipe Fundort with Forever-observed Everloot rates when available. ]]
local _, ns = ...

ns.GetRecipeFundortTextClassic = ns.GetRecipeFundortText

function ns:GetRecipeFundortText(spellId)
  spellId = tonumber(spellId)
  if not spellId then return nil end

  local rid =
    (ns.ProfessionDB and ns.ProfessionDB.recipeItemForSpell and ns.ProfessionDB.recipeItemForSpell[spellId])
    or (ns.ProfessionDB and ns.ProfessionDB.forever and ns.ProfessionDB.forever.recipeItemForSpell and ns.ProfessionDB.forever.recipeItemForSpell[spellId])
  rid = tonumber(rid)

  local classic = self.GetRecipeFundortTextClassic and self:GetRecipeFundortTextClassic(spellId) or nil

  if rid and self.GetLootSourceRow then
    local row = self:GetLootSourceRow(rid)
    if row and (row.sampleSize or 0) >= 5 then
      local pct = string.format("%.1f", row.chance):gsub("%.", ",")
      if classic and not classic:find("%%") then
        return classic .. " · " .. pct .. " %"
      end
      if classic and classic:find("%%") then
        -- Prefer Forever-observed percent over classic_reference percent
        local loc = classic:match("^(.-)%s*·") or classic:match("^(.-)%s*%d") or nil
        if loc and loc ~= "" and not loc:find("%%") then
          return loc .. " · " .. pct .. " %"
        end
        local sources = self.GetItemSources and self:GetItemSources(rid)
        if sources and sources[1] then
          local e, g = sources[1].entryName, sources[1].groupName
          if e and g then return e .. " › " .. g .. " · " .. pct .. " %" end
          if e then return e .. " · " .. pct .. " %" end
          if g then return g .. " · " .. pct .. " %" end
        end
        return pct .. " % (Everloot)"
      end
      return pct .. " % (Everloot)"
    end
  end

  return classic
end
