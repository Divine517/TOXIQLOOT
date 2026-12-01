# TOXIQLOOT

**Ein Addon der Gilde TOXIQ für World of Warcraft: Forever.**

TOXIQLOOT ist ein eigenständiges Nachschlagewerk im Spiel. Es zeigt, welche Gegenstände in Instanzen, Raids, PvP, bei Fraktionen, in Sammlungen und in der Welt zu finden sind, welche Rezepte die Berufe haben und woher diese Rezepte stammen. Das Addon bringt eine eigene Oberfläche und eine eigene lokale Datenbank mit und braucht keine anderen Addons.

> Entwickelt und herausgegeben von **Divine517**. Ein Addon der Gilde TOXIQ.

- Öffentliche Release-Version (GitHub/WowUp): **1.1.1**
- Lokaler Entwicklungsstand (TOC/`ns.VERSION`): nach Release lokal wieder **1.1.2** (eine Version höher)
- Spielversion: **WoW Forever 1.60.1** (Interface `16001`)
- Sprache der Oberfläche: Deutsch
- Lizenz: GPL-2.0-only (siehe [Lizenz](#lizenz))
- Repository: [github.com/Divine517/TOXIQLOOT](https://github.com/Divine517/TOXIQLOOT)

---

## WoW Forever

TOXIQLOOT ist für **WoW Forever** gebaut und wird nur dort getestet. Es lädt über `TOXIQLOOT_Forever.toc` (Interface `16001`). In anderen WoW-Versionen (Retail, Classic Era, Cataclysm Classic usw.) ist es nicht vorgesehen.

## Funktionen

- **Eigenes Fenster** mit Navigation in drei Ebenen: Kategorie → Eintrag (z. B. Instanz, Fraktion, Beruf) → Gruppe (z. B. Boss, Rufstufe, Kategorie) → Gegenstandsliste.
- **Kategorien:** Dungeons, Raids, PvP, Fraktionen, Berufe, Sammlungen (Sets, Feste, Reittiere, Wappenröcke u. a.) und Welt (Weltbosse).
- **Suche** nach Gegenständen und **Favoriten** (Stern in der Itemzeile).
- **Filter** nach Slot und Gegenstandstyp, mit „Zurücksetzen“.
- **Fraktionsblick** in der Titelleiste: `Auto → Allianz → Horde → Beide`. „Auto“ folgt dem aktuell eingeloggten Charakter. Fraktionsgebundene Gegenstände und Gruppen werden passend ein- oder ausgeblendet; unbekannte Zuordnungen bleiben sichtbar.
- **Berufe:** Rezeptlisten der Forever-Berufe mit Kategorien (Spyglass/Wago), Materialien und Ergebnis per Klick. Badge/Mats nutzen Forever-Clientdaten zuerst. Lederverarbeitung/Schmiedekunst: Spezialisierungsgruppen in der Mittel-Navigation, soweit belegt. Herstellbare Sets (CraftableSets) zusätzlich.
- **Rezeptquellen:** Fundort einer Rezeptzeile mit Quellentyp (Händler, Lehrer, Drop, Quest), NPC-Name, NPC-ID, Zone (wenn bekannt) und Prüfstatus. In Forever geprüfte Händler stehen zuerst.
- **Dropchancen**, soweit beobachtete Forever-Daten vorliegen (Everloot). Fehlen Daten, wird keine Chance angezeigt.
- **Kaufkosten bei Händlern** in der Itemzeile und im Tooltip: Gold, Ehre, Marken/Abzeichen, Händlergunst, Währungen und Tauschwaren – nur dort, wo eine Quelle den Preis belegt. Widersprechen sich Quellen, ist der Preis als „unbestätigt“ markiert.
- **Minimap-Knopf** zum Öffnen und Schließen.
- **Chatbefehle:**

  | Befehl | Wirkung |
  |---|---|
  | `/tox` (auch `/tl`, `/toxiqloot`) | Fenster öffnen/schließen |
  | `/tox help` | Befehlsübersicht |
  | `/tox stats` | Anzahl Einträge, Gruppen und Gegenstände |
  | `/tox resetfilters` | Filter zurücksetzen |
  | `/tox reset` | Fensterposition und -größe zurücksetzen |
  | `/tox debug` | Diagnoseausgabe für Fehlerberichte |

Gegenstandsnamen, Symbole und Tooltips kommen aus dem Spielclient. Ein Gegenstand, den der Client noch nicht kennt, erscheint kurz ohne Namen und wird nachgeladen.

## Installation mit WowUp (Install from URL)

1. WowUp öffnen und als Spielversion **WoW Forever** bzw. die Forever-Installation wählen.
2. **Get Addons → Install from URL**.
3. Die GitHub-Adresse des Projekts eintragen: `https://github.com/Divine517/TOXIQLOOT`.
4. **Import** und danach **Install** klicken.

WowUp lädt die ZIP-Datei aus dem neuesten GitHub-Release (`TOXIQLOOT-v<Version>-forever.zip`).

## Manuelle Installation

1. Die ZIP-Datei `TOXIQLOOT-v1.1.1-forever.zip` aus dem GitHub-Release herunterladen.
2. Den Inhalt so entpacken, dass dieser Ordner entsteht:

   ```
   <WoW-Forever-Ordner>/_forever_/Interface/AddOns/TOXIQLOOT/
   ```

   Direkt in diesem Ordner müssen `TOXIQLOOT.toc` und `TOXIQLOOT_Forever.toc` liegen – nicht in einem weiteren Unterordner.
3. Spiel starten und in der Charakterauswahl unter **AddOns** prüfen, dass TOXIQLOOT aktiv ist.

## Updates

- **WowUp:** Neue Versionen erscheinen in WowUp unter „Meine Addons“ und lassen sich dort aktualisieren.
- **Manuell:** Den alten Ordner `TOXIQLOOT` löschen und die neue ZIP-Datei wie oben entpacken. Einstellungen und Favoriten liegen in den SavedVariables (`TOXIQLOOTDB`) im WTF-Ordner und bleiben erhalten.
- **Nach jedem Update im Spiel `/reload` eingeben** (oder neu einloggen), damit die neuen Dateien geladen werden.

## Datenquellen und Grenzen

Die Daten sind offline erzeugt und liegen als Lua-Dateien im Addon. Zur Laufzeit wird nichts aus dem Internet geladen.

| Bereich | Quelle |
|---|---|
| Instanzen, Raids, PvP, Fraktionen, Sammlungen, Fraktions-Tags | abgeleitet aus AtlasLoot Classic Forever (GPLv2) |
| Ergänzte Dungeon-Beute, Bosszuordnungen, Berufskategorien, PvP-Kosten | Spyglass (MIT) |
| Beobachtete Dropchancen | Everloot, CC BY-SA 4.0 |
| Rezeptquellen, Händlerpreise, NPC-Namen | Tradebook (MIT), darin LibProfessionDB (MIT) |
| Weitere Händlerkosten | AllTheThings (MIT) |
| Item-, Zauber- und Rezeptdaten | Forever-Spielclient (Blizzard-Spieldaten) |

Einzelheiten und Lizenztexte: [THIRD_PARTY.md](THIRD_PARTY.md).

Grenzen der Daten:

- Die Listen sind **nicht vollständig** und können Fehler enthalten. Forever ändert und ergänzt Inhalte laufend.
- Dropchancen gibt es nur, wo Everloot genug Beobachtungen hat. Kleine Stichproben sind ungenau.
- Viele Kaufkosten fehlen, weil keine belegte Quelle vorliegt. Es werden keine Preise geschätzt.
- Einige Rezeptquellen stammen aus klassischen Listen und sind für Forever nicht bestätigt; das steht dann am Fundort.
- Einträge mit dem Status „Nicht bestätigt“ oder „Unvollständig“ sind als solche gekennzeichnet.

## Einschränkungen

- Nur für WoW Forever 1.60.1 (Interface `16001`).
- Oberfläche nur auf Deutsch. Gegenstandsnamen kommen aus dem Client und erscheinen in dessen Sprache.
- Viele Bossnamen sind noch englisch.
- Einige Forever-Raids und -Listen sind noch Platzhalter ohne Gegenstände.
- TOXIQLOOT ist kein vollständiger Ersatz für jede Funktion von AtlasLoot.

Fehler und Hinweise bitte über die GitHub-Issues des Projekts melden, möglichst mit der Ausgabe von `/tox debug`.

## Lizenz

TOXIQLOOT steht unter der **GNU General Public License Version 2** (GPL-2.0-only), siehe [LICENSE](LICENSE) und den vollständigen Lizenztext in [COPYING](COPYING).

Teile der Daten sind aus AtlasLoot Classic Forever (GPLv2) abgeleitet; die Rechte der AtlasLoot-Autoren an ihren Beiträgen bleiben bestehen. Die Everloot-Datendatei `Data/LootSources_Everloot.lua` steht unter CC BY-SA 4.0. Daten aus Spyglass, Tradebook und AllTheThings stehen unter MIT. Siehe [THIRD_PARTY.md](THIRD_PARTY.md).

World of Warcraft ist eine Marke von Blizzard Entertainment. Dieses Projekt steht in keiner Verbindung zu Blizzard und wird nicht von Blizzard unterstützt.

## Herausgeber

**Divine517** – Entwickler, Projektinhaber und Herausgeber  
Repository: [https://github.com/Divine517/TOXIQLOOT](https://github.com/Divine517/TOXIQLOOT)

Die Gilde **TOXIQ** ist die Heimatgilde des Addons („Ein Addon der Gilde TOXIQ“), nicht der Herausgeber.
