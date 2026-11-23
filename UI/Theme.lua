--[[ Modern palette inspired by Forever Leveling BiS Modern (look only; no BiS code). ]]
local _, ns = ...
local T = {}
ns.Theme = T

T.WINDOW = { 0.059, 0.067, 0.082 }
T.TRACK  = { 0.035, 0.039, 0.050 }
T.CARD   = { 0.082, 0.094, 0.118 }
T.SURFACE= { 0.125, 0.141, 0.173 }
T.RAISED = { 0.165, 0.184, 0.224 }
T.BORDER = { 0.20, 0.22, 0.26 }
T.TITLE  = { 0.91, 0.77, 0.35 }
T.ACCENT = { 0.20, 1.00, 0.60 }
T.DIM    = { 0.60, 0.63, 0.68 }
T.TEXT   = { 0.92, 0.93, 0.95 }
T.WARN   = { 1.00, 0.75, 0.30 }
T.BAD    = { 0.91, 0.38, 0.42 }

ns.QUALITY_COLORS = {
  [0] = { 0.62, 0.62, 0.62 },
  [1] = { 1, 1, 1 },
  [2] = { 0.12, 1, 0 },
  [3] = { 0, 0.44, 0.87 },
  [4] = { 0.64, 0.21, 0.93 },
  [5] = { 1, 0.5, 0 },
}
ns.QUALITY_HEX = {
  [0] = "|cff9d9d9d", [1] = "|cffffffff", [2] = "|cff1eff00",
  [3] = "|cff0070dd", [4] = "|cffa335ee", [5] = "|cffff8000",
}

T.BACKDROP = {
  bgFile = "Interface\\Buttons\\WHITE8x8",
  edgeFile = "Interface\\Buttons\\WHITE8x8",
  edgeSize = 1,
}

function T.Paint(frame, color, alpha)
  if not frame or not frame.SetBackdrop then return end
  frame:SetBackdrop(T.BACKDROP)
  frame:SetBackdropColor(color[1], color[2], color[3], alpha or color[4] or 1)
  frame:SetBackdropBorderColor(T.BORDER[1], T.BORDER[2], T.BORDER[3], 1)
end

function T.Text(fs, color)
  if fs then fs:SetTextColor(color[1], color[2], color[3], color[4] or 1) end
end
