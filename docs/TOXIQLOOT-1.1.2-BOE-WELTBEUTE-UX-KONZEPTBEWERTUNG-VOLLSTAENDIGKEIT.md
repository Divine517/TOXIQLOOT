# Vollständigkeitsprüfung – UX-Konzeptbewertung BoE-Weltbeute

**Geprüftes Dokument:** `TOXIQLOOT-1.1.2-BOE-WELTBEUTE-UX-KONZEPTBEWERTUNG.md`  
**Datum der Prüfung:** 2026-11-27  
**Auftraggeber-Auftrag:** „BoE-Weltbeute: UX-Konzept gemeinsam bewerten“ + „als Bericht“  
**Modus:** Nur Prüfung – keine Produkt-Implementierung  

---

## Gesamturteil zur Vollständigkeit

**Der Bericht ist inhaltlich brauchbar als Konzeptmeinung, aber nicht vollständig gegen den Auftrag.**

Geschätzt: **Auftragabdeckung ~70–75 %.**  
Die fünf Pflichtlieferungen aus Abschnitt 5 des Auftrags sind vorhanden. Mehrere Analyse-Pflichten (Ist-Vergleich, Darstellungstiefe, datenbasierte Stufen-/Listenlänge) sind nur qualitativ oder gar nicht belegt.

---

## 1. Checkliste gegen den Originalauftrag

| Auftragsanforderung | Im Bericht? | Bewertung |
|---|---|---|
| Idee A/B/C (ohne Grün, 15er, AtlasLoot-5) referenziert | Ja | OK |
| Spielerszenarien (28 / 45 / 60 / Erstbesuch) | Ja §3 | OK |
| Angenehm? / unnötige Klicks? / sofort sichtbare Infos? / intuitiv? | Teilweise | Als Fließtext in Szenarien, **nicht** als explizite Antworten |
| AtlasLoot Forever untersuchen | Teilweise | Datenstruktur ja; **AtlasLoot-UI/Bedienung** kaum |
| Mit aktueller TOXIQLOOT-Navigation vergleichen | Schwach | Kein klarer Ist-Soll-Vergleich (59 Gruppen, Klickpfad heute) |
| Navigation Q→Stufe→Art kritisch | Ja | OK |
| Alternative Stufe→Art / andere Lösung | Ja | OK |
| 15er-Bänder, Randstufen, Items ohne Stufe | Teilweise | Rand/ohne Stufe ja; **RequiredLevel-Datenlage fehlt** (kritisch) |
| Fünf Arten / „Ausrüstung“ zu grob? | Ja qualitativ | **Mengen je Bucket fehlten** |
| Darstellung: sichtbar vs. Tooltip, ohne Umbau | Teilweise | Allgemein; **Ist-Zeilenlayout TOXIQLOOT nicht beschrieben** |
| Nav3, Suche, Favoriten, Farben, Tooltips, BoE-Daten, Klicks | Teilweise | Nav3/Suche kurz; Mausbedienung dünn |
| Keine neue UI wenn Nav3 reicht | Ja | OK |
| Kritisch, nicht nur bestätigen | Ja | OK |
| Noten 1–10 für 5 Kriterien | Ja §6 | OK – aber **nur für die Auftraggeber-Idee**, nicht für die bevorzugte Variante |
| (1) Beibehalten (2) Verändern (3) Bevorzugte Struktur (4) Textskizze (5) Technik/Daten | Ja §7–8 | Pflichtblock OK |
| Arbeitsgrenzen (keine Impl. …) | Ja | OK |

---

## 2. Inhaltliche Lücken (wichtig)

### 2.1 Fehlender harter Ist-Vergleich TOXIQLOOT heute

Nicht dokumentiert:

- aktuelle **59** Untergruppen (Qualität × Typ × Band inkl. Grün)  
- typischer Klickpfad **heute** vs. Vorschlag vs. Empfehlung  
- dass `WorldEpics` unter Sammlungen bereits TOC-inaktiv ist (Duplikat-Kontext)

Damit fehlt die vom Auftrag geforderte Gegenüberstellung „AtlasLoot vs. aktuelle TOXIQLOOT-Navigation“.

### 2.2 AtlasLoot nur als Datenliste, nicht als UX

Nicht beschrieben:

- wie AtlasLoot die fünf Kategorien **bedient** (eigene UI, nicht Nav3)  
- dass Forever-World-Epics **keine** 15er-Bänder haben (Otari früher levelgeteilt – höchstens am Rande relevant, im Bericht nicht sauber getrennt)

### 2.3 Darstellung: Anspruch AtlasLoot vs. TOXIQLOOT-Zeile

Auftrag/Idee: Icon, Qualitätsfarbe, Name, **Ausrüstungsart**.

TOXIQLOOT-Itemzeile (Nav3) zeigt faktisch u. a.:

- Icon + Qualitätsfarbe am Namen  
- Gruppenname + Item-ID in der Nebenzeile  
- Dropchance-Feld (bei Weltbeute oft „Unbekannt“)  
- Favoritenstern / Tooltip  

**Nicht** standardmäßig in der Zeile: Ausrüstungsart/Slot, RequiredLevel, Bindung.  
Der Bericht behauptet Nähe zu AtlasLoot-Darstellung, ohne diese Lücke zu benennen.

### 2.4 Stufenbereiche ohne belastbare RequiredLevel-Basis (kritisch)

Empfehlung „nach RequiredLevel sortieren / 15er-Bänder“ setzt voraus, dass die Stufe bekannt ist.

Nachprüfung nur Episch+Selten (**274** IDs) gegen `ItemSparse_1.60.1.71037`:

| Sachverhalt | Zahl |
|---|---:|
| Episch+Selten gesamt | 274 |
| **Ohne Sparse-Zeile** (RequiredLevel lokal nicht aus Sparse) | **267** |
| Mit Sparse-RequiredLevel belegbar | **7** |

Der Bericht behandelt fehlende Sparse-**Bindung**, aber **nicht** fehlende Sparse-**Stufe**.  
Damit ist die Stufen-Nav-/Sortier-Empfehlung **datenmäßig unterbelichtet**. Andere Quellen (ATT ItemDB `lvl`, ForeverDB-Research) müssten dafür explizit genannt und bewertet werden.

### 2.5 Keine Mengengerüste für die fünf AtlasLoot-Eimer

Nachträgliche Zuordnung Episch+Selten (Client Item Class/Inv, Näherung):

| AtlasLoot-artige Gruppe | Anzahl (~) | davon Episch / Selten |
|---|---:|---:|
| Einhandwaffen | 52 | 13 / 39 |
| Zweihandwaffen | 49 | 11 / 38 |
| Distanz & Schild | 36 | 8 / 28 |
| Schmuck · Finger · Hals | 31 | 9 / 22 |
| **Ausrüstung** | **106** | 12 / **94** |

Das stützt die Warnung „Ausrüstung zu grob“, fehlte aber im Bericht.  
~106 Einträge in einer Gruppe = spürbares Scrollen; Stoff/Leder/Kette/Platte/Umhang-Split hätte hier Zahlen gehabt.

### 2.6 Noten nur für die kritisierte Idee

Es fehlen Vergleichsnoten für die **bevorzugte** Variante (Art-zuerst). Der Auftrag wollte Bewertung „unserer Idee“ – das ist erfüllt – aber für Entscheidungsfindung unvollständig, weil Empfehlung ohne eigene Scorecard dasteht.

### 2.7 Weitere kleinere Lücken

- Was passiert mit den **2310 Grünen** (nur Nav entfernen vs. Datei/Suche)?  
- Fundorte: aktuell weitgehend nicht belegt – „nur im Tooltip wenn belegt“ ohne Ist-Lage  
- Nebenhand/sonstige Waffen-Randfälle in der 5er-Logik  
- Explizite Antwort auf „soll Stufe 30 das nächste Band sehen?“ nur als Randproblem, ohne konkrete Lösungsvariante (Überlapp, ±5, Sortierung)  
- Keine Noten-/Gewichtungstransparenz (warum Gesamt = Mittel der fünf?)  

---

## 3. Was der Bericht gut abdeckt

- Klare Ablehnung der Dreifach-Hierarchie aus Spielersicht  
- Vier Szenarien des Auftrags  
- Pflichtblock Beibehalten / Verändern / Skizze / offene Fragen  
- Nav3: keine neue Oberfläche nötig  
- Grüne streichen und AtlasLoot-5 als Vokabular  
- Arbeitsgrenzen eingehalten (Konzept only)

---

## 4. Empfehlung zur Nacharbeit am Bericht (nicht am Addon)

Falls der Konzeptbericht entscheidungsreif werden soll, in einer **neuen** Ergänzungsversion nachziehen:

1. Ist-Soll-Vergleichstabelle (AtlasLoot UI / TOXIQLOOT heute / Auftraggeber-Idee / Empfehlung) inkl. Klicks  
2. Itemzeilen-Ist vs. gewünschte sichtbare Felder  
3. RequiredLevel-Quellenlage und Konsequenz für Bänder/Sortierung  
4. Bucket-Größen Episch+Selten und Konsequenz für „Ausrüstung“  
5. Optionale Scorecard für die bevorzugte Variante  
6. Klärung Grün-Entfernung (Nav vs. Daten vs. Suche)

**Keine Lua-Produktänderung aus dieser Prüfung.**

---

## 5. Kurzfazit

Der UX-Bericht beantwortet die **Meinungs- und Empfehlungsfrage**, aber nicht die volle **Analysepflicht** des Auftrags. Größte inhaltliche Schwäche: Stufen-UX ohne Beleg, dass RequiredLevel für die ~274 Kandidaten lokal überhaupt flächendeckend verfügbar ist – das ist derzeit über Sparse **nicht** der Fall.
