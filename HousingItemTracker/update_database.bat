@echo off
echo Housing Item Tracker - Datenbank Update
echo ========================================
echo.

REM Pruefe ob Python installiert ist
python --version >nul 2>&1
if errorlevel 1 (
    echo FEHLER: Python ist nicht installiert oder nicht im PATH!
    echo Bitte installiere Python von https://www.python.org/
    pause
    exit /b 1
)

REM Installiere Abhaengigkeiten
echo Installiere Python-Abhaengigkeiten...
pip install -r requirements.txt

if errorlevel 1 (
    echo FEHLER: Konnte Abhaengigkeiten nicht installieren!
    pause
    exit /b 1
)

REM Fuehre Scraper aus
echo.
echo Starte Scraper...
python scraper.py

if errorlevel 1 (
    echo FEHLER: Scraper ist fehlgeschlagen!
    pause
    exit /b 1
)

echo.
echo Fertig! Die Datenbank wurde aktualisiert.
echo Kopiere HousingItemTrackerDB.lua ins Addon-Verzeichnis.
pause

