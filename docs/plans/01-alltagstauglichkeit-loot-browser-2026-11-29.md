# Plan 01 – Alltagstauglichkeit Loot-Browser (TOXIQLOOT 1.1.2)

## Primary goal

Ein Spieler öffnet TOXIQLOOT, findet Loot/Rezepte schnell, **liest Stufe und Quelle in der Zeile**, kann **Items zuverlässig in den Chat linken**, und verliert sich nicht in leeren Filtern – ohne Richtung Forever Leveling BiS (Scores/Weights) abzudriften.

---

## Phase 0: Documentation Discovery

**How this serves the primary goal:** Damit Umsetzung bestehende Chatlink-/Filter-/Nav3-Muster kopiert statt neu erfindet und bekannte Forever-Fallen (gefälschte Links, ItemLevel≠RequiredLevel) nicht wiederholt.

### Sources consulted

| Quelle | Was |
|---|---|
| `UI/Main-nav3-dyn.lua` | Live-UI (einzige TOC-Main): mats, rows, filters, favourites |
| `Services/Items_ChatLink.lua` | Authentische Insert*-APIs |
| `Services/Items.lua` | `ItemMeta` – minLevel derzeit verworfen (`_`) |
| `Services/Filter.lua` + `Services/Faction.lua` | Filterkette |
| `Services/CraftableSets.lua` + `Data/Crafting/CraftableSets_v1.lua` | Variante A Sets |
| `Core/Settings.lua` | Favourites / SavedVariables |
| `docs/TOXIQLOOT-1.1.2-BOE-WELTBEUTE-STUFE40-ERGAENZUNG.md` | Stufe nur Tooltip, nicht Zeile |
| `THIRD_PARTY.md` / `AGENTS.md` | BiS nur Optik; kein Code-Copy |
| Explore-Subagent map | Chatlink/Filter/Favourites/CraftableSets Zeilen |

### Allowed APIs / patterns (copy these)

1. **Chatlink:** nur `ns:InsertItemChatLink` / `InsertSpellChatLink` / `InsertRecipeChatLink` (`Services/Items_ChatLink.lua` ~95–140). Nie UI-direkt `ChatEdit_InsertLink`.
2. **Mats-Zeilen:** `matsItemLine` + `bindMatsIconChat` (`Main-nav3-dyn.lua` ~1835–1920).
3. **CHATLINK vor Panel-Open** auf Listenzeilen (`Main-nav3-dyn.lua` ~395–407).
4. **Filter:** immer `ns:FilterRows` (Faction-Wrapper bleibt).
5. **Favourites:** `ToggleFavourite` / `FavouriteRows` (`Core/Settings.lua`).
6. **Sets:** nur Kategorie `craftablesets` (Variante A) – nicht zurück in Beruf-Mid-Nav.

### Anti-patterns

- Gefälschte `|Hitem:…::::::::80|`-Links  
- `Main-nav2*` / `Main.lua` als Live-UI behandeln (nicht in TOC)  
- ItemLevel als RequiredLevel anzeigen  
- BiS-Scores / Stat-Weights einbauen  
- CraftableSets doppelte Mid-Nav-Injektion  

### Confidence / gaps

- Chatlink-Bug mats = **hoch** (Code bewiesen).  
- RequiredLevel in Zeile = **mittel** (UI fehlt; Offline-Quellen unvollständig für Weltitems).  
- Recipe↔Item Deep-Links = **mittel** (Services existieren stückweise, keine UX).  
- Wishlist 2.0 Scope = **bewusst grob** bis Phase 7 kürzt.

---

## Phase 1: Chat-Links Mats-Fenster (P0)

**How this serves the primary goal:** Ohne funktionierenden Item-Link im Detailfenster ist der Browser im Loot-Chat nutzlos – erster Alltagsblocker.

### What to implement

1. In `ShowProfessionMats` / `matsItemLine` für **Hergestellter Gegenstand**: `spellIdForChat = nil` (oder eigener Click-Pfad), Shift → **`InsertItemChatLink(createdId)`**.
2. Rezept-Scroll-Zeile und Listenzeile: Spell/Recipe-Link behalten wo sinnvoll; Produktzeile = Item.
3. **`fallbackCreatedItemId` clearen**, wenn neues Rezept kein Created-Item hat (`ShowProfessionMats` ~2064–2068; auch in `ResetItemListState`).
4. Optional klarstellen: Listen-Shift auf Craft mit Created-Item → Item bevorzugen (Leder/Schmiede); Verzauberungen ohne Item → Spell ok.

### Docs / copy from

- `Items_ChatLink.lua` `InsertItemChatLink`  
- `bindMatsIconChat` Kommentar anpassen (nicht „prefer recipe spell“ für Produktzeile)

### Verification

- [ ] Ingame: Schmiede/Leder → Mats → Shift auf Produkt → **Item-Link** im Chat  
- [ ] Shift auf Mat → weiterhin Item-Link  
- [ ] Verzauberung ohne Created → kein Geister-Item vom vorherigen Craft  
- [ ] Grep: kein neues `ChatEdit_InsertLink` außerhalb `Items_ChatLink.lua`

### Anti-pattern guards

Keine Spell-First-Logik auf der Produktzeile. Keine forged Links.

---

## Phase 2: RequiredLevel in der Loot-Zeile

**How this serves the primary goal:** Spieler sieht „ab Stufe X“ beim Scrollen – besonders Welt/BoE und Instanzen – ohne jeden Tooltip öffnen zu müssen.

### What to implement

1. `ItemMeta` (oder neuer Helper): **RequiredLevel** aus Client `GetItemInfo` 5. Rückgabewert speichern (heute `_` in `Items.lua`).
2. In `PaintItems` Item-Branch (~1685+): kompakte Stufe anzeigen (z. B. `St. 42` in DIM), nur wenn Wert > 0.
3. Wo Offline-`reqLevel` in Daten liegt (BoE-Gruppen): optional als Fallback bis Client geladen – **klar kennzeichnen** oder nur Client nutzen (Entscheidung in Phase festhalten).
4. Nicht für reine Spell-Rezeptzeilen erzwingen (dort bleibt Skillband).

### Docs / copy from

- `docs/TOXIQLOOT-1.1.2-BOE-WELTBEUTE-STUFE40-ERGAENZUNG.md` (RequiredLevel ≠ ItemLevel)  
- BoE-Sort-Docs: Stufe war Sortierschlüssel, Anzeige fehlte bewusst

### Verification

- [ ] Welt → BoE Episch/Selten: Zeilen zeigen plausible Stufen nach Item-Load  
- [ ] Stichprobe: Stufe ≠ ItemLevel bei bekannten Items  
- [ ] Rezeptzeilen unverändert Skill-Text  

### Anti-pattern guards

Kein ItemLevel als Stufe. Keine erfundenen Stufen ohne Quelle.

---

## Phase 3: Filter, die man versteht

**How this serves the primary goal:** Leere Listen durch steckengebliebene Filter sollen nicht wieder „Addon kaputt“ aussehen.

### What to implement

1. Audit UI-Filterleiste vs. `Filter.lua` / `SanitizeFilters` / `_filterFix` – welche Toggles live sind (Qualität/Slot/…).
2. Sichtbarer **aktiver Filter-Zustand** (z. B. Badge oder Button-Label), nicht nur „Zurücksetzen“.
3. Beibehalten/härten: Auto-Reset wenn Filter alles ausblendet (`RefreshItems` ~1536–1540) + klarer Print.
4. Rezepte (`spellId`) bleiben filter-passend wie heute (`Filter.lua` lässt Spells durch).

### Docs / copy from

- `Services/Filter.lua` Default/Sanitize  
- `Core/Settings.lua` `_filterFix` Migration  

### Verification

- [ ] Qualität filtern → Liste schrumpft erwartbar  
- [ ] Reset → volle Liste  
- [ ] Kein Silent-Empty ohne Hinweis  

### Anti-pattern guards

Faction-Wrapper nicht umgehen. Keine neuen Filterdimensionen „wie BiS Scores“.

---

## Phase 4: Quelle / Drop auf einen Blick

**How this serves the primary goal:** Weniger Klicks bis „woher kommt das?“ – Expand bleibt, aber die Zeile selbst trägt die Kerninfo.

### What to implement

1. Bestehende `GetDropChanceDisplay` / Fundort / `ItemAcquisition` in der **Hauptzeile** konsistent nutzen (Drop% oder Kurz-Quelle, wo vorhanden).
2. Expand-Verhalten prüfen: nicht doppelte Wand aus Text; eine klare Primärzeile + Details on expand.
3. Keine neuen Massenscrape-Quellen – nur vorhandene Bridges (Everloot/LootSources/…).

### Docs / copy from

- `Services/LootSources.lua`, `DropRates_BossScope_Safe.lua`  
- Nav3 expand/acq rows in `Main-nav3-dyn.lua`

### Verification

- [x] Instanz-Boss: Drop% oder Quelle ohne Expand erkennbar wo Daten da (Aside + BossScope_Safe)  
- [x] Expand liefert Zusatz, nicht dieselbe Zeile nochmal (Aside-Dedup)  
- [x] Code: `ItemRowAside_v1` + Nav3; Smoke `smoke_item_row_aside_v1_2026_11_30.py`

### Anti-pattern guards

Keine Wowhead-Live-Requests. Encounter≠NPC nicht vermischen.

---

## Phase 5: Rezept ↔ Item Navigation + AH aus Info-Fenstern

**How this serves the primary goal:** Vom Craft zum Gegenstand (und zurück) ohne Addon zu wechseln – Browser-Job; und aus dem kleinen Mats-/Info-Fenster denselben Gegenstand in die **AH-Browse-Suche** legen können (Alltag: Preis checken).

### What to implement

1. Mats-Fenster / Rezeptzeile: Klickpfad „zum Item in Suche/Favorit-Kontext“ oder Highlight createdItem in passender Kategorie wo indexierbar.
2. Item mit Craft-Quelle: kurzer Sprung zum Spell/Rezept-Detail (bestehende `ProfessionMats` / RecipeSource).
3. Klein halten: erst Created-Item → Suche öffnen mit Name/ID; Deep-Nav optional.
4. **AH-Browse aus kleinem Info-/Mats-Fenster:** Wenn Auktionshaus offen (Browse), Shift/Chatlink-Pfad bzw. klarer Insert so, dass der **Item-Name in `BrowseName`** landet – nicht nur Chat. Bestehende Logik in `Items_ChatLink.lua` (`auctionBrowseEditVisible` / Insert-Routing) prüfen und für Mats-/Info-Zeilen (Produkt + Mats) durchziehen; Lücken schließen wo „geht nicht“ (Fokus, Panel-Open vor CHATLINK, Spell statt Item).
5. Kein Auctionator-/TSM-Pflicht-Plugin; optional später Hook wenn API sichtbar – **Kern = Blizzard AH Browse**.

### Docs / copy from

- `ProfessionMats`, `GetRecipeItemIdForSpell`, `UI:ShowSearch`
- `Services/Items_ChatLink.lua` (AH-Browse-Routing, InsertItemChatLink)

### Verification

- [x] Craft mit Item → Klick im Mats-Fenster → Addon-Suche (`ShowSearchForItem`)  
- [x] Verzauberung ohne Item → kein Created-Klick-Pfad / Hinweiszeile bleibt  
- [x] AH offen → Shift Insert schreibt BrowseName (`Items_AuctionBrowse_v1` + ChatLink-Härtung)  
- [x] Mat-Zeile gleicher Insert-Pfad  
- [x] AH zu → Fallback Chatlink unverändert  
- [x] Ctrl auf Item-Zeile → Mats wenn `GetSpellIdForCreatedItem` greift  
- [ ] Ingame-Smoke: AH Browse + Mats-Klick (manuell)

### Anti-pattern guards

Kein zweites paralleles Nav-Modell. Keine BiS-Ranking-Sprünge. Kein Scraping; keine erfundenen Preise.

---

## Phase 6: Sets zusammen denken

**How this serves the primary goal:** Bei Herstellbaren Sets sieht man den Satz als Ganzes, nicht nur isolierte Teile.

### What to implement

1. Auf `craftablesets`-Gruppenseite: Set-Header mit Teilezahl / kurze Übersicht.
2. Optional: markieren welche Teile favourisiert sind (bestehende Favourites).
3. Variante A beibehalten – Sets bleiben eigene Hauptkategorie.

### Docs / copy from

- `Services/CraftableSets.lua`, `docs/TOXIQLOOT-1.1.2-HERSTELLBARE-SETS-PLAN-ABSCHLUSS.md`

### Verification

- [ ] Set öffnen → Teileliste + erkennbarer Set-Kontext  
- [ ] Beruf-Kategorie ohne Set-Spam  

### Anti-pattern guards

Keine Doppel-Registrierung unter Berufe + Sets.

---

## Phase 7: Wishlist die man merkt (Favoriten 1.5)

**How this serves the primary goal:** Sterne sind mehr als Dump – Spieler merkt offene Ziele.

### What to implement

1. Favourites-Ansicht: Gruppe/Notiz optional (minimal: Quelle/Kategorie-Label verbessern).
2. Rezept-Sterne: heute tot ohne `itemId` – entweder Created-Item favorisieren oder Spell-Favourites sauber modellieren (eine Variante wählen).
3. Kein Overlay-Tracker wie BiS Wishlist v1 – erst Listenqualität.

### Docs / copy from

- `FavouriteRows`, Star-OnClick in Nav3  

### Verification

- [ ] Item-Stern → erscheint unter Favoriten  
- [ ] Rezept-Stern-Verhalten dokumentiert und konsistent (nicht grau-tot)  

### Anti-pattern guards

Kein Account-weiter BiS-Wishlist-Klon. Keine ARR-UI von Forever Leveling BiS kopieren.

---

## Phase 8: Verification (Gesamt)

**How this serves the primary goal:** Beweist, dass der Browser im Alltag hält – Links, Stufe, Filter, Quellen – ohne Scope-Creep.

### Checklist

- [ ] Phase 1–3 Ingame smoke (Chatlink, Stufe, Filter)  
- [ ] Phase 4–7 soweit freigegeben  
- [ ] Grep Anti-patterns: forged links, ChatEdit in UI, Main-nav2 edits  
- [ ] Sync Forever-AddOn-Ordner wenn Phasen shippen  
- [ ] Kein Commit/Push/Release ohne explizite Freigabe  

---

## Reihenfolge / Abhängigkeit

```
1 Chatlink ──► parallel möglich mit 3 Filter
2 Stufe (braucht ItemMeta-Hook)
4 Quelle (unabhängig, nach 2 schöner)
5 Rezept↔Item (nach 1 sinnvoll)
6 Sets
7 Wishlist
8 Verify
```

---

## Not now (explizit)

- Stat-Weights / BiS-Scores / „vs worn“  
- Auctionator-/TSM-Vollintegration (Phase 5 deckt nur Blizzard-AH-Browse aus Info/Mats)  
- Theme-Switcher Classic/Elwynn / Opacity-UI à la BiS  
- Massenscrape Wowhead  
- CodeRabbit / Release 1.1.2 GitHub bis Freigabe  

---

*Plan only – keine Umsetzung in diesem Schritt.*
