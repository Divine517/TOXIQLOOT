--[[ German UI strings for TOXIQLOOT (addon chrome only). ]]
local _, ns = ...
ns.L = ns.L or {}
local L = ns.L

L.SEARCH_PH = "Gegenstände suchen…"
L.SELECT = "Auswählen"
L.PICK_ENTRY = "Eintrag wählen"
L.ALL_GROUPS = "Alle Gruppen"
L.BACK = "← Zurück"
L.QUALITY = "Qualität"
L.QUALITY_ALL = "Alle Qualitäten"
L.RESET = "Zurücksetzen"
L.CONFIRMED = "Bestätigt"
L.INCOMPLETE = "Unvollständig"
L.UNCONFIRMED = "Nicht bestätigt"
L.ITEMS = "Gegenstände"
L.NO_ENTRIES = "Keine Einträge"
L.NO_GROUPS = "Keine Untergruppen"
L.SUBTITLE = "Forever · eigenständig"
L.FILTER_ACTIVE = "Filter aktiv"
L.CLICK_MATS = "Klicken: Materialien / Ergebnis"
L.PROF_DETAIL = "Rezept-Details"
L.RECIPE_SOURCE_UNKNOWN = "Rezeptfundort: unbekannt / Lehrer"
L.RECIPE_TRAINER = "Typischerweise Berufslehrer / bereits bekannt"

function ns:LText(key, fallback)
  if ns.L and ns.L[key] then return ns.L[key] end
  return fallback or key
end
