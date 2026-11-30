# TOXIQLOOT 1.1.2 – Letzter Datencheck BoE 40+

**Fokus:** nur (1) RequiredLevel der 83 ForeverDB-only-IDs und (2) BoE-Bindung der 139 ohne Sparse-Nachweis.  
**Basis:** 140 Kandidaten mit RequiredLevel ≥ 40 (43 Episch / 97 Selten).  
**Datum:** 2026-11-27 · **Keine Implementierung**

---

## 1. RequiredLevel – die 83 ForeverDB-only-Fälle

### Feldzuordnung

In ForeverDB `D.item` gilt laut Schema und Zeilenform:

`{ name, quality, reqLevel, itemLevel, class, subclass, inventoryType, icon, ... }`

| Prüfung | Ergebnis |
|---|---|
| 3. Wert = reqLevel, 4. = itemLevel | Bestätigt (README + Zeilen) |
| Verwechslung mit ItemLevel? | **Nein.** Bei 83: `req == ilvl` kommt **0×** vor; typisch `ilvl − req = 5` (68×), einmal 6 |
| Abgleich wo ATT existiert (57 der 140 ≥40) | `fdb.req == att.lvl` in **57/57**; `att.lvl` war zuvor gegen Sparse.`RequiredLevel` (7/7) verifiziert |
| Die 83 in ATT ItemDB? | **0/83** – deshalb „nur FDB“ |
| Die 83 in ItemSparse? | **0/83** |

**Fazit Stufe:** Das genutzte ForeverDB-Feld ist **RequiredLevel**, nicht ItemLevel. Für die 83 bleibt die Stufe **plausibel abgeleitet (Research)**, nicht client-Sparse-/ATT-bestätigt.

### Epische Stichprobe (alle 41 FDB-only-Epics)

Alle 41 liefern eine Item-Zeile `quality=4` mit reqLevel ≥ 40 (Beispiele: Krol Blade 51/56, Alcor 58/63, Destiny 52/57, Teebu 60/65). Schmuck/Trinkets oft `ilvl=nil`, req trotzdem gesetzt (z. B. Lifestone req 51, Freezing Band 47) – kein automatisches „ilvl als Stufe“.

**Abweichungen / Restunsicherheit**

- Keine Quellkonflikte Sparse/ATT/FDB in der Schnittmenge.  
- **Unbestätigt clientseitig:** alle **83** (41E / 42S) ohne Sparse und ohne ATT.  
- ID-Kollisionen in ForeverDB über Tabellen hinweg möglich (z. B. `647` auch als Quest-Titel) – Auswertung muss **`D.item`** nutzen; die Itemzeile „Destiny“ ist die relevante.

---

## 2. BoE-Bindung – die 139 ohne direkten Nachweis

### Was die vorhandenen Dateien hergeben

| Quelle | Bindungsinfo zu den 140 |
|---|---|
| ItemSparse `Bonding` | **1×** `Bonding=2` (BoE): Item **810**; sonst keine Sparse-Zeile unter den 140 |
| ATT ItemDB | **57** der 140 vorhanden; Feld `b` bei **keiner** dieser 57 gesetzt (keine `b=1`/`b=2`) |
| ATT WorldDrops-Lua | keine `b=` / keine BindOnEquip-Annotation an Items |
| AtlasLoot Forever WorldEpics | nur IDs/Gruppen, **keine** Bindungsfelder |
| ForeverDB `D.item` | **kein** Bonding-Feld |

Zusätzliche direkte BoE-Belege in den geprüften Lokalquellen: **keine**.

### Einstufung (nicht löschen)

| Status | Anzahl | Grundlage |
|---|---:|---|
| **Bestätigtes BoE** | **1** | Sparse `Bonding=2` (810) |
| **Begründet abgeleitet** | **42** | Übrige ≥40-IDs aus AtlasLoot **World Epics** (Katalog = epische BoE-Weltbeute); Weltbeute-Herkunft allein zählt hier nur zusammen mit diesem etablierten Katalog, nicht als Allgemeinbeweis |
| **Ungeklärt** | **97** | ≥40-Selten aus ATT-WorldDrops-Zweig ohne Bonding-Feld; fehlende Daten ≠ BoE |

Weltbeute-Herkunft allein wurde **nicht** als BoE-Beweis gewertet.  
Kein belastbarer Gegenbeleg (z. B. Sparse BoP) für die 139 – daher **kein Still-Löschen**.

---

## 3. Empfehlung zur Übernahme der 140

**Ja – verantwortbar als gefilterte Kandidatenliste für die vereinbarte Nav**, mit ehrlichem Datenstatus:

1. **Stufe ≥ 40:** für 57 IDs ATT(+FDB)-gestützt; für **83** nur ForeverDB-reqLevel (Feld korrekt, Belegstärke Research). Cutoff/Sortierung damit **nutzbar**, Restunsicherheit dokumentieren.  
2. **BoE:** nur **1** hart bestätigt; **42** World-Epics begründet ableitbar; **97** Bindung offen. Modul-/UI-Anspruch nicht als „100 % Sparse-BoE-verifiziert“ verkaufen.  
3. **Keine** der 140 wegen fehlender Bindung streichen.

**Kurz:** Die 140 können für „Episch/Selten, RequiredLevel ≥ 40, AtlasLoot-5“ übernommen werden, wenn Stufe-Research und offene Bindung bei 97 Selten akzeptiert und transparent gehalten werden. Harte BoE-Sicherheit ist mit den vorliegenden Dateien **nicht** herstellbar.
