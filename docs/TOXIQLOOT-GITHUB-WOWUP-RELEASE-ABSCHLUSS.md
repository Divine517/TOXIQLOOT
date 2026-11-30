# TOXIQLOOT – GitHub- und WowUp-Release 1.1.0 – Abschluss

- Datum: 2026-11-23
- Bearbeitet von: Claude Opus (Cursor-Agent)
- Backup vorher: `_backup_github_wowup_release_2026-11-23\` (TOCs, README, LICENSE, .gitignore, AGENTS.md, Core\Init.lua)
- **Status Veröffentlichung: VORBEREITET – warte auf Freigabe Ulli**
- **Ingame: UNKNOWN** – alle Prüfungen sind Offline-Smokes (lupa, Lua 5.1, WoW-API gemockt)

Es wurde **nichts** veröffentlicht: kein GitHub-Repo angelegt, kein Remote gesetzt, kein Push, kein Release.

## A – Ergebnis in Kürze

- Version `1.1.0-entwicklung` → **1.1.0** in beiden TOCs und im Login-Chattext (`ns.VERSION`).
- README neu (Deutsch), `THIRD_PARTY.md`, `COPYING` (GPLv2-Volltext), `licenses/` (3 MIT-Texte), Release-Notes.
- Release-ZIP `dist\TOXIQLOOT-v1.1.0-forever.zip`: 185 Dateien, 480 457 Bytes, Root-Ordner `TOXIQLOOT/`, alle 173 TOC-Pfade vorhanden.
- Git lokal: Branch `main`, ein Commit `48158e1`, annotiertes Tag `v1.1.0`, **kein Remote**.
- Smokes auf dem entpackten ZIP: nav3, Fraktionen, Rezeptquellen und Kaufpreise v3 alle ohne Fehler.
- Ein offener Lizenzpunkt (ForeverDB-Namensabgleich bei zwei PvP-Listen), siehe F.

## B – Geänderte und neue Dateien

| Datei | Art | Inhalt |
|---|---|---|
| `TOXIQLOOT.toc`, `TOXIQLOOT_Forever.toc` | geändert (beauftragt) | Nur `Notes`, `Notes-deDE`, `Author` (Gilde TOXIQ), `Version` (1.1.0). Title, Interface 16001, X-License, X-Data-Attribution und Ladeliste unverändert (0 Abweichungen gegen Backup). Beide Dateien byte-identisch. |
| `Core\Init.lua` | geändert (nur Meta) | `ns.VERSION = "1.0.0"` → `"1.1.0"`. Der Wert erscheint beim Login im Chat; sonst keine Änderung. |
| `README.md` | neu geschrieben (beauftragt) | Abschnitte: Gilde/Intro, Forever, Funktionen, WowUp, manuell, Updates (`/reload`), Datenquellen/Grenzen, Einschränkungen, Lizenz, Herausgeber. |
| `.gitignore` | erweitert (beauftragt) | `_backup_*/`, Secrets (`tools/.everloot_api_key`, `*.key`, `.env`), `tools/_external_data*/`, `tools/_cache_*/`, `tools/cache/`, `tools/TOXIQLOOT_EJProbe/`, `docs/_*.json`, `__pycache__`, `dist/`, `release/`, `*.zip`. |
| `.gitattributes` | neu | `* -text`: keine Zeilenende-Umwandlung, Repo-Bytes = ZIP-Bytes (Prüfung: 0 Abweichungen bei 188 Dateien). |
| `THIRD_PARTY.md` | neu | Alle Quellen mit Lizenz, Urheber, Verwendungszweck, Dateien; nicht verwendete Quellen; offener ForeverDB-Punkt. |
| `COPYING` | neu | GPLv2-Volltext, unveränderte Kopie aus AtlasLootClassic (339 Zeilen). |
| `licenses\LICENSE-Spyglass-MIT.txt`, `-Tradebook-MIT.txt`, `-AllTheThings-MIT.txt` | neu | Unveränderte Lizenztexte aus den lokalen Quellkopien. |
| `docs\RELEASE-NOTES-v1.1.0.md` | neu | Release-Notes (Deutsch). |
| `tools\build_release_zip_2026_11_23.py` | neu | ZIP-Builder: liest die TOC, prüft Sync/Version/Existenz, überschreibt kein vorhandenes ZIP, schreibt Manifest. |
| `dist\TOXIQLOOT-v1.1.0-forever.zip` + `.manifest.json` | neu | Release-ZIP und Manifest (Pfad, Bytes, SHA-256 je Datei). |

Nicht angefasst: Datenbanken, `Data\`, `Services\`, `UI\` (Nav3), Preise, Features, Installation im Spielordner.

## C – Release-ZIP

| Kennzahl | Wert |
|---|---|
| Datei | `C:\Users\Divin\WoW Addon\TOXIQLOOT\dist\TOXIQLOOT-v1.1.0-forever.zip` |
| Größe | 480 457 Bytes (≈ 469 KiB), entpackt 3 263 173 Bytes |
| SHA-256 | `62c68d7beb3d004008915305e6ab087811e4465509a2aa58b6e4546f52c71583` |
| Dateien | 185 = 2 TOCs + 173 TOC-geladene Dateien + 4 Dokumente (LICENSE, COPYING, README.md, THIRD_PARTY.md) + 3 Media + 3 Lizenztexte |
| Root | genau ein Ordner `TOXIQLOOT/` |
| Top-Level | Core, Data, DB, licenses, Locale, Media, Services, UI, COPYING, LICENSE, README.md, THIRD_PARTY.md, TOXIQLOOT.toc, TOXIQLOOT_Forever.toc |

Prüfung nach dem Entpacken (PowerShell `Expand-Archive`, unabhängig vom Builder):

- 173 von 173 TOC-Pfaden vorhanden, 0 Abweichungen bei Groß-/Kleinschreibung.
- Nicht enthalten: `tools/`, `docs/`, `_backup*`, `.git`, `AGENTS.md`, API-Key, Python-Dateien, externe Daten, Caches.
- `IconTexture` und `Core\Minimap.lua` verweisen auf `Media\TOXIQLOOT_Icon` (vorhanden); weitere Addon-Pfade gibt es im Code nicht.
- Nicht geladene Altdateien (z. B. `VendorBuyPrices_v1/v2`, `BossNpcBindings_Combined`, alte UI-Dateien) sind bewusst nicht im ZIP.

Vergleich mit dem Install `E:\BattleNet\World of Warcraft\_forever_\Interface\AddOns\TOXIQLOOT\` (Stand 1.1.0-entwicklung): Alle Lua-/Daten-/Media-Dateien sind byte-gleich, abweichend nur README, beide TOCs und `Core\Init.lua` (Metadaten). Neu im ZIP: COPYING, THIRD_PARTY.md, licenses/. Der Install wurde **nicht** aktualisiert.

## D – Git (lokal)

| Punkt | Wert |
|---|---|
| Repo | `C:\Users\Divin\WoW Addon\TOXIQLOOT\.git` (neu, vorher kein .git) |
| Branch | `main` |
| Commit | `48158e1302ebf18a04d9ac21dc283d330c14a3c7` – „TOXIQLOOT 1.1.0 - erste oeffentliche Version (Release-Vorbereitung)“ |
| Autor | `Divine517 <ulli.jandrich@web.de>` (globale Git-Konfiguration, nicht verändert) |
| Inhalt | 188 Dateien = ZIP-Inhalt + `.gitignore` + `.gitattributes` + `docs/RELEASE-NOTES-v1.1.0.md` |
| Tag | `v1.1.0` (annotiert), **nicht gepusht** |
| Remote | keiner |

Cursor hat beim Commit automatisch den Trailer `Co-authored-by: Cursor <cursoragent@cursor.com>` angehängt.

Bewusst **nicht** im ersten Commit (untracked, nicht ignoriert): `AGENTS.md`, `docs/` außer Release-Notes (58 Dateien, interne Berichte), `tools/` (Generatoren und Smokes, teils mit festen lokalen Pfaden), 173 nicht geladene `Data/`-Altdateien, 6 alte `UI/`-Dateien. Ob diese später in ein Repo sollen, entscheidet Ulli.

GitHub-Prüfung (nur lesend): Benutzer `Divine517` hat 4 Repos (DivineClipper*), **kein** TOXIQLOOT-Repo.

## E – Prüfungen

| Prüfung | Ergebnis | Details |
|---|---|---|
| TOCs synchron, Ladeliste unverändert | PASS | `fc /b` identisch; 0 Abweichungen gegen Backup außer Meta-Zeilen |
| ZIP-Struktur und TOC-Pfade | PASS | 173/173, Case 0, ein Root-Ordner |
| Keine verbotenen Inhalte im ZIP/Commit | PASS | kein tools/docs/_backup/.git/API-Key |
| Repo-Bytes = ZIP-Bytes | PASS | 188/188 Hashes gleich |
| Smoke nav3 (`smoke_nav3_repair_2026_11_22`) auf ZIP-Inhalt | PASS | checks=152 fails=0 |
| Smoke Fraktionen (`smoke_fraktionen_2026_11_22`) auf ZIP-Inhalt | PASS | checks=96 fails=0, NAV3 Allianz/Horde je 152/0, loadErrors=0 |
| Smoke Rezeptquellen (`smoke_rezeptquellen_2026_11_22`) auf ZIP-Inhalt | PASS | checks=2532 fails=0 |
| Smoke Kaufpreise v3 (`smoke_kaufpreise_v3_2026_11_23`) | PASS | Lua checks=58/0, PY 24/0, loadErrors=0; 642 → 959 bepreiste Items. Der Smoke braucht `VendorBuyPrices_v2.lua` als Vorher-Basis; dafür lief er auf einer Temp-Kopie des ZIP-Inhalts plus nur dieser Datei. Gegenlauf auf dem Projektstand: gleiches Ergebnis. |
| Ingame-Laden in WoW Forever | UNKNOWN | nicht getestet |
| WowUp „Install from URL“ mit `-forever`-ZIP | UNKNOWN | erst nach öffentlichem Repo + Release prüfbar |
| GitHub-Lizenzerkennung | UNKNOWN | `LICENSE` ist ein Kurzhinweis, Volltext in `COPYING`; GitHub zeigt evtl. „Other“ statt „GPL-2.0“ |

## F – Lizenz

- Gesamtprojekt **GPL-2.0-only** beibehalten (TOC `X-License`, LICENSE, COPYING).
- AtlasLoot Classic GPLv2: kompatibel, Attribution in LICENSE, THIRD_PARTY.md, TOC.
- Spyglass, Tradebook (inkl. LibProfessionDB), AllTheThings: MIT, mit GPL-2.0-only verträglich; Lizenztexte liegen in `licenses/` bei (MIT-Pflicht erfüllt).
- Everloot: CC BY-SA 4.0 nur für `Data/LootSources_Everloot.lua` (Pflichtangabe im Dateikopf, TOC, README, THIRD_PARTY.md). Everloot-Code (AGPL) nicht verwendet.
- Forever-Clientdaten: nur IDs/technische Werte.
- Wowhead, QuestieDB, NorgannonDB, Forever Leveling BiS: nicht verwendet.
- **Offener Punkt ForeverDB (GPL-3.0):** `Data/PvP/Forever_Darkspear_complete.lua` (13 Items) und `Data/PvP/Forever_Theramore_complete.lua` werden geladen und nennen im Kopf „ForeverDB deDE item names + prior TOXIQLOOT IDs“. Laut `tools/enrich_pvp_forever.py` wurden Item-IDs per Stichwortabgleich gegen `ForeverDB_Locales` ausgewählt. Übernommen sind nur Item-IDs (Spielfakten), keine ForeverDB-Datensätze. Das ist wahrscheinlich unkritisch, aber nicht abschließend geprüft. Datenbanken wurden laut Auftrag nicht verändert.
  - Optionen für Ulli: (1) so lassen und in THIRD_PARTY.md offenlegen (aktueller Stand), (2) die IDs gegen die Forever-Clientdaten (ItemSparse) gegenprüfen und den Dateikopf ändern, (3) beide Module vor der Veröffentlichung aus der TOC nehmen.

## G – Offene Punkte, Hinweise, Freigabeübersicht

### Offen / vor Veröffentlichung

1. **Repo-Name und Besitzer** festlegen; danach die WowUp-Adresse in README Schritt 3 (`<Besitzer>`) eintragen (Folge-Commit).
2. **ForeverDB-Punkt** entscheiden (siehe F).
3. **Commit-E-Mail:** Bei einem Push wird `ulli.jandrich@web.de` öffentlich sichtbar. Alternative: GitHub-noreply-Adresse und den Commit vor dem Push neu schreiben (`git commit --amend --reset-author` nach Änderung von `user.email`, dann Tag neu setzen).
4. **Lizenzerkennung:** Wenn GitHub „GPL-2.0“ anzeigen soll, den Volltext nach `LICENSE` legen und den bisherigen Hinweis z. B. nach `NOTICE` verschieben (nicht gemacht, weil vorhandene Dateien nicht umgebaut werden sollten).
5. **WowUp:** Das Repo muss **öffentlich** sein und ein **Release** (kein Pre-Release, kein Draft) mit dem Asset `TOXIQLOOT-v1.1.0-forever.zip` haben. Topics vorschlagen: `wow-forever`, `toxiqloot`, `guild`, `pvp`, `professions`, `miscellaneous`. Funktion danach mit „Install from URL“ prüfen.
6. **`.previews`:** offen – keine echten Screenshots vorhanden (kein `_forever_\Screenshots`-Ordner, keine Bilddateien im Projekt außer Icon). Nichts erzeugt.
7. **Social Preview:** manuell unter Repo → Settings → Social preview hochladen. `Media/TOXIQLOOT_Icon.png` ist nur 64×64 und `TOXIQLOOT_Icon_128.tga` 128×128; GitHub verlangt mindestens 640×320 (empfohlen 1280×640, PNG/JPG). Quelle für eine größere Grafik: `_backup_ui_preise_icon_2026-11-22\Toxiq_Icon_source.png` (499×488) auf eine 1280×640-Fläche setzen. Nicht automatisiert (keine API dafür).
8. **Ingame-Test** der ZIP-Version durch Ulli (`/reload`, `/tox`, Login-Chat zeigt 1.1.0).

### Schritte nach Freigabe (Vorschlag, nichts davon ausgeführt)

```powershell
cd "C:\Users\Divin\WoW Addon\TOXIQLOOT"
gh repo create Divine517/TOXIQLOOT --public --description "TOXIQLOOT – Nachschlagewerk der Gilde TOXIQ für WoW Forever" --source . --remote origin
git push origin main
git push origin v1.1.0
gh release create v1.1.0 dist\TOXIQLOOT-v1.1.0-forever.zip --title "TOXIQLOOT 1.1.0" --notes-file docs\RELEASE-NOTES-v1.1.0.md
gh repo edit Divine517/TOXIQLOOT --add-topic wow-forever,toxiqloot,guild,pvp,professions,miscellaneous
```

### Freigabeübersicht

| Punkt | Stand |
|---|---|
| Vorgeschlagenes Repo | `https://github.com/Divine517/TOXIQLOOT` (Alternative: eigene Organisation, z. B. `github.com/<TOXIQ-Org>/TOXIQLOOT` – Entscheidung Ulli) |
| Version / Tag | 1.1.0 / `v1.1.0` (lokal, annotiert, nicht gepusht) |
| ZIP | `TOXIQLOOT-v1.1.0-forever.zip`, 480 457 Bytes, 185 Dateien |
| Commit | `48158e1` auf `main`, 188 Dateien, kein Remote |
| Prüfungen | PASS: TOC-Sync, ZIP-Struktur, TOC-Pfade 173/173, keine verbotenen Inhalte, Repo = ZIP, Smokes nav3 152/0, Fraktionen 96/0, Rezeptquellen 2532/0, Kaufpreise v3 58/0 + 24/0 · FAIL: keine · UNKNOWN: Ingame, WowUp-Install, GitHub-Lizenzerkennung |
| Lizenz | GPL-2.0-only; AtlasLoot GPLv2, Spyglass/Tradebook/LibProfessionDB/AllTheThings MIT (Texte beigelegt), Everloot CC BY-SA 4.0 (eine Datei). **Offen:** ForeverDB-Namensabgleich bei 2 PvP-Listen |
| Ingame | UNKNOWN |
| Release-Notizen | Erste öffentliche Version für WoW Forever 1.60.1; Navigation Dungeons/Raids/PvP/Fraktionen/Berufe/Sammlungen/Welt, Suche, Favoriten, Filter, Fraktionsblick, Rezeptquellen, Everloot-Dropchancen, Händlerkosten; Inhalte gegenüber Entwicklungsstand unverändert; Daten nicht vollständig |
| Status | **VORBEREITET – warte auf Freigabe Ulli** |
