# -*- coding: utf-8 -*-
from pathlib import Path

p = Path(r"C:\Users\Divin\WoW Addon\TOXIQLOOT\UI\Main-nav2-dyn.lua")
t = p.read_text(encoding="utf-8").replace("\r\n", "\n")

# Fix undefined ROWS/GROUPS in seed loops — seed 12/11 then Relayout grows
t = t.replace("  for i = 1, GROUPS do\n", "  for i = 1, 12 do -- seed groups\n", 1)
t = t.replace("  for i = 1, ROWS do\n", "  for i = 1, 11 do -- seed items; Relayout/ensure grows\n", 1)

# After seed item row creation ends with itemRows[i]=row, we need attachMatIcons
# Find end of seed item loop - add attachMatIcons call before itemRows[i]=row
if "attachMatIcons(row)\n    itemRows[i] = row" not in t:
    t = t.replace(
        "    row:Hide()\n    itemRows[i] = row\n  end\n",
        "    row:Hide()\n    attachMatIcons(row)\n    itemRows[i] = row\n  end\n",
        1,
    )

# Fix broken single-backslash icon paths in PaintItems hide branches
t = t.replace(
    'row.icon:SetTexture("Interface\\Icons\\INV_Misc_QuestionMark")',
    'row.icon:SetTexture("Interface\\\\Icons\\\\INV_Misc_QuestionMark")',
)
# normalize any wrong single-escaped that became single char
t = t.replace(
    'SetTexture("Interface\Icons\INV_Misc_QuestionMark")',
    'SetTexture("Interface\\\\Icons\\\\INV_Misc_QuestionMark")',
)

# PaintMiddle: only show when i <= vm
old = """  for i = 1, math.max(vm, #(midBtns or {})) do
    local row = state.mid[state.midOff + i]
    local b = ensureMidBtn(i)
"""
new = """  for i = 1, math.max(vm, #(midBtns or {})) do
    local row = (i <= vm) and state.mid[state.midOff + i] or nil
    local b = ensureMidBtn(i)
"""
if old in t:
    t = t.replace(old, new, 1)
    print("OK PaintMiddle vis clamp")

# Any remaining bare ROWS or GROUPS identifiers?
import re
bad = []
for m in re.finditer(r"\bROWS\b|\bGROUPS\b", t):
    # allow ROWS_MAX GROUPS_MAX comments
    line_start = t.rfind("\n", 0, m.start()) + 1
    line = t[line_start : t.find("\n", m.start())]
    if "ROWS_MAX" in line or "GROUPS_MAX" in line or "seed" in line:
        continue
    if "ROWS" == m.group(0) or "GROUPS" == m.group(0):
        if "ROWS_MAX" not in line and "GROUPS_MAX" not in line:
            bad.append((line.strip(), m.start()))
print("remaining ROWS/GROUPS refs:", bad[:10])

p.write_bytes(t.replace("\n", "\r\n").encode("utf-8"))
print("fixed", p)
