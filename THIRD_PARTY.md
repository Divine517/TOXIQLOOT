# TOXIQLOOT – Fremdquellen und Lizenzen

Stand: Version 1.1.0 (2026-11-23)

## Gesamtprojekt

TOXIQLOOT steht als Ganzes unter der **GNU General Public License Version 2** (GPL-2.0-only), siehe [LICENSE](LICENSE) und [COPYING](COPYING) (vollständiger Lizenztext). Das gilt für den Addon-Code (`Core/`, `DB/`, `Services/`, `UI/`, `Locale/`) und die aus AtlasLoot abgeleiteten Datenmodule.

Ausnahme: Die Datendatei `Data/LootSources_Everloot.lua` steht unter CC BY-SA 4.0 (siehe unten). Der Addon-Code bleibt GPL-2.0-only. **Hinweis zur Lizenzverträglichkeit:** Creative Commons beschreibt eine Einweg-Kompatibilität von BY-SA 4.0 nur mit GPLv3, nicht mit GPL-2.0. Ob die Einbettung dieses Datensatzes in ein GPL-2.0-only-Addon unbedenklich ist, ist **nicht abschließend geklärt** (siehe Abschnitt Everloot). Keine eigenmächtige Umlizenzierung.

Daten aus MIT-lizenzierten Quellen sind in die GPL-2.0-only-Datenmodule eingeflossen. Die MIT-Lizenz erlaubt das, verlangt aber, dass Urheberrechtsvermerk und Lizenztext mitgeliefert werden. Die unveränderten Lizenztexte liegen im Ordner [`licenses/`](licenses/).

Die Quellen sind zusätzlich im TOC-Feld `## X-Data-Attribution` und in den Kopfkommentaren der jeweiligen Datendateien genannt.

## Übersicht

| Quelle | Lizenz | Urheber | Verwendet für | Dateien (Auswahl) |
|---|---|---|---|---|
| AtlasLoot Classic / AtlasLoot Classic Forever | GPLv2 | Hoizame, Sliccer und Mitwirkende | Instanz-, Raid-, PvP-, Fraktions-, Sammlungs- und Weltlisten; Fraktions-Tags; 6 Düsterbruch-Preise (`PRICE_EXTRA`) | `Data/Dungeons/`, `Data/Raids/`, `Data/PvP/`, `Data/Factions/`, `Data/Collections/`, `Data/World/`, `Data/FactionTags_v1.lua`, `Data/VendorBuyPrices_v3.lua` |
| Spyglass | MIT | Karl-HeinzSchneider | Ergänzte Dungeon-Beute, Boss-NPC-Kandidaten, Berufskategorien (SpellEffect), Ehre/Marken/Token-Kosten | `Data/Dungeons/*_spyglass_v3fix.lua`, `Data/BossNpcBindings_Spyglass_Candidates_v3.lua`, `Data/Crafting/*_effects_v1.lua`, `Data/VendorBuyPrices_v3.lua` |
| Everloot | CC BY-SA 4.0 (Daten) | Everloot | In Forever beobachtete Dropchancen, Boss-NPC-Zuordnungen | `Data/LootSources_Everloot.lua`, `Data/BossNpcBindings_Everloot.lua` |
| Tradebook | MIT | Decoupled Lane Studio | Rezeptquellen, Händler-/Lehrer-Scans, NPC-Namen, Händlerpreise in Kupfer und Händlergunst | `Data/Crafting/ProfessionRecipeSources_v1.lua`, `Data/Crafting/RecipeSourceDetails_v1.lua`, `Data/Crafting/NpcNames_RecipeSources.lua`, `Data/NpcFaction_v1.lua`, `Data/VendorBuyPrices_v3.lua` |
| LibProfessionDB (über Tradebook `SourceData`) | MIT | Pmptasty (laut Tradebook-README; in den Datendateien „Pimptasty“ geschrieben) | Klassische Rezeptquellen | `Data/Crafting/ProfessionRecipeSources_v1.lua`, `Data/Crafting/RecipeSourceDetails_v1.lua` |
| AllTheThings | MIT | AllTheThings WoW Addon | Händlerkosten (`cost=`), Händlernachweis für Client-Preise | `Data/VendorBuyPrices_v3.lua` |
| WoW-Forever-Clientdaten (ItemSparse, SkillLineAbility, SpellReagents, SpellEffect u. a., über wago.tools) | Blizzard-Spieldaten | Blizzard Entertainment | Item-/Zauber-/Rezept-IDs, Materialien, Grund-Kaufpreis (`BuyPrice`) nur mit Händlernachweis | `Data/ProfessionDB_Forever.lua`, `Data/Crafting/*`, `Data/VendorBuyPrices_v3.lua` |

## Einzelheiten

### AtlasLoot Classic (GPLv2)

- Projekt: AtlasLoot Classic (https://github.com/Hoizame/AtlasLootClassic) in der Forever-Ausgabe.
- Lizenz: GNU GPL Version 2, identisch mit dem Text in [COPYING](COPYING).
- Die Datenmodule wurden offline aus den AtlasLoot-Lua-Tabellen erzeugt. Es wird **kein** AtlasLoot-Code und keine AtlasLoot-Laufzeit verwendet.
- Die Rechte der AtlasLoot-Autoren an ihren Beiträgen bleiben bestehen.

### Spyglass (MIT)

- Projekt: https://github.com/Karl-HeinzSchneider/WoW-Spyglass
- Copyright (c) 2026 Karl-HeinzSchneider
- Lizenztext: [licenses/LICENSE-Spyglass-MIT.txt](licenses/LICENSE-Spyglass-MIT.txt)

### Everloot (CC BY-SA 4.0)

- Projekt: https://everloot.app (Code: https://github.com/Everloot/everloot, AGPL-3.0 – **nicht** verwendet; nur die veröffentlichten Daten)
- Pflichtangabe: **Data from Everloot (https://everloot.app), CC BY-SA 4.0.**
- Lizenz: Creative Commons Namensnennung – Weitergabe unter gleichen Bedingungen 4.0 International, https://creativecommons.org/licenses/by-sa/4.0/
- ShareAlike gilt für die Datendatei `Data/LootSources_Everloot.lua` und ihre Bearbeitungen. Datenstand und Importzeitpunkt stehen im Dateikopf.
- **Tatsächliche Nutzung:** Dropchancen und Boss-NPC-Zuordnungen in Forever; geladen über TOC (`Data/LootSources_Everloot.lua`, `Data/BossNpcBindings_Everloot.lua`).
- **Rechtliche Unsicherheit (offen):** CC BY-SA 4.0 ist laut Creative Commons einweg-kompatibel mit **GPLv3**, nicht mit **GPL-2.0** (https://creativecommons.org/compatible-licenses/). TOXIQLOOT ist **GPL-2.0-only**. Die Kennzeichnung als „abtrennbarer Datensatz“ ersetzt keine abschließende Rechtsklärung. Vor öffentlicher Freigabe Option wählen: Datensatz entfernen, Lizenzstrategie mit Beratung klären, oder mit dokumentierter Unsicherheit veröffentlichen. Keine Umlizenzierung ohne Entscheidung des Rechteinhabers.

### Tradebook (MIT)

- Projekt: https://github.com/TankerALane/Tradebook
- Copyright (c) 2026 Decoupled Lane Studio
- Lizenztext: [licenses/LICENSE-Tradebook-MIT.txt](licenses/LICENSE-Tradebook-MIT.txt)
- Die Tradebook-Daten enthalten Rezeptquellen aus LibProfessionDB (MIT, Pmptasty).

### AllTheThings (MIT)

- Projekt: https://github.com/ATTWoWAddon/AllTheThings
- Copyright (c) 2026 AllTheThings WoW Addon
- Lizenztext: [licenses/LICENSE-AllTheThings-MIT.txt](licenses/LICENSE-AllTheThings-MIT.txt)

### WoW-Forever-Clientdaten

- Build-Stände laut Dateiköpfen: 1.60.1.70790, 1.60.1.70938 und 1.60.1.71037.
- Es werden nur IDs und technische Werte genutzt. Gegenstandsnamen, Symbole und Tooltips liest das Addon zur Laufzeit aus dem Client.
- Ein Client-`BuyPrice` wird nur übernommen, wenn AllTheThings oder Spyglass einen klassischen Händler für das Item belegt.

## Nicht verwendet

- **ForeverDB** (GPL-3.0) – keine Laufzeitabhängigkeit, kein Import von ForeverDB-Datensätzen/Texten in Rezept-, Fraktions- oder Preisdaten.
  - **PvP-Listen (Option 2, 2026-11-23):** `Data/PvP/Forever_Darkspear_complete.lua` und `Data/PvP/Forever_Theramore_complete.lua` – Herkunft der ID-Auswahl war Namensabgleich mit ForeverDB-deDE-Itemnamen; übernommen wurden **nur Item-IDs**. Verifiziert gegen Forever-Client **ItemSparse 1.60.1.70790** und Spyglass MIT `pvp/darkspear_islands.lua`. Darkspear: 12/13 Sparse, 1× Spyglass (272063). Theramore: 10/21 Sparse, 10× Spyglass, 1× offen (279825, auch Alcaz-Dungeon; Status unconfirmed). Kategorien und Daten belassen. Nachweis: `docs/forever_pvp_id_verify_2026-11-23.json`. Ob die reine ID-Auswahl per ForeverDB-Namen mit GPL-2.0-only verträglich ist, bleibt eine Restunsicherheit; es wurden keine ForeverDB-Inhalte kopiert.
- **QuestieDB**, **NorgannonDB** (GPL-3.0) – nicht übernommen.
- **Wowhead** – kein Scraping, kein Export; nur manuelle Stichproben als Referenz.
- **Forever Leveling BiS** (All Rights Reserved) – nur optische Anregung; weder Code noch Grafiken übernommen.

## Eigene Werke

- Addon-Code in `Core/`, `DB/`, `Services/`, `UI/`, `Locale/`: Divine517 (Herausgeber), GPL-2.0-only. Ein Addon der Gilde TOXIQ.
- Icon `Media/TOXIQLOOT_Icon*` aus der Grafik der Gilde TOXIQ, GPL-2.0-only als Teil des Addons.

## Marken

World of Warcraft und Blizzard Entertainment sind Marken von Blizzard Entertainment, Inc. TOXIQLOOT steht in keiner Verbindung zu Blizzard und wird nicht von Blizzard unterstützt.
