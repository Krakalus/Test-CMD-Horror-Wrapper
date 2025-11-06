@echo off
REM Ghost Terminal Echoes - Deployment Script
REM Sets up the tool for system-wide usage

setlocal enabledelayedexpansion

echo.
echo ╔═══════════════════════════════════════════════════════════════╗
echo ║                    👻 GHOST TERMINAL ECHOES 👻                ║
echo ║                     Deployment Wizard                        ║
echo ╚═══════════════════════════════════════════════════════════════╝
echo.

REM Check if running as administrator
net session >nul 2>&1
if errorlevel 1 (
    echo [👻] This deployment requires administrator privileges
    echo [👻] Please run as administrator to install system-wide
    echo.
    echo [👻] Alternative: Use portable mode (no admin required)
    echo [👻] Just run ghost.bat from this folder
    echo.
    pause
    exit /b 1
)

echo Choose deployment option:
echo.
echo [1] Install to Program Files (Recommended)
echo [2] Install to C:\Tools
echo [3] Add current location to PATH
echo [4] Cancel
echo.
set /p "choice=Enter your choice (1-4): "

if "%choice%"=="1" (
    set "INSTALL_DIR=%ProgramFiles%\GhostTerminalEchoes"
) else if "%choice%"=="2" (
    set "INSTALL_DIR=C:\Tools\GhostTerminalEchoes"
) else if "%choice%"=="3" (
    set "INSTALL_DIR=%~dp0"
    goto :add_to_path
) else if "%choice%"=="4" (
    echo [👻] Deployment cancelled. The spirits remain local...
    pause
    exit /b 0
) else (
    echo [👻] Invalid choice. The spirits are confused...
    pause
    exit /b 1
)

REM Create installation directory
echo.
echo [👻] Creating installation directory: !INSTALL_DIR!
if not exist "!INSTALL_DIR!" (
    mkdir "!INSTALL_DIR!" 2>nul
    if errorlevel 1 (
        echo [👻] Failed to create directory: !INSTALL_DIR!
        pause
        exit /b 1
    )
)

REM Copy files
echo [👻] Copying files...
xcopy "%~dp0*" "!INSTALL_DIR!\" /E /I /Y >nul 2>&1
if errorlevel 1 (
    echo [👻] Failed to copy files to !INSTALL_DIR!
    pause
    exit /b 1
)

set "INSTALL_DIR=!INSTALL_DIR!"

:add_to_path
REM Add to system PATH
echo [👻] Adding to system PATH...

REM Get current PATH
for /f "tokens=2*" %%a in ('reg query "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" /v PATH 2^>nul') do set "CURRENT_PATH=%%b"

REM Check if already in PATH
echo "!CURRENT_PATH!" | findstr /C:"!INSTALL_DIR!" >nul
if not errorlevel 1 (
    echo [👻] Directory already in PATH: !INSTALL_DIR!
    goto :create_shortcuts
)

REM Add to PATH
set "NEW_PATH=!CURRENT_PATH!;!INSTALL_DIR!"
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" /v PATH /t REG_EXPAND_SZ /d "!NEW_PATH!" /f >nul 2>&1
if errorlevel 1 (
    echo [👻] Failed to update system PATH
    echo [👻] You may need to add manually: !INSTALL_DIR!
) else (
    echo [👻] Successfully added to system PATH
)

:create_shortcuts
REM Create desktop shortcut
echo [👻] Creating desktop shortcut...
set "DESKTOP=%USERPROFILE%\Desktop"
set "SHORTCUT=%DESKTOP%\Ghost Terminal Echoes.lnk"

powershell -Command "$WshShell = New-Object -comObject WScript.Shell; $Shortcut = $WshShell.CreateShortcut('%SHORTCUT%'); $Shortcut.TargetPath = '%INSTALL_DIR%\ghost.bat'; $Shortcut.WorkingDirectory = '%INSTALL_DIR%'; $Shortcut.Description = 'Ghost Terminal Echoes - Haunted Command History'; $Shortcut.Save()" 2>nul

if exist "%SHORTCUT%" (
    echo [👻] Desktop shortcut created: Ghost Terminal Echoes.lnk
) else (
    echo [👻] Could not create desktop shortcut
)

REM Create start menu entry
echo [👻] Creating start menu entry...
set "STARTMENU=%ProgramData%\Microsoft\Windows\Start Menu\Programs"
if not exist "%STARTMENU%\Ghost Terminal Echoes" mkdir "%STARTMENU%\Ghost Terminal Echoes" 2>nul

set "STARTSHORTCUT=%STARTMENU%\Ghost Terminal Echoes\Ghost Terminal Echoes.lnk"
powershell -Command "$WshShell = New-Object -comObject WScript.Shell; $Shortcut = $WshShell.CreateShortcut('%STARTSHORTCUT%'); $Shortcut.TargetPath = '%INSTALL_DIR%\ghost.bat'; $Shortcut.WorkingDirectory = '%INSTALL_DIR%'; $Shortcut.Description = 'Ghost Terminal Echoes - Haunted Command History'; $Shortcut.Save()" 2>nul

if exist "%STARTSHORTCUT%" (
    echo [👻] Start menu entry created
) else (
    echo [👻] Could not create start menu entry
)

echo.
echo ╔═══════════════════════════════════════════════════════════════╗
echo ║                      👻 DEPLOYMENT COMPLETE 👻                ║
echo ║                                                               ║
echo ║  Installation directory: !INSTALL_DIR!                       ║
echo ║                                                               ║
echo ║  You can now run from anywhere:                              ║
echo ║  • ghost.bat (interactive launcher)                          ║
echo ║  • haunt.bat -MockMode (direct command)                      ║
echo ║                                                               ║
echo ║  Or use the desktop/start menu shortcuts                     ║
echo ║                                                               ║
echo ║  The spirits have been successfully deployed! 👻             ║
echo ╚═══════════════════════════════════════════════════════════════╝
echo.
echo [👻] Note: You may need to restart your command prompt for PATH changes to take effect
echo.
pause
endlocal