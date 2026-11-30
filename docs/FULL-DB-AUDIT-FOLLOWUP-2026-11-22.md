# Follow-up zum Gap-Audit (nach Vollintegration)

Quelle: [AL completeness gap audit](909b1242-f5ef-40a0-a78c-d6568fa06347)

## Umgesetzt in diesem Follow-up

| Audit-Fund | Maßnahme | Ergebnis |
|---|---|---|
| Dual-Item-Zeilen `{slot, id1, id2}` – zweite ID verworfen (z. B. 22524 Argentumdämmerung) | `item_ids()` nimmt beide IDs | **+5 Unique** (6.272 → **6.277**), Links 8.230 → **8.238**; `22524` in ArgentDawn |
| Installation | erneut gespiegelt | Catalog `uniqueItems = 6277` |

## Bewusst unverändert (Audit bestätigt bestehende Entscheidung)

| Thema | Begründung |
|---|---|
| `data-tbc.lua` (84 Keys) | Forever-TOC lädt die Datei, Runtime: `GameVersion_LT(BC) → return`. Kein TBC-Loot auf Classic Forever. |
| `forever.lua` | Nicht in Forever-TOC; veraltet gegenüber `data.lua`. |
| `PVP_RANKS` | ICON_ITTYPE (Rang-Icons), keine Beute. |
| PRICE / FactionID / `f###rep#` | Metadaten-Schema noch nicht eingeführt; Beziehungen über Gruppen/Rufstufen-Namen bleiben. |
| `droprate.lua` / `source.lua` | Keine Entry-Loottabellen. |

## Aktueller Stand nach Follow-up

- Entries Classic Forever: **104/104**
- Unique Items: **6.277**
- Item-Links: **8.238**
- Gesamteinschätzung unverändert: **PARTIAL** (AL-Classic-Loot praktisch vollständig; Wowhead-Vendor-IDs und Preis-Metadaten offen)

**HARD STOP** bleibt. Ingame-`/reload` empfohlen.
