--[[
  TOXIQLOOT – Darkspear-Räuber
  Source: Wowhead Forever DE faction=2798 g_listviews.items (2026-12-01).
  52 item IDs; grouped by reputation standing. No invented IDs.
  Classic name-match junk removed. Vendor ref: Creeg Bothunk.
]]

local R = TOXIQLOOT.Registry
R:Add({
  id = "Forever_Darkspear",
  category = "pvp",
  name = "Darkspear-Räuber",
  status = "confirmed",
  source = "Wowhead Forever DE faction=2798 items listview 2026-12-01",
  groups = {
    {
      id = "freundlich",
      name = "Freundlich",
      status = "confirmed",
      items = {
        { itemId = 272059, status = "confirmed" }, -- Voodoosiegel der Darkspear (St. 33)
        { itemId = 272062, status = "confirmed" }, -- Siegel des unerbittlichen Räubers (St. 33)
        { itemId = 272060, status = "confirmed" }, -- Siegel des unerbittlichen Räubers (St. 48)
        { itemId = 272061, status = "confirmed" }, -- Voodoosiegel der Darkspear (St. 48)
      },
    },
    {
      id = "wohlwollend",
      name = "Wohlwollend",
      status = "confirmed",
      items = {
        { itemId = 272067, status = "confirmed" }, -- Band des Aufrührers (St. 28)
        { itemId = 272071, status = "confirmed" }, -- Siegelring der Darkspear (St. 28)
        { itemId = 272075, status = "confirmed" }, -- Schutzanhänger der Darkspear (St. 28)
        { itemId = 272078, status = "confirmed" }, -- Umhang des Darkspear-Räubers (St. 28)
        { itemId = 272066, status = "confirmed" }, -- Band des Aufrührers (St. 38)
        { itemId = 272070, status = "confirmed" }, -- Siegelring der Darkspear (St. 38)
        { itemId = 272074, status = "confirmed" }, -- Schutzanhänger der Darkspear (St. 38)
        { itemId = 272077, status = "confirmed" }, -- Umhang des Darkspear-Räubers (St. 38)
        { itemId = 272065, status = "confirmed" }, -- Band des Aufrührers (St. 48)
        { itemId = 272069, status = "confirmed" }, -- Siegelring der Darkspear (St. 48)
        { itemId = 272073, status = "confirmed" }, -- Schutzanhänger der Darkspear (St. 48)
        { itemId = 272076, status = "confirmed" }, -- Umhang des Darkspear-Räubers (St. 48)
        { itemId = 272063, status = "confirmed" }, -- Umhang des Darkspear-Räubers (St. 58)
        { itemId = 272064, status = "confirmed" }, -- Band des Aufrührers (St. 58)
        { itemId = 272068, status = "confirmed" }, -- Siegelring der Darkspear (St. 58)
        { itemId = 272072, status = "confirmed" }, -- Schutzanhänger der Darkspear (St. 58)
      },
    },
    {
      id = "respektvoll",
      name = "Respektvoll",
      status = "confirmed",
      items = {
        { itemId = 272082, status = "confirmed" }, -- Schnitter des Darkspear-Räubers (St. 28)
        { itemId = 272086, status = "confirmed" }, -- Zauberklinge des Darkspear-Aufrührers (St. 28)
        { itemId = 272090, status = "confirmed" }, -- Foliant der Darkspear-Prophezeiung (St. 28)
        { itemId = 272094, status = "confirmed" }, -- Keule des Darkspear-Scharmützlers (St. 28)
        { itemId = 272081, status = "confirmed" }, -- Schnitter des Darkspear-Räubers (St. 38)
        { itemId = 272085, status = "confirmed" }, -- Zauberklinge des Darkspear-Aufrührers (St. 38)
        { itemId = 272089, status = "confirmed" }, -- Foliant der Darkspear-Prophezeiung (St. 38)
        { itemId = 272093, status = "confirmed" }, -- Keule des Darkspear-Scharmützlers (St. 38)
        { itemId = 272080, status = "confirmed" }, -- Schnitter des Darkspear-Räubers (St. 48)
        { itemId = 272084, status = "confirmed" }, -- Zauberklinge des Darkspear-Aufrührers (St. 48)
        { itemId = 272088, status = "confirmed" }, -- Foliant der Darkspear-Prophezeiung (St. 48)
        { itemId = 272092, status = "confirmed" }, -- Keule des Darkspear-Scharmützlers (St. 48)
        { itemId = 272079, status = "confirmed" }, -- Schnitter des Darkspear-Räubers (St. 58)
        { itemId = 272083, status = "confirmed" }, -- Zauberklinge des Darkspear-Aufrührers (St. 58)
        { itemId = 272087, status = "confirmed" }, -- Foliant der Darkspear-Prophezeiung (St. 58)
        { itemId = 272091, status = "confirmed" }, -- Keule des Darkspear-Scharmützlers (St. 58)
      },
    },
    {
      id = "ehrfuerchtig",
      name = "Ehrfürchtig",
      status = "confirmed",
      items = {
        { itemId = 276502, status = "confirmed" }, -- Wappenrock der Darkspear
        { itemId = 272096, status = "confirmed" }, -- Räuberstulpen (St. 50)
        { itemId = 272098, status = "confirmed" }, -- Räuberhandlappen (St. 50)
        { itemId = 272100, status = "confirmed" }, -- Räuberhandschuhe (St. 50)
        { itemId = 272102, status = "confirmed" }, -- Räuberhandschützer (St. 50)
        { itemId = 272095, status = "confirmed" }, -- Räuberstulpen (St. 60)
        { itemId = 272097, status = "confirmed" }, -- Räuberhandlappen (St. 60)
        { itemId = 272099, status = "confirmed" }, -- Räuberhandschuhe (St. 60)
        { itemId = 272101, status = "confirmed" }, -- Räuberhandschützer (St. 60)
        { itemId = 272103, status = "confirmed" }, -- Schulterpolster der Darkspear (St. 60)
        { itemId = 272104, status = "confirmed" }, -- Schultern der Darkspear (St. 60)
        { itemId = 272105, status = "confirmed" }, -- Schulterstücke der Darkspear (St. 60)
        { itemId = 272106, status = "confirmed" }, -- Schulterklappen der Darkspear (St. 60)
        { itemId = 272107, status = "confirmed" }, -- Mantelung der Darkspear (St. 60)
        { itemId = 272108, status = "confirmed" }, -- Schiftung der Darkspear (St. 60)
        { itemId = 272958, status = "confirmed" }, -- Schulterschutz der Darkspear (St. 60)
      },
    },
  },
})
