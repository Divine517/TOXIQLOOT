# Phase 4 + 5 Umsetzung (2026-11-30)

## Phase 4
- `Services/ItemRowAside_v1.lua` – Drop% oder Kurzquelle in Hauptzeile
- Nav3 nutzt Aside; Boss ohne verified Binding → Unbekannt
- Expand-Dedup wenn Aside === erste Drop-Zeile

## Phase 5
- `Services/Items_AuctionBrowse_v1.lua` – AH BrowseName + Suche bei offenem AuctionFrame
- `Services/Items_ChatLink.lua` – kein `ChatFrame_OpenChat` über offenem AH
- `Services/Profession_CreatedIndex_v1.lua` – Created-Item → Spell
- Mats: Klick → Addon-Suche, Shift → Link/AH; Ctrl auf Item → Mats
- Hinweis in Mats-Untertitel

## Smoke
`tools/smoke_phase45_2026_11_30.py` → PASS  
Sync: `_forever_\Interface\AddOns\TOXIQLOOT`
