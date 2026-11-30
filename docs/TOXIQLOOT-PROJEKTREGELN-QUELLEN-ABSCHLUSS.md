# TOXIQLOOT – Projektregeln & Quellenkatalog – Abschlussbericht

**Datum:** 2026-11-25  
**Auftraggeber:** Divine517  
**Koordinator:** Cursor Auto  
**Umfang:** Nur Regel-/Dokumentationsstruktur – **keine** Änderung an Lua, Item-/Loot-/Preisdaten, kein Git/Release  

---

## A – Angelegte Dateien

| Datei | Rolle |
|---|---|
| `.cursor/rules/00-toxiqloot-grundregeln.mdc` | Dauerregeln, Feedback-Modus, CodeRabbit-Verbot, Addon-Schutz |
| `.cursor/rules/10-toxiqloot-quellenpruefung.mdc` | Wowhead-Forever-Pflicht, Aufgaben→Quellen, Belegstufen, Matrix |
| `.cursor/rules/20-toxiqloot-agenten-und-abnahme.mdc` | Unteragenten-Briefing, Abnahme, keine Eigenmächtigkeiten |
| `docs/TOXIQLOOT-QUELLENKATALOG.md` | Vollkatalog A1–A9, B1–B13, C1–C7 |
| `docs/TOXIQLOOT-QUELLEN-PRUEFPROTOKOLL.md` | Vorlage Quellenmatrix / Belege |
| `docs/TOXIQLOOT-PROJEKTREGELN-QUELLEN-ABSCHLUSS.md` | dieser Bericht |

## B – Always-Apply-Konfiguration

Alle drei `.mdc`-Dateien enthalten YAML-Frontmatter:

```yaml
alwaysApply: true
```

Geprüft 2026-11-25 per Dateilesung (`alwaysApply=True` für 00/10/20).  
Damit sollen die Regeln in neuen Cursor-Sitzungen dieses Projekts automatisch gelten (Cursor-Projektregeln).

**Hinweis:** Ob die IDE die Regeln in der laufenden Session sofort neu lädt, hängt vom Cursor-Client ab; die Dateien sind korrekt abgelegt. Bei Zweifel: Chat neu starten oder Rules-UI prüfen.

## C – Bestehende Vorgaben (erhalten, nicht gelöscht)

| Artefakt | Status | Verhältnis zu neuen Regeln |
|---|---|---|
| `AGENTS.md` | unverändert | Deckt sich: kein Wowhead-Massenscrape; Forever = Prüfreferenz; keine erfundenen IDs; Interface 16001; kein AL-Runtime |
| `THIRD_PARTY.md` | unverändert | Lizenz-/Attributionswahrheit |
| `docs/QUELLEN-LIZENZEN-2026-11-22.md` | unverändert | Historische Lizenzprüfung A–J; Katalog verweist darauf |
| Workspace-Plugin CodeRabbit (`coderabbit` rules) | außerhalb dieses Repos | **Konflikt:** Workspace empfiehlt CodeRabbit; Divine517 **verbietet** CodeRabbit für TOXIQLOOT → **Projektregel gewinnt** für dieses Addon |

Keine vorhandenen Projekt-`.mdc` gelöscht (vorher keine unter `TOXIQLOOT/.cursor/rules/`).

## D – Quellenliste (Katalog)

**Kern A:** A1 Wowhead Forever · A2 Wago/Client · A3 Everloot · A4 Spyglass · A5 AtlasLoot · A6 ATT · A7 LibProfessionDB · A8 Tradebook · A9 Forever-Client/Ingame  

**Ergänzung B:** B1 TheWoWDB · B2 QuestieDB · B3 NorgannonDB · B4 wow-forever-kb · B5 WoWSims · B6 ForeverDungeonJournal · B7 Lootwise · B8 Dropdon · B9 ForeverDB/forever-db (getrennt) · B10 Polestar_ItemDB · B11 Forever Loot+Quests · B12 DFL Profession Journal · B13 Crafter's Journal  

**Kandidaten C:** Tnny's Mob Loot · Ultimate Professions · GuildAssistant · Forever Loot Finder · ForeverBrowser · Evergreen Journal · Quest Drop Rates  

## E – Regelkonflikte

1. **CodeRabbit:** Workspace vs. Divine517 → TOXIQLOOT-Ausschluss in `00-…mdc` festgeschrieben.  
2. **Wowhead:** `AGENTS.md` „keine Massenabfrage“ und neue Pflicht „Einzelseiten prüfen“ → **kein Widerspruch**, bewusst kombiniert.  
3. **„Nur Repo-Audit“ vs. Dauerpflicht:** Früherer Fehler (Beruf-Audit ohne Wowhead) ist Anlass; Regeln verbieten künftige stillschweigende Verkleinerung.

## F – Weitergabe an Unteragenten

`20-…mdc` verlangt explizites Briefing (Quellen inkl. Wowhead Forever, erlaubte Änderungen, Beleggrenzen). Koordinator-Abnahme nach `Completed` ist Pflicht.

## G – Durchgeführte Prüfungen dieses Auftrags

| Prüfung | Ergebnis |
|---|---|
| Regeldateien existieren | PASS |
| `alwaysApply: true` gesetzt | PASS |
| Katalog referenziert in Regeln | PASS |
| Prüfprotokoll vorhanden | PASS |
| Kein Produkt-Lua/Daten geändert | PASS (nur `.cursor/rules` + `docs/`) |
| CodeRabbit vermieden | PASS |
| Simulierte Berufs-/ID-Anfrage | Siehe G1 |

### G1 – Simulation (ohne Produktdaten zu ändern)

**Frage:** „Prüfe Berufszuordnung Item X / Spell Y.“  

**Erwartetes Regelverhalten jetzt:** Katalog öffnen → A1 Wowhead Forever **und** A2/A7/A8/ProfessionDB relevant → Forever-Seite(n) abrufen/dokumentieren → Matrix → erst dann Urteil. Ein reiner lokaler Diff ohne A1 wäre höchstens `PARTIAL`/`UNKNOWN`, kein vollständiger Forever-PASS.

In dieser Session wurde **kein** erneuter Wowhead-Fetch für Produkt-IDs ausgeführt (Auftrag = Regel-Setup only).

## H – Verbleibende Einschränkungen

- Katalog-Felder „Letzter Zugriff“ für viele B/C-Quellen beruhen auf früheren Berichten; nicht alle URLs wurden heute neu geöffnet.  
- B7/B10–B13/C*: URLs teils „bei Nutzung verifizieren“ – bewusst nicht erfunden.  
- Always-Apply hängt am Cursor-Client; Dateikonfiguration ist korrekt.  
- Everloot CC-BY-SA vs. GPL-2 bleibt rechtlich offen (`THIRD_PARTY.md`).  
- `AGENTS.md` enthält noch keinen Hyperlink auf `.cursor/rules` (Datei bewusst nicht überschrieben; kann Divine517 nachziehen).

## I – Nicht autorisiert / nicht getan

Keine Lua-Logik-, Daten-, Import-, Commit-, Push-, Release- oder WowUp-Aktionen.

---

**Erwartetes Ergebnis laut Auftrag:** dauerhaftes, automatisch eingebundenes Regelsystem mit Quellenkatalog – **eingerichtet**.  
**Nächster sinnvoller Schritt (nur nach Freigabe):** Beruf-ID-Audit mit Wowhead-Forever-Stichproben nachholen und Prüfprotokoll füllen.
