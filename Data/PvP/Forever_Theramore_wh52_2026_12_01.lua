--[[
  TOXIQLOOT – Expeditionskorps von Theramore
  Source: Wowhead Forever DE faction=2799 g_listviews.items (2026-12-01).
  52 item IDs; grouped by reputation standing. No invented IDs.
  Classic name-match junk removed. Vendor ref: Bryanna Embreeze.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "Forever_Theramore",
  category = "pvp",
  name = "Expeditionskorps von Theramore",
  status = "confirmed",
  source = "Wowhead Forever DE faction=2799 items listview 2026-12-01",
  groups = {
    {
      id = "freundlich",
      name = "Freundlich",
      status = "confirmed",
      items = {
        { itemId = 271904, status = "confirmed" }, -- Glückssiegel des Freiwilligen (St. 33)
        { itemId = 271905, status = "confirmed" }, -- Angereichertes Siegel (St. 33)
        { itemId = 271903, status = "confirmed" }, -- Angereichertes Siegel (St. 48)
        { itemId = 271906, status = "confirmed" }, -- Glückssiegel des Freiwilligen (St. 48)
      },
    },
    {
      id = "wohlwollend",
      name = "Wohlwollend",
      status = "confirmed",
      items = {
        { itemId = 271911, status = "confirmed" }, -- Siegelring von Theramore (St. 28)
        { itemId = 271916, status = "confirmed" }, -- Militantenband (St. 28)
        { itemId = 271920, status = "confirmed" }, -- Siegel der Expedition (St. 28)
        { itemId = 271923, status = "confirmed" }, -- Cape des Expeditionskorps (St. 28)
        { itemId = 271910, status = "confirmed" }, -- Siegelring von Theramore (St. 38)
        { itemId = 271915, status = "confirmed" }, -- Militantenband (St. 38)
        { itemId = 271919, status = "confirmed" }, -- Siegel der Expedition (St. 38)
        { itemId = 271922, status = "confirmed" }, -- Cape des Expeditionskorps (St. 38)
        { itemId = 271909, status = "confirmed" }, -- Siegelring von Theramore (St. 48)
        { itemId = 271914, status = "confirmed" }, -- Militantenband (St. 48)
        { itemId = 271918, status = "confirmed" }, -- Siegel der Expedition (St. 48)
        { itemId = 271921, status = "confirmed" }, -- Cape des Expeditionskorps (St. 48)
        { itemId = 271907, status = "confirmed" }, -- Cape des Expeditionskorps (St. 58)
        { itemId = 271908, status = "confirmed" }, -- Siegelring von Theramore (St. 58)
        { itemId = 271913, status = "confirmed" }, -- Militantenband (St. 58)
        { itemId = 271917, status = "confirmed" }, -- Siegel der Expedition (St. 58)
      },
    },
    {
      id = "respektvoll",
      name = "Respektvoll",
      status = "confirmed",
      items = {
        { itemId = 271927, status = "confirmed" }, -- Unverwüstliche Schneide der Rebellen (St. 28)
        { itemId = 271931, status = "confirmed" }, -- Zauberklinge des klugen Expeditionskorps (St. 28)
        { itemId = 271935, status = "confirmed" }, -- Manifest des Aufrührers (St. 28)
        { itemId = 271939, status = "confirmed" }, -- Gezackter Streitkolben des Guerillas (St. 28)
        { itemId = 271926, status = "confirmed" }, -- Unverwüstliche Schneide der Rebellen (St. 38)
        { itemId = 271930, status = "confirmed" }, -- Zauberklinge des klugen Expeditionskorps (St. 38)
        { itemId = 271934, status = "confirmed" }, -- Manifest des Aufrührers (St. 38)
        { itemId = 271938, status = "confirmed" }, -- Gezackter Streitkolben des Guerillas (St. 38)
        { itemId = 271925, status = "confirmed" }, -- Unverwüstliche Schneide der Rebellen (St. 48)
        { itemId = 271929, status = "confirmed" }, -- Zauberklinge des klugen Expeditionskorps (St. 48)
        { itemId = 271933, status = "confirmed" }, -- Manifest des Aufrührers (St. 48)
        { itemId = 271937, status = "confirmed" }, -- Gezackter Streitkolben des Guerillas (St. 48)
        { itemId = 271924, status = "confirmed" }, -- Unverwüstliche Schneide der Rebellen (St. 58)
        { itemId = 271928, status = "confirmed" }, -- Zauberklinge des klugen Expeditionskorps (St. 58)
        { itemId = 271932, status = "confirmed" }, -- Manifest des Aufrührers (St. 58)
        { itemId = 271936, status = "confirmed" }, -- Gezackter Streitkolben des Guerillas (St. 58)
      },
    },
    {
      id = "ehrfuerchtig",
      name = "Ehrfürchtig",
      status = "confirmed",
      items = {
        { itemId = 276504, status = "confirmed" }, -- Wappenrock von Theramore
        { itemId = 271941, status = "confirmed" }, -- Stulpen von Theramore (St. 50)
        { itemId = 271946, status = "confirmed" }, -- Handwickel von Theramore (St. 50)
        { itemId = 271949, status = "confirmed" }, -- Handschuhe von Theramore (St. 50)
        { itemId = 271951, status = "confirmed" }, -- Handschützer von Theramore (St. 50)
        { itemId = 271940, status = "confirmed" }, -- Stulpen von Theramore (St. 60)
        { itemId = 271945, status = "confirmed" }, -- Handwickel von Theramore (St. 60)
        { itemId = 271948, status = "confirmed" }, -- Handschuhe von Theramore (St. 60)
        { itemId = 271950, status = "confirmed" }, -- Handschützer von Theramore (St. 60)
        { itemId = 271953, status = "confirmed" }, -- Schulterpolster von Theramore (St. 60)
        { itemId = 271954, status = "confirmed" }, -- Schultern von Theramore (St. 60)
        { itemId = 271955, status = "confirmed" }, -- Schulterstücke von Theramore (St. 60)
        { itemId = 271956, status = "confirmed" }, -- Schulterklappen von Theramore (St. 60)
        { itemId = 271957, status = "confirmed" }, -- Mantelung von Theramore (St. 60)
        { itemId = 271959, status = "confirmed" }, -- Schiftung von Theramore (St. 60)
        { itemId = 272957, status = "confirmed" }, -- Schulterschützer von Theramore (St. 60)
      },
    },
  },
})
