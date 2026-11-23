--[[
  TOXIQLOOT data – Expeditionskorps von Theramore
  Herkunft der ID-Auswahl: ForeverDB deDE Itemnamen (Namensabgleich) + frühere TOXIQLOOT-IDs.
  Übernommen wurden nur Item-IDs, keine ForeverDB-Datensätze/Texte.
  Verifikation 2026-11-23: 10/21 IDs in Forever ItemSparse 1.60.1.70790;
  10 weitere (271948–51, 271953–54, 271956–57, 271959, 272957) Sparse fehlt,
  belegt in Spyglass MIT pvp/darkspear_islands.lua (Theramore Exalted Alliance).
  279825: weder ItemSparse noch Spyglass Darkspear Islands; in Alcaz-Dungeonliste
  vorhanden – Theramore-Händlerzuordnung ungesichert; Eintrag belassen (unconfirmed).
  Kategorien und IDs unverändert. Siehe docs/forever_pvp_id_verify_2026-11-23.json.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "Forever_Theramore",
  category = "pvp",
  name = "Expeditionskorps von Theramore",
  status = "unconfirmed",
  source = "ForeverDB deDE name-match (IDs only) + Forever ItemSparse/Spyglass verify 2026-11-23",
  groups = {
    {
      id = "vendor",
      name = "PvP-Händler / Belohnungen",
      status = "unconfirmed",
      items = {
        { itemId = 5078, status = "confirmed" }, -- Medaille von Theramore
        { itemId = 5896, status = "confirmed" }, -- Medaillon der Wache von Theramore
        { itemId = 271908, status = "unconfirmed" },
        { itemId = 271909, status = "unconfirmed" },
        { itemId = 271910, status = "unconfirmed" },
        { itemId = 271940, status = "unconfirmed" },
        { itemId = 271941, status = "unconfirmed" },
        { itemId = 271945, status = "unconfirmed" },
        { itemId = 271946, status = "unconfirmed" },
        { itemId = 271948, status = "unconfirmed" }, -- Sparse miss; Spyglass Theramore Gloves
        { itemId = 271949, status = "unconfirmed" },
        { itemId = 271950, status = "unconfirmed" },
        { itemId = 271951, status = "unconfirmed" },
        { itemId = 271953, status = "unconfirmed" },
        { itemId = 271954, status = "unconfirmed" },
        { itemId = 271955, status = "unconfirmed" },
        { itemId = 271956, status = "unconfirmed" },
        { itemId = 271957, status = "unconfirmed" },
        { itemId = 271959, status = "unconfirmed" },
        { itemId = 272957, status = "unconfirmed" },
        { itemId = 279825, status = "unconfirmed" }, -- ungesichert: Alcaz loot; not Sparse/Spyglass DS
      },
    },
  },
})
