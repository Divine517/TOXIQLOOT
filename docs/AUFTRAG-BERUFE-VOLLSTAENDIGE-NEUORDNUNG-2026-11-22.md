# Folgeauftrag – Berufe vollständig neu ordnen (nach Master)

**Datum:** 22. November 2026  
**Auftraggeber:** Ulli  
**Auslöser:** Ingame Schmiedekunst „alles buggy / nicht richtig geordnet“ + Forderung ALLES durchzugehen  
**Voraussetzung:** Master-Abschluss `docs/MASTER-AUFTRAG-ABSCHLUSS-VOLLSTAENDIG-2026-11-22.md`  
**Analyse:** `docs/ANALYSE-BERUFE-ALLES-DURCHGEHEN-2026-11-22.md`

---

## Ziel

TOXIQLOOT-Berufe so, dass Ingame gilt:

1. Jeder Beruf hat **klare deutsche Fachgruppen**  
2. **Sonstiges** nur für wirklich Unklassifizierbares (Ziel: so nah wie möglich an 0 bei großen Berufen)  
3. Innerhalb der Gruppe: Sortierung nach **minSkill** (bestehend beibehalten)  
4. Keine erfundenen Rezepte; IDs aus ProfessionDB ∪ Forever / Wago  
5. Architektur, UI-Navigation, Inline-Mats, Fundort-Zeile, Everloot-Dropdaten **nicht zerstören**

---

## Scope

### In Scope
- Alle `Data/Crafting/*_complete.lua` neu klassifizieren / nachziehen  
- Klassifikator verbessern (Item-InventarTyp / Waffenklasse aus Clientdaten, nicht nur Name-Keywords)  
- Schmiedekunst zuerst (66 Sonstiges)  
- Danach: Alchemie, Kochkunst, Erste Hilfe, Rest-Stichproben LW/Tailoring  
- Smoke-Skripte + TOC/Sync  
- Kurzer Ingame-Checkliste

### Out of Scope (dieses Folgepaket)
- Neue Raid-Bossfills erfinden  
- Wowhead scrapen  
- Veröffentlichung  
- DivineClipper / andere Projekte  
- Everloot neu importieren (bereits vorhanden; höchstens Fundort-Anbindung testen)

---

## Phasen

### Phase A – Sicherung
- Neues Backup-Verzeichnis (nicht Master-Backup überschreiben)  
- TOC und aktive Crafting-Module notieren  

### Phase B – Schmiedekunst (Priorität 1)
- Jeden Spell in Sonstiges: `createdItemId` → ItemClass / SubClass / InventoryType (Wago/Client-Dump)  
- Zuordnung:
  - Waffen nach Subclass (Axt, Schwert, Streitkolben, …)
  - Rüstung nach InventoryType
  - Schilde
  - Verbesserungen / Schleifsteine
  - Materialien / Barren / Dietrich → eigene Gruppe „Werkzeuge“ oder Materialien
- Ergebnisdatei: **neue** `Blacksmithing_complete_v2.lua` (oder Timestamp), TOC Prefer – Originale nicht löschen  

### Phase C – Übrige Berufe
Reihenfolge:
1. Alchemie (Sonstiges 16)  
2. Kochkunst (Gruppenstruktur erweitern)  
3. Erste Hilfe  
4. LW / Schneiderei Rest-Sonstiges  
5. Gathering nur wenn Spell-Listen sinnvoll  

Gleiche Regel: Client-Itemdaten vor reinem Namensraten.

### Phase D – Qualität
Automatisch:
- Sonstiges-Zähler vor/nach  
- Keine Spell-ID verloren  
- Keine Doppel-Zuordnung desselben Spells in zwei Gruppen  
- ProfessionSort unverändert wirksam  

Manuell (Ulli):
- Schmiedekunst: Waffen nicht mehr unter Sonstiges  
- Eine Rüstungsgruppe Skill-aufsteigend  
- Enchanting unverändert gut  

### Phase E – Bericht
Neuer Abschlussbericht nur für diesen Folgeauftrag (eigenes Doc).

---

## Akzeptanzkriterien

| Kriterium | Ziel |
|---|---|
| Schmiedekunst Sonstiges | **≤ 10** oder begründet dokumentierte Restliste |
| Enchanting Sonstiges | bleibt **0** |
| Engineering Sonstiges | bleibt **0** |
| Kein Spell verloren vs. Vorher-512 (BS) | **PASS** |
| Ingame subjektiv „geordnet“ | Ulli bestätigt oder dokumentierte Restbugs |
| Master-Dropdaten / KEYS-Fix | unangetastet oder nur Lesen |

---

## Risiken

- Forever-Items ohne klare ItemClass → bleiben Sonstiges (ehrlich lassen)  
- Falsche SubClass → lieber Sonstiges als falsche Waffengruppe  
- User-Regel „keine bestehenden Dateien überschreiben“ → immer `*_v2` / Timestamp + TOC Prefer  

---

## Startkommando (wenn Freigabe zur Umsetzung)

1. Backup anlegen  
2. Klassifikator aus Wago ItemSparse/Item für BS-Sonstiges-Spells  
3. `Blacksmithing_complete_v2.lua` erzeugen  
4. TOC Prefer + Sync  
5. Ulli Ingame Schmiedekunst  

**Noch nicht automatisch umgesetzt** – dieser Datei ist der Auftragstext nach Analyse.
