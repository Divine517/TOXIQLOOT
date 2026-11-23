# TOXIQLOOT 1.1.0 – Aktualisierte Freigabeübersicht

Stand: 2026-11-23 · **Kein Push, kein GitHub-Release** bis endgültige Freigabe.

## Entscheidungen (umgesetzt)

| # | Entscheidung | Status |
|---|---|---|
| 1 | ForeverDB Option 2: IDs gegen Forever-Client prüfen, Herkunft dokumentieren, Kategorien/Daten behalten | erledigt |
| 2 | Repo `Divine517/TOXIQLOOT` | bestätigt; README aktualisiert |
| 3 | Commit/Tag auf GitHub-noreply umschreiben | erledigt lokal |
| + | Everloot CC BY-SA 4.0 vs GPL-2.0-only anhand Nutzung klären | Unsicherheit **konkret benannt**; keine Umlizenzierung |

## ForeverDB / PvP

| Liste | Ergebnis |
|---|---|
| Darkspear_complete (13) | 12× ItemSparse; 272063 Sparse fehlt, Spyglass OK |
| Theramore_complete (21) | 10× ItemSparse; 10× Spyglass; **279825** offen (Alcaz-Bezug, unconfirmed belassen) |

Herkunft ForeverDB-Namensabgleich bleibt in Dateiköpfen + THIRD_PARTY. Keine Kategorie/ID entfernt.

## Lizenz – Everloot

Nutzung: `LootSources_Everloot` + `BossNpcBindings_Everloot` (Drop%, Boss-NPCs).  
CC BY-SA 4.0 ist laut Creative Commons nur einweg-kompatibel mit **GPLv3**, nicht mit **GPL-2.0**. TOXIQLOOT = **GPL-2.0-only** → **rechtliche Unsicherheit bleibt offen**. Optionen A/B/C im Nachtrag; vor Publish entscheiden.

## Lokal vorbereitet

- Addon-Funktionen, Kaufpreise, Navigation, Datenbestände: **unverändert** (nur Doku/Header/Lizenzhinweise).
- Git: Branch `main`, annotated Tag `v1.1.0` · Author und Committer `312725024+Divine517@users.noreply.github.com` (keine private E-Mail im Commit)
- ZIP: `dist/TOXIQLOOT-v1.1.0-forever.zip` · 185 Dateien · 481537 B · SHA-256 `e7c347b4944103c0010802c1d5d4b626c003a1f2879d76480c777a5956ebe514`
- Repo-Ziel: `https://github.com/Divine517/TOXIQLOOT` · **kein remote, kein Push**
- Nachtrag: `docs/TOXIQLOOT-RELEASE-FREIGABE-NACHTRAG-2026-11-23.md`

## Blocker vor öffentlicher Freigabe

1. **Everloot:** Option A (entfernen), B (Lizenzberatung), oder C (mit Unsicherheit publishen) – Entscheidung Ulli.
2. **Endgültige Freigabe** für Push + `gh release create`.

## Nach Freigabe (noch nicht ausführen)

```text
git remote add origin https://github.com/Divine517/TOXIQLOOT.git
git push -u origin main
git push origin v1.1.0
gh release create v1.1.0 dist\TOXIQLOOT-v1.1.0-forever.zip --title "TOXIQLOOT 1.1.0" --notes-file docs\RELEASE-NOTES-v1.1.0.md
```
