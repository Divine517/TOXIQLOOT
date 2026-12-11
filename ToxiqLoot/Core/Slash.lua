local _, ns = ...

SLASH_TOXIQLOOT1 = "/toxiqloot"
SLASH_TOXIQLOOT2 = "/tox"
SLASH_TOXIQLOOT3 = "/tl"

SlashCmdList.TOXIQLOOT = function()
  if ns.UI then
    ns.UI:Toggle()
  else
    print("|cff33ff99TOXIQ|rLOOT: Fenster fehlt")
  end
end
