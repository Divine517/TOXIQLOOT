# TOXIQLOOT 1.1.2 – Datenabgleich + UX Variante A – Abschluss

**Auftraggeber:** Divine517  
**Koordination:** Cursor Auto  
**Datum:** 2026-11-26  
**Freigabe:** Umsetzung dieses Auftrags  
**Veröffentlichung:** **kein** Commit / Push / Release  

---

## 1. Kurzfazit

Umgesetzt und offline geprüft:

1. **Quellen:** B14 WoW Forever Talent im Katalog + Regeln (Vergleich Build **70753** vs TOXIQLOOT **71037**).  
2. **UX Variante A:** Hauptkategorie **Herstellbare Sets**; Sets aus Berufs-Mid entfernt; 82 Sets / 575 Teile erhalten.  
3. **Qualitätsfarben:** Rezeptzeilen nutzen Qualität des **hergestellten** Items.  
4. **Ketten statt Panzer** für Mail-Gruppenlabels (17).  
5. Offline-Smokes Variante A + Specs: **PASS**.  

**Gesamt: `PARTIAL`** – Offline stark verbessert; **Ingame-Abnahme offen**; SoD-Kategorienamen und Sonderfälle 1294289 / 461692 dokumentiert, nicht „weggezaubert“.

---

## 2. Quellenmatrix (dieser Auftrag)

| Quelle | Relevant | Tatsächlich geprüft | Ergebnis |
|---|---|---|---|
| A1 Wowhead Forever EN+DE | Ja (Pflicht bleibt) | Prior + Regel beibehalten | Dauerpflicht unverändert |
| A2 Wago 71037 | Ja | Ja (bestehendes Forever-Overlay) | Primäre Clientquelle TOXIQLOOT |
| B14 WoW Forever Talent | Ja | **Ja** Browser 2026-11-26 `/professions/` | 12 Berufe, Build **1.60.1.70753**, Clienttabellen; **kein** Schurkengifte; Vergleich only |
| B1 TheWoWDB | Ergänzung | Prior (16728 usw.) | Gegenprobe historisch |
| A3–A9 | je nach Bereich | Everloot/Spyglass/ATT indirekt aktiv | unverändert geladen |

**B14-Befund:** Fan-Projekt, tägliche Client-Importe; Learn-Ranks/Vendor nicht Beta-Wahrheit; älter als 71037 → **nie** stillschweigend 71037 überschreiben.

Katalog: `docs/TOXIQLOOT-QUELLENKATALOG.md` B14  
Regeln: `.cursor/rules/10-…mdc`, `00-…mdc`  
Protokoll: B14-Zeile in `TOXIQLOOT-QUELLEN-PRUEFPROTOKOLL.md`

---

## 3. UX – Variante A

| Vorher | Nachher |
|---|---|
| Sets unter Sammlungen **und** flach in Berufs-Mid | Eigene linke Kategorie **Herstellbare Sets** |
| Dutzende `Set · Forever-…` in Schmiede/Leder | Berufs-Mid: Specs + normale Kategorien (**0** `craftset_`) |
| Doppelte Navigation | Sammlungs-Eintrag „Herstellbare Sets“ entfernt |

Struktur: `Herstellbare Sets` → Mid Beruf (Schmiede / Leder / Schneiderei) → Sets → rechte Rezeptzeilen.  
Ingenieurskunst: **0** Sets im Katalog → kein leerer Eintrag.

Smoke: `tools/smoke_craftablesets_variant_a_2026_11_26.py` → **PASS** (beide TOCs).  
QA: `docs/_qa_craftablesets_variant_a_2026_11_26.json`

Specs bleiben beim Beruf; Reihenfolge Spezialisierung → Kategorien; Waffenschmied-Kinder direkt hinter Parent.

---

## 4. Qualitätsfarben

Rezeptzeilen: Ring + Name nach `ItemQuality(createdItemId)`.  
Ohne hergestelltes Item (z. B. Verzauberung): bisheriges Accent/Fallback – **keine** erfundene Farbe.  
Loot-Items unverändert qualitätsbasiert.

---

## 5. Beschriftungen Ketten

Mail-Gruppen: **Panzer*** → **Ketten*** (17 Labels).  
`ARMOR_PREFIX.mail = "Ketten"`.  
Gegenstandsnamen nicht blind ersetzt.

---

## 6. Datenabgleich (offline)

Rohdaten: `docs/_data_audit_abgleich_2026_11_26.json`

### Effects-Zeilen (aktiv)

| Beruf | Spell-Zeilen |
|---|---:|
| Alchemy | 202 |
| Blacksmithing | 506 |
| Cooking | 133 |
| Enchanting | 262 |
| Engineering | 275 |
| FirstAid | 32 |
| Fishing | 3 |
| Herbalism | 3 |
| Leatherworking | 593 |
| Mining | 18 |
| RoguePoisons | 26 |
| Skinning | 3 |
| Tailoring | 471 |
| **Summe** | **2527** |

### Abgleich Talent (70753) vs TOXIQLOOT (Auszug)

| | Talent Karte | TOXIQLOOT | Hinweis |
|---|---:|---:|---|
| BS | 512 entries | 506 Rezepte + Specs separat | nahe; Specs in ProfessionSpecs |
| LW | 596 | 593 + 3 Specs | nahe |
| Tailoring | 471 | 471 | gleich |
| First Aid | 32 | 32 | gleich |
| Schurkengifte | — | 26 | Talent hat Bereich nicht |

### Sonderfälle

| ID | Status |
|---|---|
| 16650–23629 (LW6) | Forever `prof=3`, nur LW Effects |
| 461692 | Forever vorhanden; dual LW+Tailoring bewusst |
| 1294289 | **kein** F[] in 71037; classic-only → **PARTIAL/UNKNOWN** |
| 818 Campfire | Forever; Restgruppe Cooking |
| SoD-Gruppen | je 1 Gruppe in 7 Berufen – Clientname; **PARTIAL** Relevanz |
| Catch-all Rest | Cooking/LW/Mining je 1 Gruppe |

**Kein** stilles Auffüllen fehlender Forever-Daten aus unbestätigtem Classic.

---

## 7. Vorher / Nachher (Pflichtpunkte)

| Nachweis | Ergebnis |
|---|---|
| Datensatz-Zahlen Kategorien | Effects 2527; Sets 82/575; craftablesets 3 Berufseinträge |
| Unbekannte Namen behoben | Mail-Labels Panzer→Ketten; Set-Labels gekürzt (kein Forever-) |
| Offen | 1294289, SoD-Namen, 3 Catch-all-Reste, Ingame |
| Deutsche Rüstung | Kettenhelme usw. (17) |
| Qualitätsfarben | Code-Pfad Rezept→created Item; Ingame noch offen |
| Keine Set-/Rezeptverluste | Smoke: 82/575; craftset auf Berufen = 0 |
| Keine unerwünschten Doppel-Set-Nav | Collections-Eintrag weg |
| 82 Sets | bestätigt |
| Hauptkategorie offline | PASS |
| Specs/Suche/Chatlink/… | Specs-Smoke PASS; übrige Kernpfade nicht regressiv angefasst außer Qualität/Nav |
| Quellen dokumentiert | B14 + Build-Konflikt 70753/71037 |
| Ingame | **offen** (Divine517) |

---

## 8. Geänderte Dateien (Auswahl)

- `docs/TOXIQLOOT-QUELLENKATALOG.md`, `TOXIQLOOT-QUELLEN-PRUEFPROTOKOLL.md`
- `.cursor/rules/00-…mdc`, `10-…mdc`
- `Services/Nav.lua`, `Services/CraftableSets.lua`, `Services/ProfessionSpecs.lua`, `Services/ProfessionGroupLabels_deDE.lua`
- `UI/Main-nav3-dyn.lua` (Qualität, craftablesets tree)
- `Data/Crafting/*` Mail-Gruppennamen (BS/LW/Engineering)
- Smokes + `docs/_qa_craftablesets_variant_a_2026_11_26.json`, `_data_audit_abgleich_2026_11_26.json`
- Sync: Forever-AddOns-Ordner aktualisiert

---

## 9. Ingame-Abnahmeliste (Divine517)

1. `/reload` – linker Reiter **Herstellbare Sets** sichtbar (nach Berufe).  
2. Sets nur dort; Schmiede/Leder-Mid **ohne** lange Set-Liste; Specs + Helme/Taschen erreichbar.  
3. Rezeptzeilen: Icon-Rahmen/Name nach Item-Qualität (Epic lila usw.).  
4. Leder: **Kettenhelme** (nicht Panzer).  
5. Weisenklinge: Detail Shift-Chat; Badge/Mats Forever.  
6. Stichprobe SoD-Gruppe + Rest „Wirkung unbekannt“.  
7. Suche, Favoriten, Fraktion, Drops, Preise Spot-Check.  
8. Erst danach Release-Freigabe.

---

## 10. Grenzen dieses Auftrags

- Kein vollständiger manuell-ID-für-ID-Abgleich aller Dungeon-/Raid-Items gegen Talent/Wowhead in einer Session (würde Massenabruf riskieren).  
- Systematischer Offline-Abgleich Berufe + Sets + dokumentierte Sonderfälle + Quellenregeln + UX A + Qualität **erledigt**.  
- Weitere Item-Namen „Unbekannt“ sind clientcache-abhängig → Ingame/`RequestItem`.

*Ende. Kein Commit/Push/Release.*
