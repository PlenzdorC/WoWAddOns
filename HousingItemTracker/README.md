# Housing Item Tracker - WoW Addon

Ein World of Warcraft Addon, das alle Items markiert, die für das Housing-Crafting (Decor-Items) benötigt werden.

## Features

- **Tooltip-Markierung**: Zeigt im Tooltip an, wenn ein Item für Housing-Crafting benötigt wird
- **Icon-Markierung**: Zeigt ein grünes Icon auf Items in Taschen und Inventar
- **Detaillierte Informationen**: Zeigt an, für welche Decor-Items ein Material benötigt wird
- **Automatische Updates**: Daten können über das Scraper-Skript aktualisiert werden

## Installation

1. Kopiere den Ordner `HousingItemTracker` in dein WoW AddOns Verzeichnis:
   - Windows: `World of Warcraft\_retail_\Interface\AddOns\`
   - Mac: `Applications/World of Warcraft/_retail_/Interface/AddOns/`

2. Stelle sicher, dass die Datei `HousingItemTrackerDB.lua` vorhanden ist (wird vom Scraper generiert)

## Datenbank aktualisieren

Um die Datenbank mit den neuesten Items von WoWDB zu aktualisieren:

### Windows:
Führe einfach `update_database.bat` aus (doppelklick).

### Linux/Mac:
```bash
chmod +x update_database.sh
./update_database.sh
```

### Manuell:
1. Installiere Python-Abhängigkeiten:
   ```bash
   pip install -r requirements.txt
   ```

2. Führe den Scraper aus:
   ```bash
   python scraper.py
   ```

3. Die generierte `HousingItemTrackerDB.lua` wird automatisch erstellt. Kopiere sie ins Addon-Verzeichnis:
   - Windows: `World of Warcraft\_retail_\Interface\AddOns\HousingItemTracker\`
   - Mac: `Applications/World of Warcraft/_retail_/Interface/AddOns/HousingItemTracker/`

## Dateien

- `HousingItemTracker.toc` - Addon-Metadaten
- `HousingItemTracker.lua` - Haupt-Addon-Code
- `HousingItemTrackerDB.lua` - Item-Datenbank (wird vom Scraper generiert)
- `scraper.py` - Python-Skript zum Scrapen der WoWDB-Daten
- `requirements.txt` - Python-Abhängigkeiten

## Hinweise

- Der Scraper benötigt eine aktive Internetverbindung
- Das Scrapen kann einige Zeit dauern (je nach Anzahl der Items), da höfliche Pausen zwischen Requests eingelegt werden
- Die Datenbank wird als JSON (`housing_items.json`) und als Lua-Datei gespeichert
- Falls der Scraper keine Items findet, könnte die WoWDB-Seite JavaScript verwenden. In diesem Fall könnte Selenium oder eine ähnliche Lösung benötigt werden

## Funktionsweise

Das Addon:
1. Lädt die Item-Datenbank beim Start
2. Prüft jedes Item im Tooltip, ob es für Housing benötigt wird
3. Zeigt grüne Icons auf Items in Taschen und Inventar
4. Zeigt im Tooltip an, für welche Decor-Items ein Material benötigt wird

## Bekannte Einschränkungen

- Die Icon-Markierung funktioniert nur mit dem Standard-UI
- Bei benutzerdefinierten UI-Addons (z.B. ElvUI) könnte die Icon-Positionierung angepasst werden müssen

## Lizenz

Frei verwendbar für private Zwecke.

