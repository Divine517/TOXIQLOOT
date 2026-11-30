#!/usr/bin/env python3
"""Create UI/Main-nav2-dyn-pct.lua from Main-nav2-dyn.lua with right-aligned drop %."""
from __future__ import annotations

from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "UI" / "Main-nav2-dyn.lua"
OUT = ROOT / "UI" / "Main-nav2-dyn-pct.lua"

OLD_ITEM = """        local drop = ns:GetDropRateText(data.itemId)
        local src = (data.groupName or "")
        if drop then src = src .. "  |cffaaaaaa" .. drop .. "|r" end
        src = src .. string.format("  |cff666666#%d|r", data.itemId)
        row.src:SetText(src)"""

NEW_ITEM = """        local drop = ns.GetDropChanceDisplay and ns:GetDropChanceDisplay(data.itemId, { showUnknown = true, allowClassic = true })
          or ns:GetDropRateText(data.itemId)
        if not drop or drop == "" then drop = "Unbekannt" end
        local src = (data.groupName or "")
        src = src .. string.format("  |cff666666#%d|r", data.itemId)
        row.src:SetText(src)
        if not row.dropPct then
          row.dropPct = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
          row.dropPct:SetJustifyH("RIGHT")
          row.dropPct:SetPoint("RIGHT", row.star, "LEFT", -6, 0)
          row.dropPct:SetWidth(72)
        end
        local isUnknown = (drop == "Unbekannt")
        if isUnknown then
          row.dropPct:SetText("|cff666666" .. drop .. "|r")
        else
          row.dropPct:SetText("|cffcccccc" .. drop .. "|r")
        end
        row.dropPct:Show()
        -- keep name from overlapping percent
        row.name:SetPoint("RIGHT", row.dropPct, "LEFT", -8, 0)"""

OLD_TIP = """    local drop = ns:GetDropRateText(self.itemId)
    if drop then GameTooltip:AddLine(drop, 0.7, 0.7, 0.7) end"""

NEW_TIP = """    if ns.GetDropChanceTooltipLines then
      local lines = ns:GetDropChanceTooltipLines(self.itemId)
      for i = 1, #lines do
        GameTooltip:AddLine(lines[i], 0.7, 0.7, 0.7)
      end
    else
      local drop = ns:GetDropRateText(self.itemId)
      if drop then GameTooltip:AddLine(drop, 0.7, 0.7, 0.7) end
    end"""

OLD_CLEAR = """        row.star.tex:SetVertexColor(0.35, 0.35, 0.35)
        row._recipeFundort = hasFo
        self:PaintRowMats(row, data.spellId) -- Layout + Material-Icons
      elseif data.itemId then"""

NEW_CLEAR = """        row.star.tex:SetVertexColor(0.35, 0.35, 0.35)
        row._recipeFundort = hasFo
        if row.dropPct then row.dropPct:Hide() end
        self:PaintRowMats(row, data.spellId) -- Layout + Material-Icons
      elseif data.itemId then"""


def main() -> None:
    text = SRC.read_text(encoding="utf-8")
    if OLD_ITEM not in text:
        raise SystemExit("item drop block not found")
    if OLD_TIP not in text:
        raise SystemExit("tooltip drop block not found")
    text = text.replace(OLD_ITEM, NEW_ITEM, 1)
    text = text.replace(OLD_TIP, NEW_TIP, 1)
    text = text.replace(OLD_CLEAR, NEW_CLEAR, 1)
    # Hide dropPct on empty rows
    text = text.replace(
        'row.name:SetText("")\n        row.src:SetText("")\n        if row.fundort then row.fundort:SetText("") row.fundort:Hide() end\n      end\n    else',
        'row.name:SetText("")\n        row.src:SetText("")\n        if row.fundort then row.fundort:SetText("") row.fundort:Hide() end\n        if row.dropPct then row.dropPct:Hide() end\n      end\n    else',
        1,
    )
    header = (
        "--[[\n"
        "  TOXIQLOOT UI – Main-nav2-dyn with right-aligned Forever/classic drop %.\n"
        "  Generated from Main-nav2-dyn.lua by tools/_build_main_nav2_dyn_pct.py\n"
        "  Preserves Navigation 2.0, dyn size, thin scrollbars, recipe fundort.\n"
        "]]\n"
    )
    OUT.write_text(header + text, encoding="utf-8")
    print("Wrote", OUT)


if __name__ == "__main__":
    main()
