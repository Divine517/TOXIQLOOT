# TOXIQLOOT 1.1.2 – Rezeptdetails, Drag-Fenster, Quellen-Aufklappen

**Stand:** lokal 1.1.2 (kein GitHub/WowUp-Publish)  
**Basis:** Chatlink-Fix 1.1.1 bleibt (`Services/Items_ChatLink.lua`, CHATLINK vor Detailpanel).

## Geliefert

| Bereich | Umsetzung |
|---|---|
| Berufs-Detail A/B/C | `ShowProfessionMats` in `UI/Main-nav3-dyn.lua`: Created, Materialien, Rezeptgegenstand + Fundort; Scroll + variable Höhe |
| `recipeItemId` | `ns:GetRecipeItemIdForSpell` – ProfessionDB / Forever-Map / `RecipeSourceDetails.ri` |
| Alle 13 Berufe | Gemeinsamer Pfad `ns:ProfessionMats(spellId)` über TOC `*_effects_v1.lua` – keine Kochkunst-Sonderlösung |
| Drag + Persistenz | Titelleiste `RegisterForDrag`; `TOXIQLOOTDB.matsFrame = { point, x, y }`; Clamp/Sanitize in `Core/Settings.lua` |
| Quellen-Aufklappen | Linksklick Itemzeile → Expand-in-list; Shift = Chatlink; Rezeptzeilen → Detailpanel |
| Acquisition-Dienst | `Services/ItemAcquisition.lua` → `GetItemAcquisitionView` (max 10 Everloot, Registry, Vendor, Fraktion, Classic-Ref) |

## Grenzen (eingehalten)

- Keine Nav3-Neustrukturierung
- Keine Loot-/Preis-/Everloot-Rohdatenänderung
- Keine Fake-Links / kein Forge `|Hitem:…::::::::80`
- Spyglass: keine Candidate-/name-match-NPCs für Drop%
- GitHub 1.1.0 / WowUp unberührt

## Offline-Smoke

```text
python tools/smoke_rezeptdetails_quellen_1_1_2.py
python tools/smoke_chatlink_paths_1_1_1.py
```

Erwartung: PASS; Version 1.1.2; ItemAcquisition in TOC; Sunny Tea `1249961` → Created `249869`, Rezept `249883`.

## Beruf-Testmatrix (Datenpfad)

Gemeinsamer UI-Pfad für alle `prof`-IDs. Stichproben aus Forever ProfessionDB (Offline):

| Beruf | prof | Stichprobe (Spell) | Hinweis |
|---|---|---|---|
| Erste Hilfe | 1 | Forever-Stichprobe im Smoke | A/B/C + Lehrer-Hinweis wenn kein `ri` |
| Schmiedekunst | 2 | Forever-Stichprobe im Smoke | Rezept-Item wenn gemappt |
| Lederverarbeitung | 3 | Forever-Stichprobe im Smoke | wie oben |
| Alchemie | 4 | Forever-Stichprobe im Smoke | wie oben |
| Kräuterkunde | 5 | oft wenig Created | „Kein hergestellter Gegenstand“ ok |
| Kochkunst | 6 | **1249961 Sonniger Tee** | Created 249869, Rezept 249883, `ri` in Details |
| Bergbau | 7 | oft wenig Created | wie Kräuterkunde |
| Schneiderei | 8 | Forever-Stichprobe im Smoke | wie oben |
| Ingenieurskunst | 9 | Forever-Stichprobe im Smoke | wie oben |
| Verzauberkunst | 10 | `itemId=0` möglich | kein „?“-Slot; Text „Kein hergestellter Gegenstand“ |
| Angeln | 11 | wenige Spells | Panel trotzdem öffnen |
| Kürschnerei | 12 | oft wenig Created | wie Kräuterkunde |
| Schurken-Gifte | 13 | Forever-Stichprobe im Smoke | wie oben |

## Ingame-Abnahme (Ulli)

- [ ] Sonniger Tee: A Created / B Mats / C Rezeptname (nicht nur `#249883`) + Fundort
- [ ] Detailfenster ziehen → `/reload` → Position bleibt
- [ ] Item-Linksklick Expand: Drop/Vendor-Zeilen, max 10 + „+N weitere“, kleine Stichprobe = „Unbekannt“
- [ ] Shift-Klick Item & Rezept: authentischer Chatlink
- [ ] Kategoriewechsel schließt Expand
- [ ] Stichprobe mind. 2 weitere Berufe (z. B. Verzauberkunst + Schmiedekunst)

**Ingame-Status:** UNKNOWN bis Ulli getestet hat.

## Geänderte / neue Dateien

- `Services/Profession.lua` – `GetRecipeItemIdForSpell`, `ProfessionMats.recipeItemId`
- `Services/ItemAcquisition.lua` – **neu**
- `UI/Main-nav3-dyn.lua` – Mats A/B/C, Drag, BuildItemView/Expand
- `Core/Settings.lua` – `matsFrame`
- `Core/Init.lua` / `TOXIQLOOT.toc` / `TOXIQLOOT_Forever.toc` – **1.1.2**
- `tools/smoke_rezeptdetails_quellen_1_1_2.py` – **neu**
- dieses Dokument
