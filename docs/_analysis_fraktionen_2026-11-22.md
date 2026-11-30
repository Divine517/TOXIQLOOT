# Fachanalyse Fraktionen (vor Implementierung)

Datum: 2026-11-22  
Rolle: Cursor Auto (Koordination)  
Backup: `_backup_fraktionen_2026-11-22`  
Nav3-Referenz: byte-identisch zu `_backup_rezeptquellen_2026-11-22` (Ingame PASS)  
Rezeptquellen-Ingame: UNKNOWN (nicht mit Nav3 verwechseln)

## Beobachtung

TOXIQLOOT hatte vor diesem Auftrag keine Fraktionslogik in Code/UI/SavedVariables.
AtlasLoot Classic (lokal, GPLv2) trennt A/H über ALLIANCE_DIFF/HORDE_DIFF; der Import hat das verloren.
Tradebook CommunityVendors hat kein Faction-Feld; Ableitung nur konservativ über Hauptstadt/Startzone-uiMapID.

## Bedienkonzept (entschieden)

Kontextbezogener Fraktionsblick, kein globaler Alles-Filter.

| Modus | Bedeutung |
|---|---|
| Auto | UnitFactionGroup("player") zur Laufzeit; fehlt API → Beide |
| Allianz / Horde | Manueller Blick |
| Beide | Vergleich / vollständige Sicht |

Persistenz: `TOXIQLOOTDB.factionView` (nicht unter `filters`).

### Wirkt auf

- PvP-Itemlisten (Stormpike vs Frostwolf etc.)
- Mounts/Tabards mit Item-Tags
- Wintersäbler (Allianz)
- Explizit benannte Allianz/Horde-Dungeongruppen (Alcaz, Krol'Dok)
- Rezept-Fundort: passende NPCs zuerst, Rezept selbst nie ausblenden

### Wirkt bewusst nicht auf

- Neutrale Ruf-Fraktionen
- Allgemeine Dungeon-/Raid-Bossbeute ohne Tag
- Berufsrezepte als solche

## Sicherheitsregeln

- Unbekannt ≠ gegnerisch → nicht ausblenden
- NPC-Fraktion ≠ Item-Bindung ≠ Rezeptverwendbarkeit
- ForeverDB nicht lesen
- Nav3-Kern (ensureMid/midRows/Spalten) unangetastet

## Lizenzquellen für Tags

- AtlasLootClassic LICENSE = GPL-2 → kompatibel
- Tradebook MIT → NPC-Zugang nur konservativ
