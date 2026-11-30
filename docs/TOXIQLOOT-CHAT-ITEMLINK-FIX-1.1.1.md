# TOXIQLOOT 1.1.1 – Chat-Gegenstandslinks

## Nachgewiesene Ursache

Shift-Klick rief `ns:ItemLink` → `ChatEdit_InsertLink(link)` auf (`UI/Main-nav3-dyn.lua`).

Wenn `GetItemInfo` keinen Link lieferte (auf Forever oft: globale API fehlt oder Item noch nicht im Cache), erzeugten `Services/Items.lua` / `Items_ClientSafe.lua` einen **synthetischen** Hyperlink:

```text
|c…|Hitem:<id>::::::::80:::::::|h[Name]|h|r
```

Vergleich mit echten Inventar-Links (Classic/Forever): typisch `item:<id>:0:0:0:0:0:0:0` (wenige Felder, vom Client validiert) – nicht Retail-`linkLevel 80` mit 16 Payload-Feldern.

Verhalten exakt wie gemeldet und wie [Ludwig#33](https://github.com/tullamods/Ludwig/issues/33) (Classic): Link erscheint im Eingabefeld, beim Enter verwirft der Client die Nachricht still (kein Lua-Fehler).

Betrifft **alle** Items, die über den Forge-Pfad laufen – besonders Forever-IDs ohne sofortiges `GetItemInfo`. Wenn ein authentischer `GetItemInfo`-Link vorliegt, wäre Versand möglich; der Forge war der Default-Fallback.

Andere Chat-Addons/Kanäle: sekundär; die Forge-Ablehnung reicht als Ursache.

## Fix (gezielt)

| Datei | Änderung |
|---|---|
| `Services/Items_ChatLink.lua` | neu: `ItemChatLink`, `InsertItemChatLink`, `ItemTooltipHyperlink`; kein Forge |
| `Services/Items.lua`, `Items_ClientSafe.lua` | `ItemLink` liefert nur noch echte `|Hitem:`-Links oder `nil` |
| `UI/Main-nav3-dyn.lua` | Shift-Klick → `InsertItemChatLink`; Tooltip → `ItemTooltipHyperlink` / `SetItemByID` |
| TOC / `Init.lua` | Version **1.1.1**, ChatLink laden |

GitHub-Release **1.1.0** unverändert. Patch lokal als 1.1.1 vorbereitet.

## Ingame-Test (Ulli)

1. `/reload` mit TOC 1.1.1  
2. Shift-Klick auf bekanntes Item (z. B. aus Inventar bereits gesehen) → Enter → Nachricht mit klickbarem Link  
3. Shift-Klick auf noch nie geladenes Forever-Item → Hinweis „noch nicht geladen“; nach kurzer Wartezeit erneut → Versand  
4. Ohne andere Chat-Addons wiederholen (Kontrolle)

**Ingame-Erfolg hier nicht gemeldet** – nicht im Spiel geprüft.
