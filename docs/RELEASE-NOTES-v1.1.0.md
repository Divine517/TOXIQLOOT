# TOXIQLOOT 1.1.0

**Erste öffentliche Version** – ein Addon der Gilde TOXIQ für **WoW Forever 1.60.1** (Interface `16001`).

Entwickelt und herausgegeben von **Divine517**. Repository: https://github.com/Divine517/TOXIQLOOT

## Download

- `TOXIQLOOT-v1.1.0-forever.zip`
- WowUp: **Get Addons → Install from URL** → `https://github.com/Divine517/TOXIQLOOT`
- Manuell: entpacken nach `<WoW-Forever-Ordner>/_forever_/Interface/AddOns/TOXIQLOOT/`
- Nach der Installation oder einem Update im Spiel **`/reload`** eingeben.

## Was TOXIQLOOT kann

- Eigenes Fenster mit Navigation Kategorie → Eintrag → Gruppe → Gegenstände
- Kategorien: Dungeons (34 Einträge), Raids (10), PvP (14), Fraktionen (9), Berufe (13), Sammlungen (27), Welt (Weltbosse)
- Suche, Favoriten, Slot- und Typfilter mit „Zurücksetzen“
- Fraktionsblick `Auto → Allianz → Horde → Beide`; „Auto“ folgt dem eingeloggten Charakter
- Berufe mit Rezeptkategorien, Materialien und Ergebnis
- Rezeptquellen mit Quellentyp, NPC-Name, NPC-ID, Zone und Prüfstatus; in Forever geprüfte Händler zuerst
- Beobachtete Dropchancen aus Everloot, wo Daten vorliegen
- Händlerkosten in Itemzeile und Tooltip (Gold, Ehre, Marken/Abzeichen, Händlergunst, Währungen, Tausch), nur mit belegter Quelle; widersprüchliche Preise sind als „unbestätigt“ markiert
- Minimap-Knopf, Chatbefehle `/tox`, `/tox help`, `/tox stats`, `/tox resetfilters`, `/tox reset`, `/tox debug`

Die Zahlen sind die Einträge im ausgelieferten Datenstand (`Data/Catalog.lua`) und keine Vollständigkeitsangabe.

## Änderungen gegenüber dem Entwicklungsstand

- Version `1.1.0-entwicklung` → `1.1.0`; Chat-Ausgabe beim Login zeigt jetzt ebenfalls 1.1.0
- TOC: Autor **Divine517**; Kurzbeschreibung als Addon der Gilde TOXIQ
- README, Herausgeber und Release-Notizen: Divine517 als Entwickler/Projektinhaber/Herausgeber; Gilde TOXIQ als Addon-Heimat
- `THIRD_PARTY.md` mit Quellen und Lizenzen, vollständiger GPLv2-Text in `COPYING`, MIT-Lizenztexte in `licenses/`
- Release-ZIP enthält nur die Dateien, die das Addon lädt, plus Media und Lizenzdokumente

Inhalte, Datenbanken, Navigation und Preise sind gegenüber dem letzten Entwicklungsstand unverändert.

## Bekannte Grenzen

- Daten sind nicht vollständig und können Fehler enthalten
- Viele Kaufkosten und Dropchancen fehlen, weil keine belegte Quelle vorliegt
- Einige Rezeptquellen sind klassische Angaben und für Forever unbestätigt (so gekennzeichnet)
- Oberfläche nur Deutsch; viele Bossnamen noch englisch
- Einige Forever-Raids und -Listen sind Platzhalter ohne Gegenstände
- Im Spiel noch nicht vollständig getestet; geprüft wurde mit Offline-Smokes

## Lizenz und Quellen

GPL-2.0-only. Daten abgeleitet aus AtlasLoot Classic (GPLv2), Spyglass (MIT), Tradebook/LibProfessionDB (MIT), AllTheThings (MIT) und den Forever-Clientdaten. Dropchancen: Data from Everloot (https://everloot.app), CC BY-SA 4.0. Einzelheiten in `THIRD_PARTY.md`.

Herausgeber: Divine517. Die Gilde TOXIQ ist nicht der Herausgeber.

World of Warcraft ist eine Marke von Blizzard Entertainment. Dieses Projekt steht in keiner Verbindung zu Blizzard.
