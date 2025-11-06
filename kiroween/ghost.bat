@echo off
REM Ghost Terminal Echoes - Simple Launcher (FIXED)
REM Quick launcher for the haunted terminal experience

setlocal enabledelayedexpansion

REM Get the directory where this script is located
set "GHOST_DIR=%~dp0"

REM Check if we're in the right directory
if not exist "%GHOST_DIR%haunt.bat" (
    echo [👻] Error: Cannot find haunt.bat in %GHOST_DIR%
    echo [👻] Make sure you're running this from the kiroween directory
    pause
    exit /b 1
)

REM Display welcome message
echo.
echo ╔═══════════════════════════════════════════════════════════════╗
echo ║                    👻 GHOST TERMINAL ECHOES 👻                ║
echo ║                     Quick Launcher v1.2                      ║
echo ╚═══════════════════════════════════════════════════════════════╝
echo.
echo Choose your haunting experience:
echo.
echo [1] Mock Mode (Safe - uses sample data)
echo [2] Real Mode (Uses your actual PowerShell history)
echo [3] Exit
echo.
set /p "choice=Enter your choice (1-3): "

if "!choice!"=="1" (
    echo.
    echo [👻] Starting mock mode haunting...
    echo.
    call "%GHOST_DIR%haunt.bat" -MockMode
    goto :end
)

if "!choice!"=="2" (
    echo.
    echo [👻] ⚠️  WARNING: This will read your real PowerShell command history
    echo [👻] Only harmless cosmetic transformations will be applied
    echo [👻] Your original history will NOT be modified
    echo.
    set /p "confirm=Are you sure? (y/N): "
    
    if /i "!confirm!"=="y" (
        echo.
        echo [👻] Starting real mode haunting...
        echo.
        call "%GHOST_DIR%haunt.bat"
    ) else (
        echo [👻] Haunting cancelled. The spirits understand your caution...
    )
    goto :end
)

if "!choice!"=="3" (
    echo [👻] Farewell! The spirits await your return...
    goto :end
)

echo [👻] Invalid choice. The spirits are confused...

:end
echo.
echo [👻] Check the haunt_dir folder for your possessed session files!
echo.
pause
endlocal