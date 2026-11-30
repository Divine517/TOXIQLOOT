# TOXIQLOOT Phase 3 – Ingame-Feedbackbericht (Screenshot-Analyse)

Datum: 2026-11-22  
Quellen: 6 Auftraggeber-Screenshots (deDE-Client, Forever)  
Chat-Hinweis: `Toxiqloot 1.0.0 geladen - 107 Eintraege`

## Kurzfazit

Phase-3-Ziele **Forever-Tab weg** und **Einsortierung unter Instanzen** sind im Spiel bestätigt. Navigation 2.0 und deutsche UI-Chrome funktionieren.  
Klassische Beute (Stratholme) wirkt vollständig und korrekt.  
Schwerwiegend: **intermittent kaputte Itemliste** (magenta Icon, leere Zeilen trotz Zähler > 0) bei Forever-Instanzen und Berufen.

Gesamtbewertung Ingame: **PARTIAL**

---

## Was die Screenshots belegen

### PASS – Navigation & Architektur

| Beobachtung | Bewertung |
|---|---|
| Kein Reiter „Forever“ in der linken Leiste | **PASS** |
| Kategorien DE: Instanzen, Schlachtzüge, Berufe, Fraktionen, PvP, Sammlungen, Welt, Favoriten, Suche | **PASS** |
| Forever-Dungeons unter Instanzen (Hall of Thanes, Ruinen von Lordaeron, Alcaz, Shaper’s Terrace, …) | **PASS** |
| Levelsortierung sichtbar (13 → … → 58) | **PASS** |
| Dreigeteilte Nav 2.0 (links/mitte/rechts) stabil | **PASS** |
| Zurück / Alle Qualitäten / Zurücksetzen / Suche DE | **PASS** |
| Addon lädt 107 Einträge | **PASS** |

### PASS – Datenqualität (Stichproben)

| Stichprobe | Beobachtung | Bewertung |
|---|---|---|
| Stratholme › Balnazzar | Volle Liste, deutsche Itemnamen, korrekte IDs (z. B. #14512), Icons ok | **PASS** |
| Hall of Thanes › Faldrim (Screenshot 1) | Items geladen, DE-Namen (Ephemerer Halsreif, …), Tooltip mit Quelle | **PASS** (dieser Moment) |
| Tooltip #270231 | „Von Magmatus – Beute – **Die Halle der Thanen**“ | Client kennt DE-Instanznamen |

### PARTIAL – Lokalisierung

| Thema | Status |
|---|---|
| UI-Chrome & Berufe (Alchemie, Fläschchen) | DE – gut |
| Klassische Instanzen | überwiegend DE |
| Forever-Einträge in der Mittelliste | oft noch EN: Hall of Thanes, Excavation Site Wetlands, The City of Dalaran, The Drowned City, The Alcaz Prison, The Krol’Dok Stronghold, Shaper’s Terrace |
| Breadcrumb vs. Tooltip | Addon zeigt „Hall of Thanes“, Client-Tooltip „Die Halle der Thanen“ |

→ Verifizierte DE-Namen existieren im Client; TOXIQLOOT speichert sie für Forever-Keys noch nicht.

### FAIL – Item-Darstellung (kritisch)

Mehrere Screenshots zeigen denselben Defekt:

- Header/Zähler behaupten Items (z. B. „16 Gegenstände“, „5 Gegenstände“)
- Status „Bestätigt“
- Rechts nur **ein magenta/pinkes Quadrat** (fehlende/ungültige Texture)
- Keine sichtbaren Itemzeilen / Namen

Betroffen in den Aufnahmen:

1. **Hall of Thanes (13–18) › Alle Gruppen** – 16 Gegenstände, magenta  
2. **Hall of Thanes › Magmatus** – 16 Gegenstände, magenta  
3. **Alchemie › Fläschchen** – 5 Gegenstände, magenta  

Gleichzeitig funktioniert **Stratholme › Balnazzar** und (in einer Aufnahme) **Hall of Thanes › Faldrim** mit voller Liste.

**Interpretation (technisch, mit hoher Wahrscheinlichkeit):**

1. **Kein reiner Datenverlust** – der Zähler und „Bestätigt“ zeigen, dass `CollectEntryItems` / Filter Zeilen liefern.  
2. **Rendering-/Icon-Pfad** – `SetTexture` erhält vermutlich `0`/ungültigen Wert von `C_Item.GetItemIconByID` für noch nicht geladene oder problematische IDs → WoW-Magenta.  
3. **Intermittent / nach Navigation** – nach Berufe-Ansicht oder bei Async-Load bleibt die Liste „leer“, obwohl `OnItemInfo` eigentlich neu malen sollte.  
4. **Zähler-Widerspruch Magmatus** – DB hat für Magmatus 3 Items, Hall of Thanes gesamt 12; UI zeigt „16“. Entweder Fehlablesung im Screenshot, Session mit anderem Stand, oder Gruppenfilter greift nicht und zählt etwas anderes. **Ingame nachprüfen.**  
5. **Faldrim-Aufnahme** zeigt unter Header „Faldrim Anvilmar“ auch ein Magmatus-Item (#270230) → entweder „Alle Gruppen“ mit falschem Header oder **Gruppenfilter undicht**.

Alchemy-Fläschchen-IDs in der DB: `17635–17638`, `17634` (AtlasLoot-Rezeptzeilen). Wenn der Forever-Client diese IDs nicht als Items auflöst, erklärt das dauerhaft kaputte Icons in dieser Gruppe.

---

## Abgleich zu Phase-3-Zielen

| Ziel | Ingame |
|---|---|
| Forever-Reiter entfernen | **PASS** |
| Forever-Inhalte fachlich einsortieren | **PASS** (sichtbar) |
| Navigation schützen | **PASS** (Rahmen ok) |
| Deutsche Bezeichnungen durchgängig | **PARTIAL** |
| Itemlisten zuverlässig nutzbar | **FAIL** (intermittent / Berufe) |
| Vollständige Datenbank | weiterhin **nicht** behauptet |

---

## Priorisierte Folgeaufgaben (nur nach Freigabe)

1. **P0 – Magenta/leere Itemliste:** `ItemIcon`/`PaintItems` absichern (`ic` nur nutzen wenn `ic` und `ic ~= 0`); QuestionMark-Fallback; nach `GET_ITEM_INFO_RECEIVED` zuverlässig neu zeichnen; prüfen ob Itemzeilen von Gruppenbuttons überdeckt werden.  
2. **P0 – Gruppenfilter:** Bei Boss-Auswahl nur Boss-Items; Zähler muss zur Gruppe passen (Magmatus ≠ 16 wenn DB 3).  
3. **P1 – Forever-Namen DE:** Client-verifizierte Namen (z. B. „Die Halle der Thanen“) in Entry-Fallbacks übernehmen – keine Improvisation.  
4. **P1 – Alchemy-Rezept-IDs:** Prüfen, ob 17634–17638 auf Forever echte Items sind; sonst aus AtlasLoot-Diff/Client korrigieren.  
5. **P2 – Rest-EN in Mittelliste** systematisch gegen Client/`C_Map`/deDE-Quellen.

---

## Empfohlene Ingame-Checks für den Auftraggeber

1. `/reload` → Hall of Thanes › Alle Gruppen: erscheinen 12 Zeilen oder Magenta?  
2. Derselbe Weg nach vorherigem Besuch Berufe › Alchemie › Fläschchen.  
3. Magmatus: wie viele Items und welche IDs?  
4. Stratholme › Balnazzar: weiter ok?  
5. Tooltip-Quelle vs. Breadcrumb-Name (DE/EN).

---

## Ergebniszeile

| Bereich | Status |
|---|---|
| Forever-Integration in Nav | **PASS** |
| Klassische Loot-Darstellung | **PASS** |
| Forever-/Beruf-Itemliste | **FAIL** (intermittent Magenta/Leer) |
| DE-Lokalisierung Einträge | **PARTIAL** |
| Gesamt Ingame nach Phase 3 | **PARTIAL** |

Kein automatischer Fix in diesem Schritt – Analyse und Bericht nur. Freigabe für P0-Fix nötig.
