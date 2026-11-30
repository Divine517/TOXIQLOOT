# TOXIQLOOT – Herstellbare Sets in der Navigation: 3 Lösungs-Skizzen

**Auftraggeber:** Divine517  
**Anlass:** Mid-Nav bei Schmiede/Leder wirkt nach Sets+Specs beladen; Feedback 2026-11-26  
**Stand:** nur Konzept / Skizzen – **keine** Umsetzung in diesem Dokument  
**Lokal TOC:** 1.1.2 · Interface 16001  

### Ausgangslage (kurz)

Heute: CraftableSets erscheinen **zweifach** – unter Sammlungen *und* als viele flache `Set · …`-Reiter in der Berufs-Mid-Nav. Specs liegen ebenfalls flach dazwischen. Folge: lange Liste, umbrechende Labels, Kategorien (Helme, Taschen…) erst nach langem Scrollen.

Zielbild aus dem Feedback: Sets als klarer Einstieg behalten, Beruf-Mid-Nav entlasten, Einzelteile unter dem Beruf weiter als normale Rezepte finden.

---

## Vergleich der drei Ideen

| | Idee A | Idee B | Idee C |
|---|---|---|---|
| Name | Hauptkategorie „Herstellbare Sets“ | Ordner in der Mid-Nav | Nur Sammlungen, Beruf ohne Set-Reiter |
| Sets im Beruf-Mid | **weg** | **ein** Eintrag „Sets ▸“ | **weg** |
| Einzelteile im Beruf | ja (Slot/Kategorie) | ja | ja |
| Specs | bleiben beim Beruf | bleiben beim Beruf | bleiben beim Beruf |
| Neuer Linker-Reiter | ja | nein | nein (bestehende Sammlung nutzen) |
| Aufwand | mittel | mittel–hoch (UI-Hierarchie) | gering |
| Risiko | Kategorie-Liste wächst um 1 | Mid-Nav braucht Collapse | Sets „versteckt“ unter Sammlungen |

---

## Idee A – Eigene Hauptkategorie „Herstellbare Sets“

**Kern:** Linker Bereich bekommt einen eigenen Eintrag neben Dungeons/Berufe/….  
Dort: Beruf → Set.  
Bei Schmiede/Leder/…: **keine** `Set ·`-Reiter mehr; Teile bleiben in normalen Gruppen (Lederhelme usw.). Specs bleiben.

### Skizze A – Linker Bereich + Mid

```text
┌─────────────┐  ┌──────────────────┐  ┌─────────────────────────────┐
│ Kategorien  │  │ Auswählen        │  │ Liste                       │
├─────────────┤  ├──────────────────┤  ├─────────────────────────────┤
│ Instanzen   │  │ - Schmiedekunst -│  │  (normale Rezepte)           │
│ Raids       │  │ Spezialisierung… │  │                             │
│ PvP         │  │ Rüstungsschmied  │  │                             │
│ Fraktionen  │  │ Waffenschmied …  │  │                             │
│ Berufe      │  │ Lager / Geräte   │  │                             │
│►Herst. Sets │  │ Plattenhelme     │  │                             │
│ Sammlungen  │  │ …                │  │                             │
│ Welt        │  │ (keine Set·Zeilen)│  │                             │
└─────────────┘  └──────────────────┘  └─────────────────────────────┘

Wenn „Herstellbare Sets“ links aktiv:
┌─────────────┐  ┌──────────────────┐  ┌─────────────────────────────┐
│►Herst. Sets │  │ Berufe           │  │ Set-Teile (Rezepte)         │
│             │  │►Schmiedekunst    │  │ Helm …                      │
│             │  │  Lederverarbeitung│ │ Schulter …                  │
│             │  │  Schneiderei     │  │ …                           │
│             │  │  Ingenieurskunst │  │                             │
│             │  ├──────────────────┤  │                             │
│             │  │ Sets (Schmiede)  │  │                             │
│             │  │ Imperiale Platte │  │                             │
│             │  │ Forever-Azur …   │  │                             │
└─────────────┘  └──────────────────┘  └─────────────────────────────┘
```

### Fluss A

```mermaid
flowchart LR
  L[Linke Kategorie<br/>Herstellbare Sets] --> M1[Mid: Beruf wählen]
  M1 --> M2[Mid: Set wählen]
  M2 --> R[Rechts: Set-Teile]
  B[Linke Kategorie Berufe] --> MB[Mid: Specs + Slot-Gruppen]
  MB --> RB[Rechts: Einzelrezepte<br/>inkl. Set-Teile in Slot-Gruppen]
```

**Vorteile:** Entspricht genau dem Vorschlag; Beruf-Mid wieder klar; Sets haben einen „Hero“-Einstieg.  
**Nachteile:** Eine weitere Hauptkategorie; Nutzer müssen den neuen Reiter kennenlernen.  
**Empfehlung:** starke Favoriten-Idee, wenn Divine517 die Hauptnavigation um einen Punkt erweitern will.

---

## Idee B – Ein klappbarer „Sets“-Ordner nur in der Berufs-Mid-Nav

**Kern:** Kein neuer Linker-Reiter. In Schmiede/Leder/… gibt es **einen** Mid-Eintrag `Sets (n)` (oder `Herstellbare Sets ▸`). Klick öffnet die Set-Liste *innerhalb* derselben Mid-Spalte (zweite Ebene) oder als Unterliste. Specs und Slot-Gruppen bleiben sichtbar darüber/darunter ohne 40 Set-Zeilen.

### Skizze B – Mid mit Ordner

```text
Berufe → Lederverarbeitung

┌──────────────────────────┐
│ Auswählen                │
│ - Lederverarbeitung -    │
├──────────────────────────┤
│ ▸ Sets (28)              │  ← ein Zeile; aufgeklappt:
│    · Teufelssaurier (2)  │
│    · Schwarze Drachen…   │
│    · Forever-Azur (16)   │
│    · …                   │
│ Spezialisierung · Drachen│
│ Spezialisierung · Element│
│ Spezialisierung · Stamm  │
│ Lager / Geräte           │
│ Reagenzien               │
│ Lederhelme               │
│ …                        │
└──────────────────────────┘
```

### Fluss B

```mermaid
flowchart TD
  Mid[Mid-Nav Beruf] --> SetsFolder[Eine Zeile: Sets n]
  Mid --> Specs[Specs]
  Mid --> Cats[Slot / Kategorie]
  SetsFolder -->|aufklappen oder Drill-in| SetList[Set-Namen]
  SetList --> Pieces[Rechts: Set-Teile]
  Cats --> Recipes[Rechts: Einzelrezepte]
```

**Vorteile:** Keine neue Hauptkategorie; Sets bleiben „am Beruf“; Mid wird kurz, solange der Ordner zu ist.  
**Nachteile:** Braucht echte Hierarchie/Collapse in Nav3 (heute eher flach) – etwas mehr UI-Arbeit; Forever-Set-Liste bleibt lang *innerhalb* des Ordners.  
**Empfehlung:** gut, wenn die linke Kategorie-Leiste unverändert bleiben soll.

---

## Idee C – Sets nur unter Sammlungen; Beruf komplett ohne Set-Reiter

**Kern:** CraftableSets **nur** noch über den bestehenden Sammlungen-Einstieg „Herstellbare Sets“ (bereits vorhanden). Injection der `craftset_*`-Gruppen in die Berufs-Entries **entfernen**. Beruf-Mid = Specs + Kategorien. Einzelteile weiter in Slot-Gruppen.

### Skizze C – Zwei getrennte Wege

```text
Weg 1 – Set denken
  Sammlungen → Herstellbare Sets → (optional Beruf-Filter) → Set → Teile

Weg 2 – Beruf denken
  Berufe → Schmiedekunst → Plattenhelme / Specs → Einzelrezept
  (kein „Set · Forever-…“ mehr)

┌────────────┐     ┌────────────┐
│ Sammlungen │     │ Berufe     │
│►Herst.Sets │     │►Schmiede   │
│  …         │     │  Specs     │
│            │     │  Helme …   │
└─────┬──────┘     └─────┬──────┘
      │                  │
      ▼                  ▼
  Set-Übersicht     Slot-Rezepte
  (alle Berufe)     (inkl. Set-Teile)
```

### Fluss C

```mermaid
flowchart LR
  subgraph collections [Sammlungen]
    HS[Herstellbare Sets]
    HS --> S[Set]
    S --> T1[Teile]
  end
  subgraph professions [Berufe]
    P[Beruf] --> Spec[Specs]
    P --> Cat[Kategorien]
    Cat --> T2[Einzelrezepte]
  end
```

**Vorteile:** Geringster Eingriff in die Hauptnavigation; nutzt vorhandene Dual-Entry-Hälfte; Mid sofort entlastet.  
**Nachteile:** „Herstellbare Sets“ konkurriert mental mit anderen Sammlungen; ohne Beruf-Untergruppen in Sammlungen bleibt die Set-Liste dort ggf. auch lang (dann Beruf-Filter/Untergruppen nachrüsten – Annäherung an A, aber unter Sammlungen).  
**Empfehlung:** schnellste Entlastung; inhaltlich nah an A, nur ohne neuen linken Reiter.

---

## Bewertung (Feedback, keine Entscheidung)

| Kriterium | A | B | C |
|---|---|---|---|
| Mid-Nav entlasten | stark | stark (wenn zu) | stark |
| Sets leicht findbar | sehr stark | stark | mittel–stark |
| Passt zu Divine517-Vorschlag | **ja** | teilweise | teilweise |
| UI-Aufwand | mittel | höher | niedrig |
| Doppelte Set-Reiter vermeiden | ja | ja | ja |
| Specs unangetastet | ja | ja | ja |

**Einordnung:**  
- **A** = klarste Produktgeschichte („das ist der Set-Browser“).  
- **B** = kompakt, wenn Collapse kommt.  
- **C** = pragmatischer Sofortweg über Sammlungen.

Gemeinsame Regeln für alle drei Varianten:

1. Set-Reiter aus der flachen Berufs-Mid **entfernen** (Injection abschalten oder ersetzen).  
2. Einzelteile **weiter** in den Berufskategorien listen.  
3. Specs beim Beruf lassen.  
4. Labels kürzen (`Forever-` / doppeltes `-Set`), unabhängig von A/B/C.  
5. Qualitätsrahmen für Rezept-Icons (hergestelltes Item) separat – betrifft die rechte Liste, nicht die Set-Navigation.

---

## Nächster Schritt (wenn gewünscht)

Divine517 wählt A, B oder C (oder Hybrid: C jetzt, A später). Danach gezielte Umsetzung – dieser Bericht allein ändert keinen Code.

*Ende Skizzenbericht.*
