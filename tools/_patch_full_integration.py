#!/usr/bin/env python3
"""One-shot patches for full DB integration (converter + Items.lua + Main-nav2)."""
from __future__ import annotations

from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def patch_converter() -> None:
    p = ROOT / "tools" / "convert_atlasloot.py"
    t = p.read_text(encoding="utf-8")

    old_map = '''    return {
        "KEYS": "Schlüssel",
        "T1_SET": "Tier-1-Sets",
        "T2_SET": "Tier-2-Sets",
        "T3_SET": "Tier-3-Sets",
    }.get(fallback, fallback)'''
    new_map = '''    return {
        "KEYS": "Schlüssel",
        "T1_SET": "Tier-1-Sets",
        "T2_SET": "Tier-2-Sets",
        "T3_SET": "Tier-3-Sets",
        "AQ_SCARABS": "AQ-Skarabäen",
        "AQ_ENCHANTS": "AQ-Verzauberungen",
        "AQ_OPENING": "AQ-Öffnung",
        "DM_BOOKS": "Düsterbruch-Bücher",
    }.get(fallback, fallback)'''
    if old_map in t:
        t = t.replace(old_map, new_map)
        print("converter: parse_shared_name")
    else:
        print("converter: parse_shared_name SKIP")

    old_meta = 'conversion_meta["files"][path.name] = meta'
    new_meta = 'conversion_meta["files"][f"{path.parent.name}/{path.name}"] = meta'
    if old_meta in t:
        t = t.replace(old_meta, new_meta)
        print("converter: meta key")
    else:
        print("converter: meta key SKIP")

    # Client-verified DE (tooltip: Die Halle der Thanen)
    reps = {
        '"TheHallOfThanes": "Hall of Thanes"': '"TheHallOfThanes": "Die Halle der Thanen"',
        '"TheAlcazPrison": "The Alcaz Prison"': '"TheAlcazPrison": "The Alcaz Prison"',
        '"ShapersTerrace": "Shaper\'s Terrace"': '"ShapersTerrace": "Shaper\'s Terrace"',
    }
    for a, b in reps.items():
        if a in t:
            t = t.replace(a, b)
            print("converter: rename", b)

    p.write_text(t, encoding="utf-8")


def patch_items() -> None:
    p = ROOT / "Services" / "Items.lua"
    t = p.read_text(encoding="utf-8")
    old = """function ns:ItemIcon(itemId)
  itemId = tonumber(itemId)
  if not itemId then return \"Interface\\\\Icons\\\\INV_Misc_QuestionMark\" end
  if C_Item and C_Item.GetItemIconByID then
    local ic = C_Item.GetItemIconByID(itemId)
    if ic then return ic end
  end
  local _, _, _, _, _, _, _, _, _, tex = GetItemInfo(itemId)
  return tex or \"Interface\\\\Icons\\\\INV_Misc_QuestionMark\"
end"""
    new = """function ns:ItemIcon(itemId)
  itemId = tonumber(itemId)
  local fallback = \"Interface\\\\Icons\\\\INV_Misc_QuestionMark\"
  if not itemId then return fallback end
  if C_Item and C_Item.GetItemIconByID then
    local ic = C_Item.GetItemIconByID(itemId)
    -- 0/false/\"\" must not reach SetTexture (magenta hole)
    if ic and ic ~= 0 and ic ~= \"\" then return ic end
  end
  local _, _, _, _, _, _, _, _, _, tex = GetItemInfo(itemId)
  if tex and tex ~= 0 and tex ~= \"\" then return tex end
  return fallback
end"""
    if old in t:
        p.write_text(t.replace(old, new), encoding="utf-8")
        print("Items.lua: ItemIcon")
    else:
        print("Items.lua: ItemIcon SKIP")
        i = t.find("function ns:ItemIcon")
        print(repr(t[i : i + 380]))


def patch_paint() -> None:
    p = ROOT / "UI" / "Main-nav2.lua"
    t = p.read_text(encoding="utf-8")
    old = """      row.icon:SetTexture(nil)
      row.icon:SetTexture(ns:ItemIcon(data.itemId))
      local hex = ns.QUALITY_HEX[q] or \"|cffffffff\"
      row.name:SetText(hex .. ns:ItemName(data.itemId) .. \"|r\")"""
    new = """      local icon = ns:ItemIcon(data.itemId)
      if not icon or icon == 0 or icon == \"\" then
        icon = \"Interface\\\\Icons\\\\INV_Misc_QuestionMark\"
      end
      row.icon:SetTexture(icon)
      local nm = ns:ItemName(data.itemId)
      if not nm or nm == \"\" then nm = \"Item \" .. tostring(data.itemId) end
      local hex = ns.QUALITY_HEX[q] or \"|cffffffff\"
      row.name:SetText(hex .. nm .. \"|r\")"""
    if old in t:
        p.write_text(t.replace(old, new), encoding="utf-8")
        print("Main-nav2: PaintItems")
    else:
        print("Main-nav2: PaintItems SKIP")
        i = t.find("row.icon:SetTexture")
        print(repr(t[i : i + 280]))


def main() -> None:
    patch_converter()
    patch_items()
    patch_paint()


if __name__ == "__main__":
    main()
