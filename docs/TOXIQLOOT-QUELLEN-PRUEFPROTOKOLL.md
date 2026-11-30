# TOXIQLOOT – Quellen-Prüfprotokoll (Vorlage)

**Verwendung:** Bei jedem Daten-/Audit-Auftrag ausfüllen (oder gleichwertig im Abschlussbericht).  
**Regeln:** `.cursor/rules/10-toxiqloot-quellenpruefung.mdc` (Wowhead Forever EN+DE), Katalog `docs/TOXIQLOOT-QUELLENKATALOG.md` (A1).

---

## Kopf

| Feld | Wert |
|---|---|
| Auftrag / Chat-Datum | |
| Prüfdatum | |
| Prüfer (Agent) | |
| Themen (Items / Berufe / Drops / …) | |
| Feedback-only? | Ja / Nein |
| Build / Client falls relevant | |

## Schritt-Checkliste

1. [ ] Auftrag gelesen  
2. [ ] Always-Apply-Regeln berücksichtigt  
3. [ ] `TOXIQLOOT-QUELLENKATALOG.md` für betroffene Bereiche geöffnet  
4. [ ] Relevante interne + externe Quellen bestimmt  
5. [ ] Externe Quellen **tatsächlich** geprüft (soweit erreichbar/zulässig); bei A1: **EN und DE**  

6. [ ] Ergebnisse verglichen  
7. [ ] Abweichungen / Lücken dokumentiert  
8. [ ] Gesamturteil erst danach (`PASS` / `PARTIAL` / `UNKNOWN`)

## Quellenmatrix

| Quelle | Relevant | Tatsächlich geprüft | Ergebnis |
|---|---|---|---|
| A1 Wowhead Forever EN | | Ja / Nein | Bestätigt / Widerspruch / Nicht erreichbar / n. a. |
| A1 Wowhead Forever DE | | Ja / Nein | Bestätigt / Widerspruch / Nicht erreichbar / n. a. (Namen) |
| A2 Wago / Client | | | |
| B14 WoW Forever Talent | | Ja / Nein | Vergleich; Build 70753 vs 71037 beachten |
| A3 Everloot | | | |
| A4 Spyglass | | | |
| A5 AtlasLoot | | | |
| A6 ATT | | | |
| A7 LibProfessionDB | | | |
| A8 Tradebook | | | |
| A9 Ingame / Client | | | |
| Weitere (ID) | | | |

## Konkrete Belege

| ID-Typ | ID | Quelle | Link oder lokaler Pfad | Datum | Befund |
|---|---|---|---|---|---|
| itemId / spellId / npcId | | | | | |

## Unabhängigkeit

- Welche Belege teilen dieselbe Ursprungsdatenbank?  
- Was zählt als unabhängiger Strang?

## Urteil

| Feld | Wert |
|---|---|
| Gesamturteil | PASS / PARTIAL / UNKNOWN |
| Extern bestätigt? | Ja / Nein / Teilweise |
| Nur Offline-Smoke? | Ja / Nein |
| Echte Ingame-Prüfung? | Ja / Nein |
| Offene Punkte | |

**Hinweis:** Ein lokaler Repo-Audit ohne erforderliche externe Prüfung darf nicht als vollständiger Forever-Audit bezeichnet werden.
