local _, ns = ...

local T = {}
ns.Theme = T

-- warm = bisheriges Gold/Gruen; cool = Forever-Leveling-BiS-nah (Standard)
local PALETTES = {
  warm = {
    WINDOW = { 0.045, 0.050, 0.062 },
    TRACK = { 0.028, 0.031, 0.040 },
    CARD = { 0.070, 0.080, 0.102 },
    SURFACE = { 0.110, 0.125, 0.155 },
    RAISED = { 0.145, 0.165, 0.200 },
    BORDER = { 0.22, 0.25, 0.30 },
    BORDER_SOFT = { 0.16, 0.18, 0.22 },
    TITLE = { 0.93, 0.80, 0.38 },
    ACCENT = { 0.20, 1.00, 0.60 },
    DIM = { 0.55, 0.58, 0.64 },
    TEXT = { 0.94, 0.95, 0.97 },
    PROOF = { 1.00, 0.92, 0.20 },
    HOVER = { 1, 1, 1, 0.07 },
    SELECTED = { 1, 1, 1, 0.11 },
  },
  cool = {
    WINDOW = { 0.059, 0.067, 0.082 },
    TRACK = { 0.035, 0.039, 0.050 },
    CARD = { 0.082, 0.094, 0.118 },
    SURFACE = { 0.125, 0.141, 0.173 },
    RAISED = { 0.165, 0.184, 0.224 },
    BORDER = { 0.20, 0.22, 0.26 },
    BORDER_SOFT = { 0.14, 0.16, 0.20 },
    TITLE = { 0.78, 0.84, 0.92 },
    ACCENT = { 0.30, 0.85, 0.88 },
    DIM = { 0.60, 0.63, 0.68 },
    TEXT = { 0.94, 0.95, 0.97 },
    PROOF = { 0.85, 0.90, 0.55 },
    HOVER = { 1, 1, 1, 0.06 },
    SELECTED = { 0.30, 0.85, 0.88, 0.14 },
  },
}

T.BACKDROP = {
  bgFile = "Interface\\Buttons\\WHITE8x8",
  edgeFile = "Interface\\Buttons\\WHITE8x8",
  edgeSize = 1,
}

function T.Apply(name)
  local palette = PALETTES[name] or PALETTES.cool
  for key, value in pairs(palette) do
    T[key] = value
  end
  T.name = PALETTES[name] and name or "cool"
end

T.Apply("cool")

function T.Paint(frame, color, alpha)
  frame:SetBackdrop(T.BACKDROP)
  frame:SetBackdropColor(color[1], color[2], color[3], alpha or 1)
  frame:SetBackdropBorderColor(T.BORDER[1], T.BORDER[2], T.BORDER[3], 1)
end

function T.Color(font, color)
  font:SetTextColor(color[1], color[2], color[3], color[4] or 1)
end
