# TOXIQLOOT – Qualitätsfilter entfernt, Kaufpreise, eigenes Icon (2026-11-22)

Backup vorher: `_backup_ui_preise_icon_2026-11-22\`. Modell: Claude Opus.

**INGAME: UNKNOWN** – alle Ergebnisse stammen aus Offline-Smokes (lupa, Lua 5.1, WoW-API gemockt). Nicht im Spiel geprüft.

## A – „Alle Qualitäten“ entfernt

- `UI/Main-nav3-dyn.lua`: Button `fq` / `frame.filterQuality` mit OnClick-Zyklus, `UI:UpdateFilterLabel` und beide Aufrufe sowie `q=` in `/tox debug` entfernt. „Zurücksetzen“ (`frame.filterReset`) sitzt jetzt direkt rechts neben „← Zurück“ (Itemansicht) bzw. am Anfang der Filterleiste (Gruppenansicht).
- `Services/Filter.lua`: `quality` aus `DefaultFilters`, `SanitizeFilters`, `FiltersActive` und `PassFilter` entfernt. Ein alter gespeicherter `filters.quality`-Schlüssel wird beim nächsten `SanitizeFilters` (Login bzw. jedes `RefreshItems`) still verworfen; SavedVariables bleiben gültig.
- Slot-/Typ-Filterlogik und „Zurücksetzen“ bleiben. Kein Ersatz-Qualitätsknopf. `Core/Slash.lua`: nur der Ausgabetext von `/tox resetfilters`.
- Unverändert: Navigation-3.0-Kern (ensureMid, midRows, PaintMiddle, SelectEntry, Spalten), `Services/Faction.lua`, `Core/Settings.lua`, Rezeptquellen.

## B – Kaufpreise

**Daten:** `Data/VendorBuyPrices_v1.lua` (neu, Generator `tools/build_vendor_buy_prices_2026_11_22.py`) aus Tradebook `CommunityVendors.lua` (MIT, Decoupled Lane Studio; Attribution in Datei und TOC).

- `p` ist Kupfer (geprüft: 531 von 548 Preisen stimmen exakt mit dem Wago-`ItemSparse.BuyPrice` überein; 0 Preise entsprechen nur dem Verkaufspreis).
- `c="currency:3402:N"` ist Händlergunst (Merchant's Favor), identisch mit `fv=` aus `RecipeSourceDetails_v1.lua` (z. B. Rezeptgegenstand 233998: beide 240).
- Pro Item: `copper` bei einheitlichem Preis, sonst `copperMin`/`copperMax` (Ruf-Rabatte). Gunst analog (`favor`). `n` = Anzahl Händler.
- Behalten: nur Items, die in TOXIQLOOT-Daten (Data/, DB/) vorkommen, oder Tradebook-Rezeptgegenstände: 861 Items (418 Einzelpreis, 131 Spanne, 312 Gunst); 426 nicht referenzierte Händler-Items verworfen.
- Keine Ehren-/Abzeichenpreise (keine belegten Daten). Kein `GetSellPrice` / Verkaufspreis irgendwo.

**Service:** `Services/BuyPrice.lua` (neu)

- `ns:GetItemBuyPriceText(itemId)` → Münz-Text (`GetCoinTextureString` per pcall, sonst `12g 50s 50k` farbig), Spanne kompakt als „ab X“; nil ohne Preis.
- `ns:GetRecipeBuyPriceText(spellId)` → Preis des Rezeptgegenstands (ProfessionDB → RecipeSourceDetails `ri` → Tradebook RecipeItems), sonst `fv` als „240 Gunst“; nil sonst.
- Tooltip-Varianten mit voller Spanne „X – Y (n Händler)“.

**UI:** Preis-Maler als Nachlauf in der bestehenden `PaintItems`-Hülle (ganz am Dateiende, Kern unberührt). Itemzeile: `Name …… Preis   Drop% ★` – Name und Quellzeile enden links vom Preis (abgeschnitten statt überlappend). Rezeptzeile: Preis unten rechts in der Fundort-Zeile. Tooltip erhält eine Zeile „Kaufpreis: …“. Suche/Favoriten/Loot nutzen denselben Painter. Fraktionsblick verändert keine Preise (Preis ist Item-Eigenschaft).

**Abdeckung (alle Kategorien, eindeutige IDs):**

| | gesamt | mit Preis | ohne |
|---|---|---|---|
| Item-Zeilen | 4965 | 119 | 4846 |
| Rezept-Zeilen | 2526 | 490 | 2036 |

**Beispiele:**

| ID | Art | Anzeige |
|---|---|---|
| Item 85 | einheitlich (3 Händler) | 62k |
| Item 2423 | einheitlich | 4g 27s 70k |
| Item 159 | Spanne (116 Händler) | ab 23k (Tooltip 23k – 25k) |
| Item 922 | Spanne (14 Händler) | ab 1g 8s 35k (bis 1g 20s 38k) |
| Item 18832 / 16800 | Raid-Drop | kein Preis |
| Rezept 1213622 | `fv` | 240 Gunst |
| Rezept 2542 | Rezeptgegenstand 2697 | 4s |
| Rezept 2149 | Lehrer | kein Preis |

## C – Icon

- `tools/build_icon_tga_2026_11_22.py` (PIL): PNG 499×488 mittig auf 488×488 gecroppt; äußerer schwarzer Hintergrund per Flood-Fill vom Rand transparent (Schwelle max(RGB) ≤ 22, weicher Rand bis 48; Flood betritt die Scheibe innerhalb des Rings nicht → Motiv, grüner Rauch und Krone bleiben). 31 % transparent, 0 transparente Pixel im Innenbereich.
- `Media/TOXIQLOOT_Icon.tga` 64×64, unkomprimiertes 32-Bit-TGA (Typ 2) · `Media/TOXIQLOOT_Icon_128.tga` 128×128 · `Media/TOXIQLOOT_Icon.png` 64×64.
- `Core/Minimap.lua`: `SetTexture("Interface\\AddOns\\TOXIQLOOT\\Media\\TOXIQLOOT_Icon")`, `SetTexCoord(0, 1, 0, 1)`. Tooltip „TOXIQLOOT“, Klick/Drag/Position unverändert.
- Beide TOCs: `## IconTexture: Interface\AddOns\TOXIQLOOT\Media\TOXIQLOOT_Icon`.

## D – Prüfungen

| Prüfung | Projekt | Install |
|---|---|---|
| `smoke_nav3_repair_2026_11_22` | checks=152 fails=0 | checks=152 fails=0 |
| `smoke_fraktionen_2026_11_22` | checks=96 fails=0 (+ NAV3 A/H 152/0) | gleich |
| `smoke_rezeptquellen_2026_11_22` | checks=2532 fails=0 | gleich |
| `smoke_ui_preise_icon_2026_11_22` (neu) | Lua 24/0, Py 12/0 | gleich |

Der neue Smoke prüft: `frame.filterQuality` und `UpdateFilterLabel` fehlen, alte `quality`-Keys wirkungslos, Slotfilter aktiv; `GetSellPrice` nie aufgerufen und in keiner Datei verwendet; Stichproben (Tabelle B); Favoritenzeile 159 mit Preis, 18832 ohne; Enchanting-Rezeptzeile 1213622 mit „240 Gunst“; Minimap-Pfad, TexCoord, TOC-IconTexture, TGA-Header; Abgleich mit ItemSparse Buy/Sell.

Diff `UI/Main-nav3-dyn.lua` gegen Backup: +60 / −36 Zeilen (6 Hunks: Filterleiste, SetRightMode, RefreshItems, PaintItems, DebugDump, Preis-Nachlauf am Dateiende).

Install-Sync nach `E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\TOXIQLOOT\`: 14 Dateien, SHA-256 identisch (0 Abweichungen).

## E – Dateien

Neu: `Data/VendorBuyPrices_v1.lua`, `Services/BuyPrice.lua`, `Media/TOXIQLOOT_Icon.tga`, `Media/TOXIQLOOT_Icon_128.tga`, `Media/TOXIQLOOT_Icon.png`, `tools/build_vendor_buy_prices_2026_11_22.py`, `tools/vendor_buy_prices_2026_11_22.json`, `tools/build_icon_tga_2026_11_22.py`, `tools/smoke_ui_preise_icon_2026_11_22.py`, `tools/_probe_vendor_prices_2026_11_22.py`, dieses Dokument.

Geändert (minimal): `UI/Main-nav3-dyn.lua`, `Services/Filter.lua`, `Core/Minimap.lua`, `Core/Slash.lua` (ein Text), `TOXIQLOOT.toc` + `TOXIQLOOT_Forever.toc` (IconTexture, 2 Dateien, Attribution).

Offen / ingame zu prüfen: Darstellung von `GetCoinTextureString` in Forever, Sitz des runden Icons im Minimap-Rahmen, Breite langer Namen neben Preis + Drop%. Locale-Schlüssel `QUALITY`/`QUALITY_ALL` in `Locale/deDE.lua` bleiben ungenutzt liegen (harmlos).
