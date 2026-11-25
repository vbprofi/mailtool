@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Mail-Tool: Release auf GitHub veroeffentlichen

rem ===========================================================================
rem  publish\releasen.cmd - stellt mail-tool.zip als GitHub-Release ein, so
rem  dass "? > Auf Update pruefen..." in Mail-Tool es findet (ab 0.13)
rem
rem  Vorher:  publish\packen.bat (erzeugt mail-tool.zip und paket\version.txt)
rem           publish\release-notes.md fuer diese Version schreiben
rem  Braucht: git und die GitHub-CLI "gh" (angemeldet: gh auth login);
rem           der Projektordner ist ein Git-Repository mit Remote "origin"
rem
rem  Ablauf:
rem   1. Version aus paket\version.txt lesen (Tag v<Version>)
rem   2. pruefen: ZIP vorhanden, release-notes.md nennt die Version, Release
rem      und Tag gibt es noch nicht auf GitHub, Arbeitsstand
rem   3. nach Rueckfrage: Tag anlegen (falls noetig) und zu GitHub pushen,
rem      Release mit mail-tool.zip und release-notes.md als Beschreibung
rem      erstellen und als "latest" markieren
rem   4. kontrollieren wie der Updater: releases/latest nennt den neuen Tag,
rem      und der SHA-256-Wert ("digest") von GitHub stimmt mit der Datei
rem ===========================================================================

rem --- Einstellungen -----------------------------------------------------------
rem Ordner einer portablen Git-Installation (leer lassen, wenn git im PATH ist).
rem Ohne Anfuehrungszeichen im Wert: "where" und andere Programme verstehen
rem PATH-Eintraege in Anfuehrungszeichen nicht.
set "GITDIR=C:\Users\pc\Documents\portable\git"
if defined GITDIR if exist "%GITDIR%\cmd\git.exe" set "PATH=%GITDIR%\cmd;%PATH%"

cd /d "%~dp0"
set "PUB=%~dp0"
set "ZIP=%~dp0mail-tool.zip"
set "NOTES=%~dp0release-notes.md"
set "VERFILE=%~dp0paket\version.txt"
set "ASSET=mail-tool.zip"
set "PS=powershell -NoProfile -NonInteractive -ExecutionPolicy Bypass -Command"

rem --- Werkzeuge -------------------------------------------------------------
call gh --version >nul 2>nul
if errorlevel 1 (
    echo FEHLER: Die GitHub-CLI "gh" wurde nicht gefunden ^(https://cli.github.com^).
    goto :fehler
)
call git --version >nul 2>nul
if errorlevel 1 (
    echo FEHLER: git wurde nicht gefunden. Bitte GITDIR oben in releasen.cmd anpassen.
    goto :fehler
)
call gh auth status >nul 2>nul
if errorlevel 1 (
    echo FEHLER: Keine gueltige GitHub-Anmeldung. Bitte "gh auth login" ausfuehren.
    goto :fehler
)

rem --- Dateien und Version ---------------------------------------------------
if not exist "%ZIP%" (
    echo FEHLER: "%ZIP%" fehlt. Bitte zuerst packen.bat ausfuehren.
    goto :fehler
)
if not exist "%VERFILE%" (
    echo FEHLER: "%VERFILE%" fehlt. Bitte zuerst packen.bat ausfuehren.
    goto :fehler
)
if not exist "%NOTES%" (
    echo FEHLER: "%NOTES%" fehlt ^(Beschreibung des Releases^).
    goto :fehler
)
set "VER="
set /p VER=<"%VERFILE%"
for /f "tokens=* delims= " %%V in ("%VER%") do set "VER=%%V"
if not defined VER (
    echo FEHLER: In "%VERFILE%" steht keine Version.
    goto :fehler
)
set "TAG=v%VER%"
findstr /l /c:"%VER%" "%NOTES%" >nul
if errorlevel 1 (
    echo FEHLER: release-notes.md nennt die Version %VER% nicht - ist sie fuer diese Version geschrieben?
    goto :fehler
)

rem Pruefsumme der Datei (zum Vergleich mit GitHub)
set "SHA="
for /f "usebackq delims=" %%H in (`%PS% "(Get-FileHash -Algorithm SHA256 -LiteralPath '%ZIP%').Hash.ToLower()"`) do set "SHA=%%H"
for %%Z in ("%ZIP%") do set "SIZE=%%~zZ"

rem --- Git-Repository --------------------------------------------------------
set "REPO="
for /f "usebackq delims=" %%R in (`git -C "%PUB%." rev-parse --show-toplevel 2^>nul`) do set "REPO=%%R"
if not defined REPO (
    echo FEHLER: "%PUB%" liegt in keinem Git-Repository.
    goto :fehler
)
set "REPO=%REPO:/=\%"
cd /d "%REPO%"
if errorlevel 1 goto :fehler
call git config core.editor notepad
echo Git-Repository: %CD%
echo Letzter Commit:
call git log -1 --oneline
for /f "usebackq delims=" %%C in (`git rev-list --all --count`) do echo Anzahl der Commits: %%C
call git remote get-url origin >nul 2>nul
if errorlevel 1 (
    echo FEHLER: Das Repository hat kein Remote "origin". Einrichten mit:
    echo   git remote add origin https://github.com/BENUTZER/PROJEKT.git
    goto :fehler
)

set "REPOURL="
for /f "usebackq delims=" %%U in (`gh repo view --json url --jq .url`) do set "REPOURL=%%U"
if not defined REPOURL (
    echo FEHLER: Das GitHub-Repository liess sich nicht ermitteln ^(Remote "origin"^).
    goto :fehler
)

rem Gibt es das Release schon?
call gh release view "%TAG%" >nul 2>nul
if not errorlevel 1 (
    echo FEHLER: Das Release %TAG% gibt es auf GitHub bereits.
    echo Bitte in headers\AppVersion.h die Version anheben, neu uebersetzen und packen.
    goto :fehler
)

rem Tag: auf GitHub vorhanden? lokal vorhanden?
set "REMOTETAG=0"
call git ls-remote --exit-code --tags origin "refs/tags/%TAG%" >nul 2>nul
if not errorlevel 1 set "REMOTETAG=1"
set "LOCALTAG=0"
call git rev-parse -q --verify "refs/tags/%TAG%" >nul 2>nul
if not errorlevel 1 set "LOCALTAG=1"

rem Nicht festgeschriebene Aenderungen gehoeren nicht zum Tag
set "DIRTY="
for /f "usebackq delims=" %%L in (`git status --porcelain --untracked-files=no`) do set "DIRTY=1"

rem --- Zusammenfassung und Rueckfrage ----------------------------------------
echo.
echo ===========================================================================
echo  Release:      %TAG%   ^(Titel "Mail-Tool %VER%"^)
echo  Repository:   %REPOURL%
echo  Datei:        %ZIP%
echo                %SIZE% Bytes, SHA-256 %SHA%
echo  Beschreibung: %NOTES%
if "%REMOTETAG%"=="1" echo  Tag:          %TAG% ist auf GitHub schon vorhanden und wird verwendet
if "%REMOTETAG%"=="0" if "%LOCALTAG%"=="1" echo  Tag:          %TAG% ist lokal vorhanden und wird zu GitHub gepusht
if "%REMOTETAG%"=="0" if "%LOCALTAG%"=="0" echo  Tag:          %TAG% wird auf den aktuellen Commit gesetzt und gepusht
echo ===========================================================================
if defined DIRTY (
    echo.
    echo WARNUNG: Es gibt nicht festgeschriebene Aenderungen. Der Tag zeigt nur auf
    echo den letzten Commit; diese Aenderungen gehoeren nicht dazu.
)
echo.
echo ----- Beschreibung -----
type "%NOTES%"
echo ------------------------
echo.
choice /c JN /n /m "Release jetzt veroeffentlichen? [J/N] "
set "ANTWORT=%errorlevel%"
rem nur bei J (1) weiter; N (2), Abbruch mit Strg+C oder Fehler (0, 255) beendet
if not "%ANTWORT%"=="1" (
    echo Abgebrochen, es wurde nichts veraendert.
    goto :ende_fehler
)

rem --- Tag anlegen und pushen ------------------------------------------------
if "%REMOTETAG%"=="1" goto :release
if "%LOCALTAG%"=="1" goto :pushtag
call git tag -a "%TAG%" -m "Mail-Tool %VER%"
if errorlevel 1 goto :fehler
:pushtag
call git push origin "refs/tags/%TAG%"
if errorlevel 1 goto :fehler

rem --- Release erstellen -----------------------------------------------------
:release
call gh release create "%TAG%" "%ZIP%" --title "Mail-Tool %VER%" --notes-file "%NOTES%" --latest --verify-tag
if errorlevel 1 goto :fehler

rem --- Kontrolle wie der Updater ---------------------------------------------
rem releases/latest muss den neuen Tag liefern, und GitHub muss fuer
rem mail-tool.zip denselben SHA-256-Wert ("digest") nennen.
set "LATEST="
set "DIGEST="
set /a TRY=0
:kontrolle
set /a TRY+=1
for /f "usebackq delims=" %%T in (`gh api "repos/{owner}/{repo}/releases/latest" --jq .tag_name`) do set "LATEST=%%T"
for /f "usebackq delims=" %%D in (`gh api "repos/{owner}/{repo}/releases/tags/%TAG%" --jq ".assets[] | select(.name == \"%ASSET%\") | .digest"`) do set "DIGEST=%%D"
if "%LATEST%"=="%TAG%" if defined DIGEST goto :geprueft
if %TRY% geq 6 goto :geprueft
timeout /t 5 /nobreak >nul
goto :kontrolle

:geprueft
echo.
if not "%LATEST%"=="%TAG%" (
    echo WARNUNG: releases/latest nennt "%LATEST%" statt %TAG%. Der Updater findet die
    echo neue Version erst, wenn sie als "Latest" markiert ist ^(Release-Seite bearbeiten^).
    goto :ende_fehler
)
if not "%DIGEST%"=="sha256:%SHA%" (
    echo WARNUNG: GitHub nennt fuer %ASSET% die Pruefsumme "%DIGEST%",
    echo erwartet war sha256:%SHA%. Ohne passende Pruefsumme installiert
    echo Mail-Tool das Update nicht. Bitte die Datei im Release ersetzen.
    goto :ende_fehler
)

echo ===========================================================================
echo  Release %TAG% ist veroeffentlicht und fuer den Updater sichtbar.
echo  Pruefsumme stimmt: %DIGEST%
echo.
echo  Update-Adresse fuer Mail-Tool ^(Extras ^> Einstellungen ^> Programm-Updates^):
echo    %REPOURL%
echo ===========================================================================
echo.
call gh release view "%TAG%" --web
goto :ende

:fehler
echo.
echo FEHLER: Der Vorgang wurde abgebrochen. Bitte die Meldung oben pruefen.
:ende_fehler
endlocal
pause
exit /b 1

:ende
endlocal
pause
exit /b 0
