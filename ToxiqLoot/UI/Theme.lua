local _, ns = ...

local T = {}
ns.Theme = T

T.WINDOW = { 0.045, 0.050, 0.062 }
T.TRACK = { 0.028, 0.031, 0.040 }
T.CARD = { 0.070, 0.080, 0.102 }
T.SURFACE = { 0.110, 0.125, 0.155 }
T.RAISED = { 0.145, 0.165, 0.200 }
T.BORDER = { 0.22, 0.25, 0.30 }
T.BORDER_SOFT = { 0.16, 0.18, 0.22 }
T.TITLE = { 0.93, 0.80, 0.38 }
T.ACCENT = { 0.20, 1.00, 0.60 }
T.DIM = { 0.55, 0.58, 0.64 }
T.TEXT = { 0.94, 0.95, 0.97 }
T.PROOF = { 1.00, 0.92, 0.20 }
T.HOVER = { 1, 1, 1, 0.07 }
T.SELECTED = { 1, 1, 1, 0.11 }

T.BACKDROP = {
  bgFile = "Interface\\Buttons\\WHITE8x8",
  edgeFile = "Interface\\Buttons\\WHITE8x8",
  edgeSize = 1,
}

function T.Paint(frame, color, alpha)
  frame:SetBackdrop(T.BACKDROP)
  frame:SetBackdropColor(color[1], color[2], color[3], alpha or 1)
  frame:SetBackdropBorderColor(T.BORDER[1], T.BORDER[2], T.BORDER[3], 1)
end

function T.Color(font, color)
  font:SetTextColor(color[1], color[2], color[3], color[4] or 1)
end
