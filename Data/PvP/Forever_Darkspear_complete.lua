--[[
  TOXIQLOOT data – Darkspear-Räuber
  Herkunft der ID-Auswahl: ForeverDB deDE Itemnamen (Namensabgleich) + frühere TOXIQLOOT-IDs.
  Übernommen wurden nur Item-IDs, keine ForeverDB-Datensätze/Texte.
  Verifikation 2026-11-23: 12/13 IDs in Forever ItemSparse 1.60.1.70790;
  272063 fehlt in ItemSparse, belegt in Spyglass MIT pvp/darkspear_islands.lua
  (Darkspear Raider's Cloak, Honored Horde). Kategorien und IDs unverändert belassen.
  Siehe docs/forever_pvp_id_verify_2026-11-23.json. No invented IDs.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "Forever_Darkspear",
  category = "pvp",
  name = "Darkspear-Räuber",
  status = "unconfirmed",
  source = "ForeverDB deDE name-match (IDs only) + Forever ItemSparse/Spyglass verify 2026-11-23",
  groups = {
    {
      id = "vendor",
      name = "PvP-Händler / Belohnungen",
      status = "unconfirmed",
      items = {
        { itemId = 4132, status = "confirmed" }, -- Armsplinte der Darkspear
        { itemId = 4133, status = "confirmed" }, -- Manschetten der Darkspear
        { itemId = 4136, status = "confirmed" }, -- Stiefel der Darkspear
        { itemId = 4137, status = "confirmed" }, -- Schuhe der Darkspear
        { itemId = 18146, status = "confirmed" }, -- Trollmojo der Darkspear
        { itemId = 20495, status = "confirmed" }, -- Kaugummikugel der Darkspear
        { itemId = 272059, status = "unconfirmed" },
        { itemId = 272061, status = "unconfirmed" },
        { itemId = 272063, status = "unconfirmed" }, -- Sparse miss; Spyglass Darkspear Raider's Cloak
        { itemId = 272068, status = "unconfirmed" },
        { itemId = 272069, status = "unconfirmed" },
        { itemId = 272070, status = "unconfirmed" },
        { itemId = 272071, status = "unconfirmed" },
      },
    },
  },
})
