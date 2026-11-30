# TOXIQLOOT 1.1.2 – Abgleich nur gegen Wowhead Forever (aktueller Patch)

**Datum:** 2026-11-28  
**Auftrag:** Daten nur mit dem abgleichen, was auf **Wowhead Forever EN** (ggf. DE) für den aktuellen Forever-Stand existiert.  
**Methode:** Einzel-/Serienprüfung von Item-/NPC-Seiten unter `https://www.wowhead.com/forever/…` (kein Massen-Bulk-Export).  
**Addon-Fokus dieser Runde:** aktive **Welt**-Daten (`BoEWeltbeute_40plus_v2`, `WorldBosses`).  
**Zusatzbeleg Client:** Wago `Item_1.60.1.71037` nur zur Einordnung, wenn Wowhead Captcha/404 liefert – **kein Ersatz** für „steht auf Wowhead Forever“.

---

## 1. Patch- / Quellenkontext

| Quelle | Stand dieser Prüfung |
|---|---|
| Wowhead Forever EN | erreichbar (`/forever/`, Item-/NPC-Seiten) |
| Wowhead Forever DE | **nicht** parallel abgeschlossen (nach Rate-Limit/Captcha gestoppt) |
| Rate-Limit | Nach ca. **50** Item-Abrufen: **Human Verification** – Rest der 140+62 IDs **nicht** serverseitig WH-fertig geprüft |
| Forever-Client Item CSV | Build **1.60.1.71037** (lokal) – Existenz im Client ≠ WH-Seite |

NPC-Stichprobe: `https://www.wowhead.com/forever/npc=6109` (**Azuregos**) existiert (Boss, Azshara, Drops-Liste).

---

## 2. Was auf Wowhead Forever EN bestätigt wurde (vor Captcha)

Aus der erfolgreichen Serie (BoE-Kandidaten, `item=`-Seiten mit Titel `… - Item - WoW Forever`, HTTP 200):

### 2.1 Passend zur BoE-40+-Idee (BoE + oft „World drop“)

Beispiele mit **Binds when equipped** und sichtbarer Forever-Itemseite u. a.:

647 Destiny (req 52), 809 Bloodrazor (45), 810 Hammer of the Northern Wind (49), 833 Lifestone (51), 871 Flurry Axe (42), 942 Freezing Band (47), 943 Warden Staff (43), 944 Elemental Mage Staff (56), 1168/1169 Schilde, 1263 Brain Hacker, 1315/1443/1447 Schmuck, 1728 Teebu (60), 1979 Wall of the Dead, 2099/2100 Distanz, 2163/2164, 2243–2246, 2291, 2801, 2824, 2915, 3075, 3475, 4090/4091, 5267 Scarlet Kris, 6660 Julie’s Dagger, …

RequiredLevel auf WH EN stimmte in diesen Fällen mit unseren gespeicherten req-Werten überein (Stichprobe).

### 2.2 Auf Forever-WH vorhanden, aber **nicht** BoE

| ID | Name (EN) | Bindung WH Forever | Bemerkung |
|---|---|---|---|
| **811** | Axe of the Deep Woods | **picked up (BoP)** | trotzdem „World drop“-Erwähnung |
| **812** | Glowing Brightwood Staff | **picked up (BoP)** | World drop |
| **940** | Robes of Insight | **picked up (BoP)** | World drop |

→ In der aktiven **BoE**-Liste (Episch) derzeit **fehlklassifiziert** relativ zu Wowhead Forever.

### 2.3 Auf Forever-WH vorhanden, BoE, aber **ohne** klare „World drop“-Kennzeichnung (Stichprobe)

754, 1203, 1713, 1720, 1721, 2564, 2815, 4696, 5266, 6622  

→ Existenz Forever-WH ok; **Weltbeute-Herkunft auf WH nicht belegt** (Herkunft weiter offen).

### 2.4 Frühere Einzelprüfung vor der Serie

| ID | Ergebnis |
|---|---|
| **20698** Elemental Attuned Blade | Fetch lieferte **kein** normales Item-Titel-Muster / wirkte wie **nicht gelistet** (404-artig); **im Forever-Client-Item CSV aber vorhanden** |
| **19132 / 18542 / 17070** (Weltboss-Beute) | ebenfalls **kein** normales Forever-Item-Listing in der frühen Stichprobe; **im Client-CSV vorhanden** |

Interpretation: Wowhead Forever ist für manche Client-IDs noch lückenhaft – **„fehlt auf WH“ ≠ „fehlt im Forever-Client“**. Für strikten WH-only-Zuschnitt wären diese IDs **ungeklärt bis WH-Seite existiert**.

---

## 3. Was fehlt / unvollständig ist (Protokoll)

### A – Prüfung unvollständig (technisch)

- **~90+** der 140 BoE-IDs und **alle 62** WorldBoss-IDs: WH-Serienabruf nach Captcha **abgebrochen**  
- **DE**-Seiten (`/forever/de/item=…`) in dieser Runde **nicht** systematisch geprüft  

### B – Inhaltlich auffällig gegen BoE-Anspruch (WH EN belegt)

| Kategorie | IDs | Empfehlung |
|---|---|---|
| BoP auf Forever-WH, stehen in BoE Episch | **811, 812, 940** | aus BoE-Nav nehmen oder Status klar als Nicht-BoE führen |
| BoE auf WH, kein World-drop-Hinweis | 754, 1203, 1713, 1720, 1721, 2564, 2815, 4696, 5266, 6622 | Herkunft nachprüfen; nicht still als Weltbeute belassen ohne zweiten Beleg |
| WH-Listing zweifelhaft / fehlend, Client hat ID | **20698**, diverse Weltboss-Items | nicht löschen nur wegen WH-Lücke; WH später nachziehen |

### C – Bewusst nicht „fehlend“ (Filter, kein WH-Fehler)

- 10 AtlasLoot-Weltepics mit req &lt; 40 (z. B. 873 Staff of Jordan): auf Forever-WH **vorhanden**, aber **außerhalb** BoE-40+-Filter; 873 zudem WH **BoP**

### D – Neu relativ zu öffentlichem GitHub 1.1.0 (Addon, nicht WH)

| Neu / geändert lokal | Kurz |
|---|---|
| `BoEWeltbeute_40plus_v2` | BoE Episch \| BoE Selten, 140 IDs, AtlasLoot-5 |
| Weltbosse weiter aktiv | 62 IDs (AtlasLoot-Parität Classic-WB) |
| Berufe Forever-first, Sets, Specs, … | seit 1.1.0 lokal, nicht Thema dieser WH-Stichprobe |

### E – Keine Notfall-ID-Ergänzung in dieser Runde

Es wurden **keine** neuen Item-IDs ins Addon geschrieben: Captcha verhinderte den vollständigen WH-Durchlauf; ohne belastbare Forever-WH-Bestätigung keine Massenergänzung.

---

## 4. Kurzfazit

1. **Wowhead Forever EN** bestätigt für eine große Stichprobe der BoE-40+-Epics: Item existiert, oft BoE, oft World drop, req passt.  
2. **Drei Epics in unserer BoE-Liste sind laut Forever-WH BoP** (811, 812, 940) – das ist der klarste Korrekturbedarf.  
3. **Vollabgleich 140+62 gegen WH** ist **nicht fertig** (Captcha).  
4. **DE** noch offen.  
5. Client-CSV und WH können auseinanderlaufen (z. B. 20698) – für „existiert in Forever“ zählt der Client; für „steht in der Forever-Web-DB“ zählt WH.

**Nächster sinnvoller Schritt (nach Freigabe):** Captcha manuell lösen oder WH EN+DE stückweise nachziehen; dann gezielt **811/812/940** aus BoE entfernen und die „kein World drop“-Liste herkunftsprüfen – erst danach ggf. fehlende WH-bestätigte IDs ergänzen.
