# Analyse – „Alles durchgehen“ / Schmiedekunst buggy

**Datum:** 22. November 2026  
**Anlass:** Ingame-Feedback Ulli – Schmiedekunst unordentlich/buggy; Forderung, alle Bereiche sauber durchzugehen  
**Datenbasis:** `Data/Crafting/*_complete.lua`, `docs/_analyse_berufe_dump_v2_2026_11_22.json`, frühere Gesamtprüfung

---

## 1. Feedback (ehrlich)

Du hattest recht: **„Alles durchgehen“ ist für die Berufe nicht erledigt.**

Was passiert ist:
- Früher: Enchanting stark nachgezogen (Sonstiges → 0)
- Danach: Massen-Rebuild aller Berufe (`*_complete.lua`) + DE-Namen + Skill-Sortierung
- Master-Auftrag ab 22.11.: Fokus **Quellen/Dropchancen**, nicht Berufskategorien neu

Was du jetzt siehst (Schmiedekunst):
- Kategorien existieren (Waffen, Rüstungsslots, …)
- **Sonstiges steckt noch voll** mit Dingen, die dort nicht hingehören
- Gefühl „buggy / nicht richtig geordnet“ ist damit **belegt**, kein Einbildungsproblem

Das ist ein **Daten-/Klassifikationsproblem**, kein reines UI-Problem. `ProfessionSort` sortiert nur innerhalb einer Gruppe nach `minSkill` – falsche Gruppe bleibt falsch.

---

## 2. Ist-Zustand aller Crafting-Module (Scan)

| Beruf | Spells | Sonstiges | Gruppen | Bewertung |
|---|---:|---:|---:|---|
| Verzauberkunst | 262 | **0** | 19 | OK (früherer Fokus) |
| Ingenieurskunst | 275 | **0** | 8 | OK strukturell |
| Gifte | 20 | 0 | 1 | OK |
| Lederverarbeitung | 593 | 8 | 13 | weitgehend OK |
| Schneiderei | 471 | 6 | 13 | weitgehend OK |
| Alchemie | 202 | 16 | 9 | Sonstiges noch zu groß |
| **Schmiedekunst** | **512** | **66** | 17 | **PROBLEM – Priorität 1** |
| Erste Hilfe | 32 | 9 | 3 | klein, aber Sonstiges hochanteil |
| Kochkunst | 133 | 4 | 2 | nur 2 Gruppen – grob |
| Bergbau | 18 | 3 | 2 | klein |
| Kräuter/Angeln/Kürschner | je 3 | 3 | — | praktisch nur Sonstiges/Items |

**Schmiedekunst ist der lauteste Ausreißer** unter den großen Herstellungsberufen.

---

## 3. Schmiedekunst – was in „Sonstiges“ steckt (Stichprobe)

Aus `Blacksmithing_complete.lua` / SpellNames_deDE:

| SpellId | Name (deDE) | Sollte eher nach … |
|---|---|---|
| 16965 Kahlholzhacke | Axt | Waffen – Äxte |
| 16970 Dämmerungsschneide | Waffe | Waffen – Schwerter/Äxte (nach Typ) |
| 16980 Runenschneide | Waffe | Waffen |
| 16985 Verderbnis / 16986 Blutkralle | Waffen | Waffen |
| 20890 Dunkeleisenhäscher | Waffe | Waffen |
| 23638–23653 (Schwarze Amnestie, Schattenzorn, …) | Waffen | Waffen |
| 19666–19669 *Dietrich | Dietrich | Materialien / Werkzeuge (eigene Gruppe) |
| Forever-IDs 12xxxxx / 125xxxx | oft namensschwach klassifiziert | Slot-/Waffengruppe nach Itemklasse |

**Ursache:** Klassifikator im Rebuild hing an Keywords (EN/DE Slot-Wörter). Viele Schmiede-Waffen- und Setnamen ohne „Sword/Axe/Helm“… landeten in Sonstiges. Enchanting hatte klarere Namensmuster → dort Sonstiges = 0.

---

## 4. Abgleich zu deiner Forderung „ALLES“

| Gefordert | Stand Analyse |
|---|---|
| Alle Berufe strukturieren, nicht nur Enchanting | **PARTIAL** – Module da, Qualität ungleich |
| Sinnvolle Gruppen, wenig Sonstiges | **FAIL** bei Schmiedekunst (66); Alchemie/Erste Hilfe auch schwach |
| Sortierung nach Fertigkeit | Code **PASS** (`ProfessionSort.lua`) – hilft nicht bei Falschgruppe |
| Deutsche Namen | vorhanden (SpellNames_deDE) |
| Materialien inline / Fundort | UI vorhanden; Fundort abhängig von Muster-Item + Dropdaten |
| Master Drop%/Quellen | separat **PARTIAL/PASS** – ersetzt keine Berufskategorien |
| Ingame „fühlt sich richtig an“ | **FAIL** laut deinem Test Schmiedekunst |

---

## 5. Weitere mögliche „buggy“-Eindrücke (zu prüfen)

1. **Doppelte Wahrnehmung:** alte `.lua` + `_complete` – TOC lädt `_complete`; Sync muss aktuell sein  
2. **Icons:** Item-Vorzug über Spelltextur (`Profession_IconPreferItem`) – bei fehlendem createdItem wieder W-Logo  
3. **Fundort-Zeile** nur bei Rezepten – bei reinen Craft-Spells ohne `recipeItemId` leer (kein Bug, Datenlücke)  
4. **Kochkunst** nur 2 Gruppen – wirkt „nicht geordnet“, auch wenn Sortierung greift  

---

## 6. Fazit der Analyse

- Dein Feedback ist **berechtigt**.  
- Der Master-Dropchancen-Auftrag hat die Berufs-Neuordnung **nicht** abgeschlossen.  
- Nächster Arbeitsauftrag muss **explizit alle Berufe**, Priorität **Schmiedekunst Sonstiges → Fachgruppen**, dann Alchemie/Kochkunst/Erste Hilfe, Smoke + Ingame.

Rohdump: `docs/_analyse_berufe_dump_v2_2026_11_22.json`
