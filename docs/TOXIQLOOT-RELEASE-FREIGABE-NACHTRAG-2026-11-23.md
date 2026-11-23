# TOXIQLOOT 1.1.0 – Freigabe-Nachtrag (2026-11-23)

Status Veröffentlichung: **VORBEREITET – warte auf endgültige Freigabe Ulli**  
Kein Push, kein GitHub-Release in diesem Schritt.

## 1. ForeverDB / PvP-Listen (Entscheidung Option 2)

Geprüft gegen Forever-Client **ItemSparse 1.60.1.70790** und Spyglass MIT `pvp/darkspear_islands.lua`.

| Liste | IDs | In ItemSparse | Sparse fehlt, Spyglass belegt | Offen |
|---|---:|---:|---:|---:|
| Forever_Darkspear_complete | 13 | 12 | 1 (272063 Cloak) | 0 |
| Forever_Theramore_complete | 21 | 10 | 10 | 1 (279825) |

- **Ursprung ForeverDB-Namensabgleich bleibt dokumentiert** (Dateiköpfe + THIRD_PARTY).
- Keine Kategorie entfernt, keine IDs gelöscht.
- **279825:** weder ItemSparse noch Spyglass-Darkspear-Islands; kommt in Alcaz-Dungeonbeute vor. Theramore-Händlerzuordnung **ungesichert**; Eintrag bleibt `unconfirmed`.
- Maschinenlesbar: `docs/forever_pvp_id_verify_2026-11-23.json`

## 2. Everloot CC BY-SA 4.0 vs GPL-2.0-only

Tatsächliche Nutzung: `Data/LootSources_Everloot.lua` (+ abhängige Everloot-Bossbindungen) mit Attribution CC BY-SA 4.0; Code GPL-2.0-only.

Creative Commons erklärt **nur eine Einweg-Kompatibilität BY-SA 4.0 → GPLv3**, nicht zu GPL-2.0.  
Quellen: https://creativecommons.org/compatible-licenses/ · https://creativecommons.org/2015/10/08/cc-by-sa-4-0-now-one-way-compatible-with-gplv3/

**Rechtliche Unsicherheit (offen, keine Umlizenzierung):**

Ob die Einbettung eines CC-BY-SA-4.0-Datensatzes in ein **GPL-2.0-only**-Addon rechtlich unbedenklich ist, ist **nicht abschließend geklärt**. Die bisherige „separable dataset“-Dokumentation mindert die ShareAlike-Frage nicht von selbst.

Optionen für Ulli (keine davon hier ausgeführt):

- A) Everloot-Datendatei vor dem öffentlichen Release aus TOC/ZIP nehmen (Drop%-Anzeige fällt zurück).
- B) Projektlizenzstrategie mit Rechtsberatung klären (z. B. GPL-2.0-or-later / GPLv3-Pfad) – **nicht eigenmächtig**.
- C) Mit dokumentierter Unsicherheit veröffentlichen (Attribution bleibt; Risiko bleibt).

## 3. Repo / E-Mail

- Repo bestätigt: `https://github.com/Divine517/TOXIQLOOT`
- Lokaler Commit/Tag auf GitHub-noreply umgestellt (siehe Freigabeübersicht im Chat).
