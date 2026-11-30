# Analyse: Instanz-Loot nicht sichtbar

**Datum:** 2026-11-22  
**Anlass:** Nach Berufs-Neuordnung kein sichtbarer Loot in Instanzen.  
**Build:** Forever 1.60.1.71037 · Addon-Install gespiegelt

---

## Kurzfazit

| Frage | Antwort |
|---|---|
| Fehlen die Instanzdaten in der DB? | **Nein** – 34 Dungeons, **2487** itemId-Referenzen, TOC lädt alle Module |
| Wurde Loot gelöscht / überschrieben? | **Nein** – Projekt und Install identisch, Dateigrößen ok |
| Warum wirkt es so? | **Lua-Crash** in `Services/Items.lua` beim Zeichnen von **itemId**-Zeilen |
| Warum funktionieren Berufe noch? | Berufszeilen nutzen **spellId** und rufen `ItemQuality`/`GetItemInfo` für die Hauptzeile nicht auf |
| Status nach Absicherung | Fix geladen: `Services/Items_ClientSafe.lua` · Ingame **UNKNOWN** bis `/reload` |

---

## 1. Nachgewiesene Ursache (PASS)

Aus `E:\BattleNet\World of Warcraft\_forever_\Logs\General.log` (u. a. 11/22 02:18–02:39):

```
Lua Error: Interface/AddOns/TOXIQLOOT/Services/Items.lua:47: attempt to call a nil value
  in function 'ItemQuality'
  in function 'PaintItems'
  in function 'RefreshItems'
  in function 'SelectGroup'
```

sowie

```
Items.lua:65 ItemMeta → Filter.PassFilter → FilterRows → RefreshItems → SelectGroup
```

**Bedeutung:** Global `GetItemInfo` ist auf diesem Forever-Client in manchen Situationen **`nil`**.  
`ItemQuality` fällt nach `C_Item.GetItemQualityByID` auf `GetItemInfo(...)` zurück → **Runtime-Error**.

`PaintItems` bricht dann ab → rechte Lootliste bleibt leer/unvollständig, obwohl `CollectEntryItems` Daten liefert.

### Warum Berufe „gehen“, Instanzen nicht

| Pfad | API | Effekt bei `GetItemInfo == nil` |
|---|---|---|
| Beruf / spellId-Zeile | `ProfessionSpellName` / Icon | kein `ItemQuality` auf der Zeile → oft sichtbar |
| Instanz / Raid / itemId-Zeile | `ItemQuality` + optional `ItemMeta` | **Crash** → Liste leer |

Das wirkt wie „Instanzdaten kaputt“, ist aber ein **Client-API-/UI-Crash**, kein Datenverlust.

---

## 2. Datenlage aller Hauptbereiche

Gezählt über tatsächlich in `TOXIQLOOT.toc` geladene Module:

| Bereich | Entries | itemId-Refs | spellId-Refs | Dateien geladen | Datenstatus |
|---|---:|---:|---:|---|---|
| Instanzen | 34 | 2487 | 0 | ja | **PASS** (Daten vorhanden) |
| Schlachtzüge | 10 | 1434 | 0 | ja | **PARTIAL** (3 Forever-Raids mit 0 Loot: Hyjal, Barrow, OnyxiaNeu) |
| Berufe | 13 | 67 | 2527 | `*_complete.lua` | **PASS** |
| Fraktionen | 9 | 162 | 0 | ja | **PARTIAL** (kein PRICE/FactionID) |
| PvP | 14 | 1188 | 0 | ja | **PARTIAL** (Mounts/Insignia 0) |
| Sammlungen | 27 | 1235 | 0 | ja | **PASS** Dateien |
| Welt | 1 | 125 | 0 | ja | **PARTIAL** (nur Weltbosse) |

Doppelte Registry-IDs: **0**.  
Leere Dungeon-Dateien: **0**.

Projekt ↔ Install: UI/Daten-Hashes für Kernfiles übereinstimmend; Dungeons 34/34.

---

## 3. Was die Berufs-Arbeiten verändert haben (und was nicht)

| Änderung | Betrifft Instanz-Loot? |
|---|---|
| `*_complete.lua` Crafting | Nein (andere category) |
| `SpellNames_deDE` / GroupLabels | Nein |
| `ProfessionSort` (nur bei spellId-Zeilen) | Nein für reine itemId-Listen |
| TOC-Reihenfolge (Dungeons vor Crafting) | Daten laden weiterhin |
| `Catalog.lua` Zähler | Nur Metadaten |
| PvP Theramore/Darkspear `_complete` | Nein |

**Fazit:** Die Berufs-Neuordnung hat die Instanz-Lua-Dateien nicht geleert. Sichtbar wurde das Item-API-Problem vermutlich stärker, weil nach Sync/Reload vermehrt Instanzgruppen geöffnet wurden; der Crash existiert in `Items.lua` unabhängig vom Berufs-Rebuild.

Hinweis: Log-Stacks nennen zeitweise noch `Main-nav2.lua`; aktuelle TOC lädt `Main-nav2-dyn.lua`. Gleiche `ItemQuality`-Kette.

---

## 4. Navigation / UI-Pfad (Instanzen)

Erwarteter Ablauf (unverändert):

1. Kategorie `dungeons` → Mid: 34 Instanzen (level-sortiert)  
2. Eintrag wählen → Right: Boss-/Gruppenliste  
3. Gruppe / „Alle Gruppen“ → `CollectEntryItems` → `FilterRows` → `PaintItems`

Hier bricht Schritt 3 bei `ItemQuality`/`ItemMeta` ab, wenn `GetItemInfo` fehlt.

Zusätzlich: Aktive Qualitätsfilter rufen `ItemMeta` → gleicher Crash früher in `FilterRows`.

---

## 5. Weitere bekannte Lücken (nicht Ursache „kein Loot“)

| Thema | Status |
|---|---|
| Forever-Raids ohne Items | `MountHyjal`, `BarrowDeepsRaid`, `OnyxiasLairNew` = 0 IDs (AL-Platzhalter) |
| ForeverMounts / Insignia | 0 IDs |
| Theramore/Darkspear | 21 / 13 geladen; Guide ~51 noch Lücken |
| PRICE / FactionID | nicht im Schema |

Diese Bereiche zeigen bewusst wenig/keinen Loot – das ist **nicht** derselbe Bug wie leere klassische Instanzen (Ragefire, Deadmines, …).

---

## 6. Durchgeführte Absicherung

Neue Datei: `Services/Items_ClientSafe.lua`

- `GetItemInfo` nur aufrufen, wenn `type(GetItemInfo) == "function"`
- Sonst ausschließlich `C_Item.*` + RequestLoad
- In TOC **nach** `Services\Items.lua` eingebunden (`build_toc.py`)

Install-Sync nach TOC-Rebuild erforderlich; Ingame: `/reload`.

---

## 7. Prüfplan Ingame

1. `/reload`  
2. TOXIQLOOT → Instanzen → Ragefireabgrund → Boss → Lootzeilen sichtbar?  
3. Chat: keine neuen `Items.lua` / `ItemQuality`-Errors  
4. Berufe weiterhin mit Inline-Mats  
5. Optional: `/tox` Debug-Zeile falls vorhanden

| Prüfpunkt | Automatisiert | Ingame |
|---|---|---|
| Dungeon itemIds in TOC-Modulen | **PASS** (2487) | — |
| Keine leeren Dungeon-Dateien | **PASS** | — |
| Log-Ursache GetItemInfo nil | **PASS** | — |
| Loot nach ClientSafe sichtbar | — | **UNKNOWN** |

---

## 8. Gesamtstatus

| Schicht | Status |
|---|---|
| Instanz-Datenbank | **PASS** |
| Registry / TOC-Ladung | **PASS** |
| Anzeige itemId-Loot (bisher) | **FAIL** (API-Crash) |
| Anzeige nach ClientSafe | **UNKNOWN** (Ingame) |
| Berufsdaten / Kategorien | **PASS** (separater Auftrag) |

**Empfehlung:** Nach `/reload` Instanzloot testen. Wenn weiterhin leer: Screenshot + ob Mid-Liste der Instanzen überhaupt Einträge zeigt (unterscheidet Nav- vs. Paint-Problem).
