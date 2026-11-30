# TOXIQLOOT – Analyse Ingame-Feedback (Berufe / Popup / PvP)

Datum: 2026-11-22  
Quellen: 4 Auftraggeber-Screenshots + Code-/Datenabgleich  
**Nur Analyse – keine Umsetzung in diesem Schritt**

## Kurzfazit

| # | Feedback | Bewertung | Gewollt? |
|---|---|---|---|
| 1 | Mats-Popup nach rechts | **berechtigt** | Nein, aktuell mittig über der Liste |
| 2 | Forever-Rezepte fehlen | **teilweise / fachlich gebrochen** | Nein – Gruppen existieren oft, Darstellung/DB unvollständig |
| 3 | Angeln buggy | **ja, bestätigt** | Nein |
| 4 | Berufe allgemein buggy | **ja, bestätigt** | Nein |
| 5 | PvP nicht aktuell | **ja, bestätigt** | Nein – Datenlücken |

Gesamt Berufe/PvP-UX: **FAIL / PARTIAL** – Navigation wirkt, Inhalt oft falsch oder unvollständig.

---

## 1. Mats-Popup Position

**Beobachtung:** Detailfenster „Waffe – Heilkraft“ liegt über der Gegenstandsliste (mittig im rechten Bereich).

**Ursache:** `ShowProfessionMats` verankert den Frame mit `CENTER` am Hauptfenster.

**Erwartung:** Rechts im freien Bereich andocken, Liste nicht verdecken.

**Status:** UX-Fehler, klar reproduzierbar.  
**Fix-Richtung:** Anchor z. B. `TOPRIGHT` der Content-Fläche / rechts neben der Liste.

---

## 2. Forever-Rezepte „fehlen“

**Datenlage:** In TOXIQLOOT existieren viele Forever-Gruppen (z. B. Enchanting, Leatherworking, First Aid, Blacksmithing …; AtlasLoot hat ~94 „Forever …“-Gruppennamen).

**Warum es trotzdem „fehlt“ / kaputt wirkt:**

1. **ProfessionDB** wurde aus AtlasLoot Classic-`Profession.lua` extrahiert. Viele Forever-Zauber-IDs (z. B. First Aid `1259349`, `1263001`) stehen **nicht** in dieser Classic-Tabelle → keine Mats, schlechte Icons, Platzhalter.  
2. Erste Icon-Slot im Popup oft **Fragezeichen** = hergestelltes Item/`createdItemId` nicht auflösbar oder nicht geladen.  
3. Forever-Gruppen sind in der **Gruppenliste** erreichbar (wenn man scrollt), aber ohne funktionierende Spell-Auflösung wirken sie leer/kaputt.

**Fazit:** Nicht „gar nicht importiert“, sondern **importiert + unzureichend aufgelöst**. Für den Spieler = fehlt/funktioniert nicht.

---

## 3. Angeln buggy?

**Ja.**

Screenshot „Angeln › Fishing Pole“ (7 Gegenstände laut Zähler):

- Korrekte Angel-Items (Arkanitangel, Nat Pagle, Große Eisenangel …)  
- Dazwischen **„Waffe – Zauberkraft“ / Verzauberkunst** – gehört **nicht** zu Angeln  

Datenfile `Fishing.lua` → Gruppe `Fishing Pole` enthält nur 7 **itemIds** (keine Enchant-Zauber).

**Interpretation:** UI-Zustands-/Zeichenfehler (fremde Spell-Zeile in der Itemliste) und/oder unsauberer Wechsel von Verzauberkunst → Angeln. Zusätzlich englische Gruppennamen („Fishing Pole“, „Fishes“).

Angeln nutzt zudem **itemIds** (NORMAL), andere Berufe **spellIds** (PROF) – gemischte Pfade erhöhen das Fehlerrisiko.

---

## 4. Berufe allgemein buggy?

**Ja – systematisch, nicht nur Angeln.**

Screenshots zeigen:

| Mid-Auswahl | Header | Inhalt |
|---|---|---|
| Verzauberkunst | Waffe – Verbesserungen | wirkt weitgehend ok (Zauberzeilen) |
| Angeln | Fishing Pole | Angeln + fremdes Enchant |
| Erste Hilfe | Forever First Aid 226-300 | dieselben Angel-Items + Enchant |
| Lederverarbeitung | Sonstiges | wieder Angel-Items + Enchant |

**Besonders schwerwiegend:** Mid/Header wechseln, die **Itemliste bleibt inhaltlich die Angel-/Enchant-Mischung**. Das ist ein klarer **State-Bug** (Auswahl und `state.rows` / Row-Recycling nicht zuverlässig synchron).

Weitere Punkte:

- Zähler „7 Gegenstände“, sichtbar oft nur 4 Zeilen + Leerraum  
- Forever-Gruppen ohne ProfessionDB-Auflösung  
- Mats-Popup verdeckt Liste; erstes Icon Fragezeichen  

**Nicht gewollt.** Enchanting-Hauptpfad zeigt, dass das Konzept funktionieren kann – der Wechsel zwischen Berufen/Gruppen ist unzuverlässig.

---

## 5. PvP nicht aktuell?

**Ja, bestätigt (Daten, nicht nur Optik).**

| Modul | Stand |
|---|---|
| Klassik BG/Sets | vorhanden |
| ForeverArmor | 18 Items |
| ForeverWeapons | 1 Item |
| ForeverMounts / ForeverInsignia | leer / incomplete |
| Theramore / Darkspear | nur Teil-IDs, `unconfirmed` |

Gegenüber aktuellen Forever-PvP-/Insel-Belohnungen (Guides ~50+/Fraktion): **deutlich unvollständig**. Keine Behauptung „aktuell“.

---

## Ursachen (technisch, priorisiert)

1. **Berufe-State:** Beim Wechsel Mid-Eintrag / Gruppe werden Itemzeilen nicht hart zurückgesetzt bzw. Listeninhalt bleibt hängen.  
2. **Forever-Spells:** IDs außerhalb Classic ProfessionDB → keine Mats/Icons.  
3. **Popup-Layout:** absichtlich `CENTER`, ungünstig.  
4. **PvP-Daten:** AL Forever PvP lückenhaft + manuelle Listen unvollständig; Wowhead-IDs nicht voll übernommen.  
5. **Scrollbar:** Rechts teils sichtbar; Mitte bei wenigen Berufen korrekt ausblendbar – bei den „7 vs 4“-Fällen eher Daten-/Paint-Problem als fehlender Balken.

---

## Empfohlene Reihenfolge (falls Freigabe)

1. **P0** Berufs-State: bei `SelectEntry`/`SelectGroup` Rows leeren, `spellId`/`itemId` an Widgets löschen, sofort `RefreshItems`.  
2. **P0** Mats-Popup nach rechts andocken.  
3. **P1** Forever-Profession-Datenquellen erweitern (nicht nur Classic Profession.lua).  
4. **P1** Angeln-Gruppen DE + Smoke-Tests je Beruf.  
5. **P2** PvP Forever vervollständigen (nur belegte IDs).

---

## Ingame vs. statisch

| Aussage | Art |
|---|---|
| Popup mittig | Ingame bestätigt (Screenshot) |
| Fremde Enchant-Zeile in Angeln | Ingame bestätigt |
| Falsche Items bei Erste Hilfe / LW | Ingame bestätigt |
| Forever-Gruppen in Dateien | statisch bestätigt |
| Forever-Spells fehlen in ProfessionDB | statisch bestätigt |
| PvP-Lücken | statisch bestätigt |

**Kein PASS für Berufe/PvP.**
