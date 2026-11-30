# TOXIQLOOT 1.1.2 – BoE-Weltbeute: UX-Konzeptbewertung

**An:** Divine517  
**Von:** Cursor Auto (Konzeptanalyse, Spieler- und Nav3-Perspektive)  
**Datum:** 2026-11-27  
**Modus:** Analyse und Konzeptbewertung – **keine Implementierung**  
**Bezug:** Auftrag „BoE-Weltbeute: UX-Konzept gemeinsam bewerten“; Ist-Stand laut `TOXIQLOOT-1.1.2-BOE-WELTBEUTE-ABSCHLUSS.md` (2584 IDs, davon 53 Episch / 221 Selten / 2310 Ungewöhnlich)

---

## 1. Ausgangslage und bewertete Idee

### 1.1 Ist-Stand (kurz)

Unter **Welt** existieren **Weltbosse** und **BoE-Weltbeute**. Die BoE-Liste ist derzeit stark unterteilt (Qualität × Ausrüstungstyp × Stufenband), inkl. ungewöhnlicher (grüner) Gegenstände. Nav3 erlaubt für `world` eine aufklappbare Mid-Tree-Navigation; rechts erscheinen die bekannten Itemzeilen (Icon, Qualitätsfarbe, Name, Tooltip). Suche und Favoriten bleiben global.

### 1.2 Bewertete Zielidee (Auftraggeber)

Orientierung an **AtlasLoot Classic Forever – World Epics** mit fünf Gruppen:

1. Einhandwaffen  
2. Zweihandwaffen  
3. Distanzwaffen & Schild  
4. Schmuck & Finger & Hals  
5. Ausrüstung  

Gewünschte Erweiterungen:

- **A.** Nur Episch + Selten (keine Ungewöhnlichen) → ca. **53 + 221 ≈ 274** Kandidaten  
- **B.** Stufenbereiche in 15er-Schritten: 1–15, 16–30, 31–45, 46–60 (Maß: RequiredLevel)  
- **C.** Einsortierung nach den fünf AtlasLoot-Gegenstandsarten, möglichst wenige Unterkategorien  

Diskutierte Nav-Reihenfolgen u. a.:

- Welt → BoE → Qualität → Stufenbereich → Gegenstandsart  
- Welt → BoE → Stufenbereich → Gegenstandsart (Qualität separat)  
- oder eine andere Struktur  

### 1.3 Was AtlasLoot Forever tatsächlich macht

Die Forever-`WorldEpics`-Daten sind **nur episch**, **ohne Stufen-Navigation**, mit genau den fünf flachen Gruppen. Das skaliert, weil die Menge klein ist (~53). Die flache AtlasLoot-Struktur ist bewährt – sie ist aber kein Freibrief, drei Filterachsen (Qualität × Stufe × Art) übereinanderzulegen, sobald Blaue hinzukommen.

---

## 2. Kurzurteil

Die AtlasLoot-Fünfer-Schnittmenge und das Streichen der Grünen sind die richtigen Bausteine.

Die vorgeschlagene Verschachtelung **Qualität → Stufe → Art** ist für ~274 Items aus Spielersicht **zu tief**. Qualität ist in TOXIQLOOT bereits über Farbrahmen und Tooltip sichtbar; Stufe lässt sich oft besser durch **Sortierung in der Liste** lösen als durch Pflicht-Klicks.

**Gesamtbewertung der Idee in der vorgeschlagenen Form: 5 / 10.**

---

## 3. Bewertung aus Spielersicht (vier Szenarien)

### 3.1 Stufe 28 – gute seltene Einhandwaffe

Gedanke im Spiel: „Was kann ich **jetzt** anlegen?“  
Pfad `Welt → BoE → Selten → 16–30 → Einhand` verlangt zu viele Schritte, bevor die Liste erscheint.  
Angenehmer: **Art zuerst** (Einhand), Liste nach RequiredLevel sortiert, Blaue und ggf. Lila optisch getrennt – Scrollen zur eigenen Stufe.

### 3.2 Stufe 45 – interessante epische BoEs

Hier hilft ein klarer **Episch**-Einstieg (AtlasLoot-Parität). Qualität als **eigener Mid-Eintrag** (Geschwister zu „alle BoE“) ist sinnvoll – nicht als dritte Verschachtelung unter jedem Stufenband.

### 3.3 Stufe 60 – alle relevanten Weltepics schnell

AtlasLoot gewinnt genau hier: fünf flache Gruppen, nur Lila. 15er-Bänder sind für diesen Use-Case eher Ballast. Ein Shortcut **„BoE-Weltepics“** oder **„Nur Episch“** mit den fünf AtlasLoot-Gruppen deckt das ab.

### 3.4 Erster Besuch / unbekannte Navigation

Fünf AtlasLoot-Bezeichnungen sind intuitiv. Drei Hierarchie-Ebenen wirken wie ein Dateisystem, nicht wie ein Loot-Browser. Einsteiger brauchen wenige, sprechende Ordner und eine sofort lesbare Itemliste.

---

## 4. Kritische Einzelbewertung

### 4.1 Navigation

| Variante | Urteil |
|---|---|
| Qualität → Stufe → Art | Sauber wirkend, aber bis zu **2 × 4 × 5 ≈ 40** Blattgruppen – strukturell nah am aktuellen Überangebot, nur ohne Grüne. Zu viele Klicks für den Normalfall. |
| Stufe → Art | Besser für Leveling; schwächer für „alle Epics auf 60“. |
| **Art zuerst**, Qualität per Farbe, Stufe per Sortierung | Beste Alltagsgeschwindigkeit bei ~274 Items und bestehendem Nav3. |
| Qualität als **zwei Mid-Einträge** (Episch \| Selten), darunter je 5 Arten | Kompromiss ohne tiefe Dreifach-Nestung. |

**Fazit Navigation:** Qualität × Stufe × Art nicht stapeln. Entweder Art-zuerst **oder** Stufe-zuerst **oder** Qualität als Geschwister-Einträge – nicht alle drei Achsen als Ordner.

### 4.2 Stufenbereiche (15er)

- Für Classic-Spieler eher **mittelmäßig** vertraut (häufiger 10er-Denken oder Zonen; Twink-Brackets 19/29/39/49/59).  
- **Randproblem:** Stufe 30 in „16–30“ sieht „31–45“ nicht – genau die Items, die kurz bevorstehen.  
- **Ohne RequiredLevel:** dem untersten Band zuordnen bzw. als ab Stufe 1 behandeln; keine leere Phantom-Kategorie.  
- **Empfehlung:** RequiredLevel als **Sortierschlüssel in der Liste**; harte Bänder nur, wenn einzelne Typ-Listen unangenehm lang werden. Optional weichere Variante (aktuelles Band + Hinweis aufs nächste) – ohne neue UI nur über Gruppennamen/Reihenfolge abbildbar.

### 4.3 Gegenstandsarten (AtlasLoot-Fünf)

| Gruppe | Einschätzung |
|---|---|
| Einhand / Zweihand | Behalten – zentrale Spielerfrage |
| Distanz & Schild | AtlasLoot-Kompromiss; bei kleinen Listen akzeptabel, Tanks und Hunter teilen sich ungern |
| Schmuck · Finger · Hals | Behalten |
| Ausrüstung | Bei nur ~53 Epics ok (Icons scannen); mit vielen Blauen **zu grob** (Stoff/Leder/Kette/Platte/Umhang in einem Kübel) |

Feinere Rüstungsaufteilung nur **statt** eines überladenen „Ausrüstung“-Kübels oder als Untergruppen darunter – nicht zusätzlich zu Qualität × Stufe × Art.

### 4.4 Darstellung (ohne neue Oberfläche)

Bereits vorhanden und ausreichend:

- Icon, Qualitätsrahmen/-farbe, Client-Name, Tooltip  
- Suche und Favoriten  

Sofort sichtbar halten: Icon, Qualität (Farbe), Name.  
In den Tooltip: Bindung, Exact-Stats, Fundort nur wenn belegt.  
Keine neuen Fenster oder Filterleisten nötig, wenn die Mid-Gruppenzahl klein bleibt.

### 4.5 Datenqualität

- Teil der seltenen Kandidaten: BoE-Bindung noch nicht abschließend bestätigt.  
- Unvollständiges ItemSparse: fehlende Bindungszeile ≠ „kein BoE“, aber auch nicht automatisch „bestätigt“.  
- Empfehlung: unsichere Kandidaten markieren oder zurückhalten – Spielervertrauen vor Vollständigkeit.

---

## 5. Technische Realität (Nav3)

Ohne neue UI abbildbar:

- Links: Kategorie **Welt**  
- Mid: Einträge + aufklappbare Gruppen (`world` bereits tree-fähig)  
- Rechts: bestehende Itemzeilen  

Engpass ist nicht die Darstellung, sondern **zu viele Gruppen**. Zielgröße eher **5–12** sichtbare Blattgruppen als ~40.

Suche und Favoriten bleiben unabhängig von der Hierarchie nutzbar; flachere Nav schadet ihnen nicht.

---

## 6. Punktbewertung der vorgeschlagenen Idee

| Kriterium | Note (1–10) | Kommentar |
|---|:---:|---|
| Übersichtlichkeit | **6** | AtlasLoot-Arten klar; Grüne streichen gut; Hierarchie zu tief |
| Bedienbarkeit | **5** | Zu viele Klicks im Alltag |
| Geschwindigkeit beim Finden | **4** | Qualität × Stufe × Art bestraft den Normalfall |
| Einsteigerfreundlichkeit | **6** | Namen gut, Tiefe schreckt |
| Eignung für erfahrene Spieler | **5** | Erwarten AtlasLoot-flach + Farblesen, kein Ordner-Labyrinth |
| **Gesamt** | **5** | Richtige Bausteine, falsche Verschachtelung |

### Klick-Vergleich (Beispiel: Stufe 28, rare Einhand)

| Variante | Klicks bis zur Liste (nach Öffnen von Welt) |
|---|---|
| Qualität → Stufe → Art (Vorschlag) | ca. 4–5 |
| Stufe → Art | ca. 3–4 |
| **Art zuerst + Sortierung nach RequiredLevel** | **ca. 2** |
| Nur-Episch flach (AtlasLoot) | ca. 2 (nur Lila) |

---

## 7. Empfehlung

### 7.1 Beibehalten

- Ungewöhnliche (grüne) Gegenstände aus der BoE-Weltbeute-Navigation streichen  
- Die fünf AtlasLoot-Gegenstandsarten als primäres Vokabular  
- Bestehende TOXIQLOOT-Itemzeile und Tooltips  
- Trennung **Weltbosse** | **BoE-Weltbeute**  
- Keine neue Oberfläche erfinden  

### 7.2 Verändern

- Nicht Qualität × Stufe × Art stapeln  
- Stufe vor allem als **Listen-Sortierung**, nicht als Pflicht-Ordner  
- Schneller Epic-Einstieg für Stufe-60-Überblick  
- „Ausrüstung“ bei vielen Blauen verfeinern oder in der Liste klar nach Slot/Typ ordnen  
- Unsichere BoE-Kandidaten kenntlich machen oder zurückhalten  
- 15er-Bänder nur bei Bedarf, sonst weglassen  

### 7.3 Bevorzugte Navigationsstruktur

**Hauptweg:** Art zuerst (AtlasLoot-DNA), Qualität über Farbe, Stufe über Sortierung.  
**Zusatz:** optionaler zweiter Mid-Eintrag nur für Epics.

```text
Welt
├─ Weltbosse                         (unverändert)
└─ BoE-Weltbeute                     (nur Episch + Selten, ~274)
   ├─ Einhandwaffen                  Liste: nach RequiredLevel, Lila+Blau gemischt
   ├─ Zweihandwaffen
   ├─ Distanzwaffen & Schilde
   ├─ Schmuck · Finger · Hals
   └─ Ausrüstung                     ggf. Stoff / Leder / Kette / Platte / Umhang
                                     statt eines einzigen überladenen Kübels

Optional parallel (schneller Epic-Browser):
└─ BoE-Weltepics                     nur die ~53 AtlasLoot-Epics, fünf flache Gruppen
```

**Falls Stufenbänder zwingend gewünscht** (weiterhin besser als der Dreifach-Stack):

```text
BoE-Weltbeute
├─ 1–15
├─ 16–30
├─ 31–45
├─ 46–60
│     jeweils darunter die fünf AtlasLoot-Arten
└─ Alle Epics                        Shortcut, flach wie AtlasLoot
```

Qualität **nicht** als dritte Ordner-Ebene – höchstens als Geschwister:

```text
BoE Episch   → fünf AtlasLoot-Arten
BoE Selten   → fünf AtlasLoot-Arten (Listen nach RequiredLevel)
```

---

## 8. Offene Entscheidungsfragen (vor Umsetzung)

1. **Art-zuerst** (Empfehlung) oder **Stufe-zuerst inkl. „Alle Epics“-Shortcut**?  
2. Bleibt „Distanz & Schild“ zusammen (AtlasLoot) oder getrennt?  
3. Wird „Ausrüstung“ bei Blauen aufgesplittet?  
4. Wie streng werden noch unbestätigte BoE-Bindungen behandelt (ausschließen vs. kennzeichnen)?  
5. 15er-Bänder: ganz streichen, nur unter Ausrüstung, oder weiche Variante?

**Umsetzung erst nach gemeinsamer Entscheidung.** In diesem Schritt keine Lua-Änderungen, keine neuen Features, keine Tests, kein Commit/Push/Release, keine Lokalisierung.

---

## 9. Referenzen (Analysebasis)

- AtlasLoot Classic Forever: `AtlasLootClassic_Collections/data.lua` → `WorldEpics`  
- TOXIQLOOT Nav3: `UI/Main-nav3-dyn.lua`, `UI/Main-nav3-expand.lua`, `Services/Nav.lua`  
- Ist-Datenlage BoE: `docs/TOXIQLOOT-1.1.2-BOE-WELTBEUTE-ABSCHLUSS.md`  
- Datenmodul: `Data/World/BoEWeltbeute.lua`  

---

*Ende der Konzeptbewertung. Keine Implementierung in diesem Dokument.*
