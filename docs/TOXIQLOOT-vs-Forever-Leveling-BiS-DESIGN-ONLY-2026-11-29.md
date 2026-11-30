# TOXIQLOOT vs Forever Leveling BiS – **nur Design**

**Datum:** 2026-11-29 · Analyse only, nichts umsetzen  
**Scope:** Optik / Look & Feel. Keine Feature-, Daten- oder Produktvergleiche.  
**Quellen:** CurseForge-Gallery (`docs/_ref_forever_leveling_bis_2026_11_29/`), BiS `Theme.lua` (lokal v1.7.2), TOXIQLOOT `UI/Theme.lua` + Ingame-UI.

---

## 1. Verwandtschaft

Beide sitzen in derselben **Modern-Dark**-Familie: kühles Schwarzblau, flache Flächen, weiches Gold in Titeln, Mint als Auswahl-/Akzentfarbe (`|cff33ff99` / `{0.2, 1, 0.6}`).

TOXIQLOOT benennt das explizit als Vorlage (`Theme.lua` Header). Die RGB-Stufen sind praktisch deckungsgleich.

---

## 2. Palette (1:1-Abgleich)

| Rolle | BiS Modern | TOXIQLOOT | Eindruck |
|---|---|---|---|
| Fenstergrund | WINDOW `0.059 / 0.067 / 0.082` | gleich | identisch |
| Versenkte Leiste | TRACK `0.035 / 0.039 / 0.05` | gleich | identisch |
| Karten / Box | BOX `0.082 / 0.094 / 0.118` | CARD gleich | identisch |
| Buttons / Felder | SURFACE `0.125 / 0.141 / 0.173` | gleich | identisch |
| Auswahl erhöht | RAISED `0.165 / 0.184 / 0.224` | gleich | identisch |
| Kante | BORDER `0.2 / 0.22 / 0.26` | gleich | identisch |
| Titelgold | TITLE `0.91 / 0.77 / 0.35` | gleich | identisch |
| Mint-Akzent | GAIN `0.2 / 1 / 0.6` | ACCENT gleich | identisch |
| Gedämpft | DIM `0.6 / 0.63 / 0.68` | gleich | identisch |

**Design-Urteil Farbe:** TOXIQLOOT trägt BiS-Modern als Haut. Wer die Fenster ohne Inhalt sieht, erkennt dieselbe Marke von Dunkelheit und Mint.

---

## 3. Chrom & Fensterbau

| Element | BiS Modern (Gallery) | TOXIQLOOT | Nähe |
|---|---|---|---|
| Rahmen | Flat, 1px-Kante, wenig Relief | Flat, `WHITE8x8`-Backdrop, 1px | hoch |
| Titelleiste | Emblem + Gold-Name, Utility rechts | Mint-Wortmarke `TOXIQ`LOOT, Utilities rechts | mittel–hoch |
| Opacity | einstellbar (~0.95 Default) | fest ~0.97 am Hauptfenster | hoch |
| Scroll | schmal, unauffällig | schmal (Scrollbar-Helper) | hoch |
| Auswahl | Gold-Unterstrich Tabs / RAISED Chips / Mint-Gains | 3px Mint-Streifen links + RAISED-Fläche | verwandt, anderes Widget |
| Karten | helle Soft-Cards über WINDOW | Zeilen als leichte Flächen | ähnlich, TOXIQ eher „Listenzeile“ als Card-Stack |

---

## 4. Typografie & Textfarben

| | BiS | TOXIQLOOT |
|---|---|---|
| Headers | weiches Gold | weiches Gold / Title |
| Body | helles Grau/Weiß | `T.TEXT` hell |
| Meta / inaktiv | DIM | DIM |
| Itemqualität | Blizzard-Qualitätsfarben in Links | Qualitätsrahmen + Name-Farben |
| Schriftgröße | Display-Setting (−2…+1) | Standard GameFont*, kein Theme-Slider |

Optisch dieselbe Hierarchie Gold → Hell → Dim. TOXIQ wirkt in Rezeptzeilen **textreicher** (Skill + Fundort + IDs in einer Zeile) → dichter, etwas „DB-mäßiger“.

---

## 5. Komposition (nur Form, nicht Inhalt)

**BiS:** breites Hauptfenster, starke **Horizontal**-Navigation (Tabs), oben eine Filter-Chip-Leiste, links schmale Kontextliste, rechts luftige Ergebnisblöcke mit Gain-Chips als farbige Inseln.

**TOXIQLOOT:** **Drei vertikale Spalten** (Kategorie | Baum | Liste), Suche oben rechts, Detail als separates schmales Nebenfenster. Weniger Chip-Schmuck, mehr tabellarische Zeilen.

Gleiche Farbwelt, **andere Silhouette**. BiS wirkt „Dashboard mit Blöcken“, TOXIQ „Explorer mit Listen“.

---

## 6. Was BiS-Design hat, TOXIQ (noch) nicht spiegelt

Nur Design-Beobachtung:

1. **Theme-Varianten** (Classic / Elwynn) – TOXIQ nur eine Modern-Linie  
2. **Gain-Chips** als starkes Mint/Rot-Signal in der Zeile  
3. **Panel-Icons** vor Sektions-Titeln  
4. **Einstellbare** Opacity / Accent (Gold vs Klasse) / Textgröße  
5. Etwas **mehr Weißraum** zwischen Sektionsblöcken in den Gallery-Shots  

---

## 7. Was TOXIQ designseitig schon trifft

- Sofort erkennbare BiS-Modern-DNA (Palette + Flat + Mint)  
- Klare aktive Zustände (Mint-Streifen)  
- Dunkle Side-Tracks vs. helleres Content  
- Titelleiste und Suche im gleichen „Utility-Chrome“-Geist  

---

## 8. Kurzfazit Design

| Frage | Antwort |
|---|---|
| Ist TOXIQLOOT optisch von BiS Modern inspiriert? | **Ja – bewusst und messbar (gleiche RGB).** |
| Wirkt es wie ein Skin-Klon 1:1? | **Nein.** Gleiche Farben, andere Fenster-Silhouette und Zeilen-Dichte. |
| Wie nah ist das Look & Feel? | **Haut ~90 %**, **Körperbau ~40–50 %.** |

Zwei Addons, eine Design-Familie. Genau so ist die Vorlage gemeint: **Look**, nicht Produkt.

---

*Ende Design-Bericht.*
