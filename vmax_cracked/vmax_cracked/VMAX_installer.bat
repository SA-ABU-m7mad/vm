@echo off
title VMAX Spoofer Installer - One Click Setup
color 0A

:: Check if running as admin, if not, auto-elevate
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Requesting Administrator privileges...
    powershell start -verb runas '%0'
    exit /b
)

:: Set working directory to script location
cd /d "%~dp0"

:: Configuration
set TARGET_DIR=C:\Windows\GameBarPresenceWriter
set BACKUP_DIR=%TARGET_DIR%_backup
set SOURCE_DIR=%~dp0Files
set EXE_NAME=VMAX_spoof_cracked.exe

:: Start installer
cls
echo.
echo ============================================================
echo              VMAX Spoofer - Easy Installer
echo ============================================================
echo.
echo This installer will:
echo   1. Install required files to GameBarPresenceWriter
echo   2. Make files read-only (prevents overwrites)
echo   3. Launch VMAX_spoof_cracked.exe
echo.
echo Required files:
echo   - eu4837.exe
echo   - i3782.bat
echo   - rn3987.exe
echo   - Solution.exe
echo   - Solution64.sys
echo   - volume.exe
echo.
echo ============================================================
echo.
echo Options:
echo   [1] Install / Reinstall (overwrite existing files)
echo   [2] Uninstall (remove everything)
echo   [3] Exit
echo.
choice /C 123 /N /M "Choose option (1/2/3): "

if errorlevel 3 goto :EOF
if errorlevel 2 goto :UNINSTALL
if errorlevel 1 goto :INSTALL

:INSTALL
cls
echo.
echo ============================================================
echo                     Installing...
echo ============================================================
echo.

:: Step 1: Create directory
echo [1/5] Creating installation directory...
if not exist "%TARGET_DIR%" (
    mkdir "%TARGET_DIR%" 2>nul
    echo       ✓ Created: %TARGET_DIR%
) else (
    echo       ✓ Already exists
)

:: Step 2: Check for source files
echo [2/5] Checking for required files...

if not exist "%SOURCE_DIR%" (
    echo.
    echo       ✗ ERROR: 'Files' folder not found!
    echo.
    echo       Please create a folder named 'Files' next to this installer
    echo       and put these files inside it.
    echo.
    echo Press any key to exit...
    pause >nul
    exit /b 1
)

:: Check each required file
set MISSING=0
for %%f in (eu4837.exe i3782.bat rn3987.exe Solution.exe Solution64.sys volume.exe) do (
    if not exist "%SOURCE_DIR%\%%f" (
        echo       ✗ Missing: %%f
        set MISSING=1
    )
)

if %MISSING% EQU 1 (
    echo.
    echo       ✗ ERROR: One or more required files are missing!
    echo       Please make sure all 6 files are in the 'Files' folder.
    echo.
    echo Press any key to exit...
    pause >nul
    exit /b 1
)
echo       ✓ All 6 files found

:: Step 3: Copy and protect files
echo [3/5] Installing files (this may take a moment)...

set COPIED=0
for %%f in (eu4837.exe i3782.bat rn3987.exe Solution.exe Solution64.sys volume.exe) do (
    set /a COPIED+=1
    echo       Copying: %%f
    
    :: Remove read-only if exists (so we can overwrite)
    attrib -r "%TARGET_DIR%\%%f" 2>nul
    
    :: Copy the file
    copy /y "%SOURCE_DIR%\%%f" "%TARGET_DIR%\" >nul 2>&1
    
    :: Set to read-only
    attrib +r "%TARGET_DIR%\%%f" >nul 2>&1
)

echo       ✓ Copied %COPIED% file(s)

:: Step 4: Protect the directory
echo [4/5] Securing installation...
takeown /F "%TARGET_DIR%" /R /D Y >nul 2>&1
icacls "%TARGET_DIR%" /grant "Administrators:(OI)(CI)F" /inheritance:r >nul 2>&1
echo       ✓ Directory secured

:: Step 5: Launch
echo [5/5] Launching VMAX Spoofer...

if exist "%EXE_NAME%" (
    start "" "%EXE_NAME%"
    echo       ✓ VMAX_spoof_cracked.exe launched
) else (
    echo       ⚠ Warning: '%EXE_NAME%' not found!
    echo       Please place VMAX_spoof_cracked.exe in this folder
)

echo.
echo ============================================================
echo                    INSTALLATION COMPLETE!
echo ============================================================
echo.
echo Files installed to: %TARGET_DIR%
echo.
echo Installed files:
dir /b "%TARGET_DIR%\*.exe" "%TARGET_DIR%\*.bat" "%TARGET_DIR%\*.sys" 2>nul
echo.
echo All files are read-only - spoofer cannot overwrite them
echo.
echo ============================================================
echo.
echo Installation successful!
echo.
echo Press any key to exit...
pause >nul
goto :EOF

:UNINSTALL
cls
echo.
echo ============================================================
echo                    UNINSTALLING...
echo ============================================================
echo.

:: Backup existing files (optional)
if exist "%TARGET_DIR%" (
    echo Creating backup at: %BACKUP_DIR%
    if exist "%BACKUP_DIR%" rmdir /s /q "%BACKUP_DIR%" 2>nul
    mkdir "%BACKUP_DIR%" 2>nul
    copy "%TARGET_DIR%\*.*" "%BACKUP_DIR%\" >nul 2>&1
    echo ✓ Backup created
)

:: Remove read-only and delete specific files
echo Removing files...
attrib -r "%TARGET_DIR%\eu4837.exe" 2>nul
attrib -r "%TARGET_DIR%\i3782.bat" 2>nul
attrib -r "%TARGET_DIR%\rn3987.exe" 2>nul
attrib -r "%TARGET_DIR%\Solution.exe" 2>nul
attrib -r "%TARGET_DIR%\Solution64.sys" 2>nul
attrib -r "%TARGET_DIR%\volume.exe" 2>nul

del /q "%TARGET_DIR%\eu4837.exe" 2>nul
del /q "%TARGET_DIR%\i3782.bat" 2>nul
del /q "%TARGET_DIR%\rn3987.exe" 2>nul
del /q "%TARGET_DIR%\Solution.exe" 2>nul
del /q "%TARGET_DIR%\Solution64.sys" 2>nul
del /q "%TARGET_DIR%\volume.exe" 2>nul

:: Remove directory if empty
rmdir "%TARGET_DIR%" 2>nul

echo.
echo ============================================================
echo                 UNINSTALL COMPLETE!
echo ============================================================
echo.
echo Backup saved to: %BACKUP_DIR%
echo.
echo Press any key to exit...
pause >nul
goto :EOF