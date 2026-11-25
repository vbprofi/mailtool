@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Mail-Tool: Release-Paket packen

rem ===========================================================================
rem  publish\packen.bat - packt die uebersetzten Programme zu mail-tool.zip,
rem  dem Asset eines GitHub-Releases fuer "? > Auf Update pruefen..." (ab 0.12)
rem
rem  Vorher:   compile.cmd, compile_x86.cmd und compile_arm64.cmd (bzw. make,
rem            make ARCH=x86 und make ARCH=arm64),
rem            optional sign.cmd zum Signieren
rem  Ergebnis: publish\mail-tool.zip - alle Dateien direkt in der Wurzel:
rem            mailtool.exe, mailtool_x86.exe, updater.exe, version.txt,
rem            mailtool_arm64.exe (ab 0.18.2),
rem            README.md, LICENSE.txt, LICENSE_en.txt (ab 0.17),
rem            LICENSE-7zip.txt, LICENSE-hunspell.txt (ab 0.20)
rem            (und die .map-Dateien, falls da)
rem            licgen.exe (Lizenzwerkzeug) kommt NIE ins Paket.
rem
rem  Geprueft wird: alle Programme vorhanden, dieselbe Version (aus der
rem  Versionsangabe der EXE-Dateien), updater.exe ist ein 32-Bit-Programm.
rem  Benutzerdaten (data, pgp, temp, mailtool.ini) kommen nie ins Paket.
rem ===========================================================================

cd /d "%~dp0"
set "BIN=%~dp0..\bin"
set "STAGE=%~dp0paket"
set "OUT=%~dp0mail-tool.zip"
set "PS=powershell -NoProfile -NonInteractive -ExecutionPolicy Bypass -Command"

for %%F in (mailtool.exe mailtool_x86.exe mailtool_arm64.exe updater.exe) do (
    if not exist "%BIN%\%%F" (
        echo FEHLER: "%BIN%\%%F" fehlt. Bitte zuerst compile.cmd, compile_x86.cmd und compile_arm64.cmd ausfuehren.
        goto :fehler
    )
)
if not exist "%~dp0release-notes.md" (
    echo FEHLER: publish\release-notes.md fehlt ^(Beschreibung fuer die Veroeffentlichung^).
    goto :fehler
)
if not exist "%~dp0..\README.md" (
    echo FEHLER: README.md fehlt.
    goto :fehler
)
for %%F in (LICENSE.txt LICENSE_en.txt) do (
    if not exist "%~dp0..\%%F" (
        echo FEHLER: %%F fehlt ^(Nutzungsbedingungen, ab 0.17^).
        goto :fehler
    )
)
findstr /l /c:"[E-Mail-Adresse des Herausgebers]" "%~dp0..\LICENSE.txt" >nul 2>nul
if not errorlevel 1 echo WARNUNG: In LICENSE.txt stehen noch Platzhalter in eckigen Klammern ^(Kontakt, Spende^).

rem --- Versionen lesen (ProductVersion, z. B. 0.12.0) ------------------------
set "VER="
set "VERX86="
set "VERUPD="
for /f "usebackq delims=" %%V in (`%PS% "(Get-Item -LiteralPath '%BIN%\mailtool.exe').VersionInfo.ProductVersion"`) do set "VER=%%V"
for /f "usebackq delims=" %%V in (`%PS% "(Get-Item -LiteralPath '%BIN%\mailtool_x86.exe').VersionInfo.ProductVersion"`) do set "VERX86=%%V"
for /f "usebackq delims=" %%V in (`%PS% "(Get-Item -LiteralPath '%BIN%\updater.exe').VersionInfo.ProductVersion"`) do set "VERUPD=%%V"
if not defined VER (
    echo FEHLER: Die Version von mailtool.exe liess sich nicht lesen.
    goto :fehler
)
echo mailtool.exe     %VER%
echo mailtool_x86.exe %VERX86%
echo updater.exe      %VERUPD%
if not "%VER%"=="%VERX86%" (
    echo FEHLER: mailtool.exe und mailtool_x86.exe haben verschiedene Versionen.
    goto :fehler
)
if not "%VER%"=="%VERUPD%" (
    echo FEHLER: updater.exe hat eine andere Version als mailtool.exe.
    goto :fehler
)
rem Form Major.Minor.Patch (wie der Git-Tag v%VER%)
%PS% "if ('%VER%' -notmatch '^\d+\.\d+\.\d+$') { exit 1 }"
if errorlevel 1 (
    echo FEHLER: Die Version "%VER%" hat nicht die Form Major.Minor.Patch - siehe headers\AppVersion.h.
    goto :fehler
)

rem --- updater.exe muss 32 Bit sein (laeuft dann auf jedem Windows) ---------
%PS% "$b=[IO.File]::ReadAllBytes('%BIN%\updater.exe'); $o=[BitConverter]::ToInt32($b,60); if ([BitConverter]::ToUInt16($b,$o+4) -ne 0x14c) { exit 1 }"
if errorlevel 1 (
    echo FEHLER: updater.exe ist kein 32-Bit-Programm. Bitte mit compile_x86.cmd bzw. make uebersetzen.
    goto :fehler
)

rem --- ARM64-Version (ab 0.18.2 Pflicht) -------------------------------------
rem Seit 0.18.2 gibt es mailtool_arm64.exe. Sie muss in jedem Paket stecken,
rem sonst lehnt das Update auf ARM-Geraeten das Paket ab.
set "VERARM="
for /f "usebackq delims=" %%V in (`%PS% "(Get-Item -LiteralPath '%BIN%\mailtool_arm64.exe').VersionInfo.ProductVersion"`) do set "VERARM=%%V"
echo mailtool_arm64.exe %VERARM%
if not "%VER%"=="%VERARM%" (
    echo FEHLER: mailtool_arm64.exe hat eine andere Version als mailtool.exe.
    goto :fehler
)

rem --- Dateien sammeln -------------------------------------------------------
if exist "%STAGE%" rd /s /q "%STAGE%"
mkdir "%STAGE%"
if not exist "%STAGE%\" goto :fehler
for %%F in (mailtool.exe mailtool_x86.exe mailtool_arm64.exe updater.exe) do (
    copy /y "%BIN%\%%F" "%STAGE%\%%F" >nul
    if errorlevel 1 goto :fehler
)
rem Dateiliste ohne FOR-Schleife: in 0.12 ueberschrieb die Schleifenvariable
rem F den Anfang von FILES, so dass nur die letzte .map-Datei im ZIP landete.
set "FILES=mailtool.exe mailtool_x86.exe mailtool_arm64.exe updater.exe version.txt README.md LICENSE.txt LICENSE_en.txt LICENSE-7zip.txt LICENSE-hunspell.txt"
if exist "%BIN%\mailtool.map" (
    copy /y "%BIN%\mailtool.map" "%STAGE%\mailtool.map" >nul
    if errorlevel 1 goto :fehler
    set "FILES=%FILES% mailtool.map"
)
if exist "%BIN%\mailtool_x86.map" (
    copy /y "%BIN%\mailtool_x86.map" "%STAGE%\mailtool_x86.map" >nul
    if errorlevel 1 goto :fehler
    set "FILES=%FILES% mailtool_x86.map"
)
if exist "%BIN%\mailtool_arm64.map" (
    copy /y "%BIN%\mailtool_arm64.map" "%STAGE%\mailtool_arm64.map" >nul
    if errorlevel 1 goto :fehler
    set "FILES=%FILES% mailtool_arm64.map"
)
rem Anzahl der erwarteten Dateien aus der Liste selbst zaehlen (ab 0.21: vorher
rem eine feste Zahl, die beim Ergaenzen von LICENSE-hunspell.txt in 0.20 nicht
rem mitgezogen wurde - "Dateien im Paket: 13 von 12")
set "COUNT=0"
for %%W in (%FILES%) do set /a COUNT+=1
copy /y "%~dp0..\README.md" "%STAGE%\README.md" >nul
if errorlevel 1 goto :fehler
copy /y "%~dp0..\LICENSE.txt" "%STAGE%\LICENSE.txt" >nul
if errorlevel 1 goto :fehler
copy /y "%~dp0..\LICENSE_en.txt" "%STAGE%\LICENSE_en.txt" >nul
if errorlevel 1 goto :fehler
copy /y "%~dp0..\thirdparty\7zip\License.txt" "%STAGE%\LICENSE-7zip.txt" >nul
if errorlevel 1 goto :fehler
copy /y "%~dp0..\thirdparty\hunspell\COPYING.MPL" "%STAGE%\LICENSE-hunspell.txt" >nul
if errorlevel 1 goto :fehler
> "%STAGE%\version.txt" echo %VER%

rem --- ZIP erstellen ---------------------------------------------------------
rem tar.exe (Windows 10 ab 1803) schreibt mit -a und der Endung .zip ein
rem ZIP-Archiv; sonst Compress-Archive von PowerShell.
if exist "%OUT%" del /f /q "%OUT%"
where tar >nul 2>nul
if not errorlevel 1 (
    tar -a -c -f "%OUT%" -C "%STAGE%" %FILES%
) else (
    %PS% "Compress-Archive -Path '%STAGE%\*' -DestinationPath '%OUT%' -CompressionLevel Optimal"
)
if not exist "%OUT%" (
    echo FEHLER: mail-tool.zip wurde nicht erstellt.
    goto :fehler
)

rem --- ZIP kontrollieren: genau die erwarteten Dateien, alle in der Wurzel ---
set "INZIP=0"
for /f "usebackq delims=" %%N in (`%PS% "Add-Type -AssemblyName System.IO.Compression.FileSystem; $z=[IO.Compression.ZipFile]::OpenRead('%OUT%'); $n=@($z.Entries | Where-Object { $_.FullName -notmatch '[\\/]' -and $_.Length -gt 0 }).Count; $z.Dispose(); $n"`) do set "INZIP=%%N"
echo Dateien im Paket: %INZIP% von %COUNT%
if not "%INZIP%"=="%COUNT%" (
    echo FEHLER: mail-tool.zip enthaelt nicht alle Dateien aus "%STAGE%".
    del /f /q "%OUT%"
    goto :fehler
)
%PS% "Add-Type -AssemblyName System.IO.Compression.FileSystem; $z=[IO.Compression.ZipFile]::OpenRead('%OUT%'); $z.Entries | ForEach-Object { '  ' + $_.FullName + '  (' + $_.Length + ' Bytes)' }; $z.Dispose()"

rem --- Pruefsumme ausgeben ---------------------------------------------------
set "SHA="
for /f "usebackq delims=" %%H in (`%PS% "(Get-FileHash -Algorithm SHA256 -LiteralPath '%OUT%').Hash.ToLower()"`) do set "SHA=%%H"
for %%Z in ("%OUT%") do set "SIZE=%%~zZ"

echo.
echo ===========================================================================
echo  Fertig: %OUT%
echo  Version: %VER%     Groesse: %SIZE% Bytes
echo  SHA-256: %SHA%
echo ===========================================================================
echo.
echo  Veroeffentlichen auf GitHub: publish\releasen.cmd ausfuehren, oder von Hand:
echo   1. Tag setzen und hochladen:
echo        git tag v%VER%
echo        git push origin v%VER%
echo   2. GitHub: Releases ^> "Draft a new release" ^> Tag v%VER% waehlen,
echo      mail-tool.zip als Datei anhaengen, als Beschreibung den Text aus
echo      publish\release-notes.md einfuegen und "Publish release"
echo      (NICHT als Pre-release markieren).
echo      Oder mit der GitHub-CLI:
echo        gh release create v%VER% "%OUT%" --title "Mail-Tool %VER%" --notes-file "%~dp0release-notes.md"
echo   3. Kontrolle: Auf der Release-Seite zeigt GitHub fuer mail-tool.zip den
echo      SHA-256-Wert an. Er muss mit dem obigen uebereinstimmen.
echo.
goto :ende

:fehler
echo.
echo Das Paket wurde NICHT erstellt.
endlocal
pause
exit /b 1

:ende
endlocal
pause
exit /b 0
