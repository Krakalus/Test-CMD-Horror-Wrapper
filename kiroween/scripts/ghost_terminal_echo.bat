@echo off
REM Ghost Terminal Echo - Main orchestration script
REM Reads command history and applies spooky transformations
REM Handles both real PowerShell history and mock mode for testing

setlocal enabledelayedexpansion

set "MOCK_MODE=false"
set "MOCK_FILE=seeds\history_mock.txt"

REM Parse command line arguments
:parse_args
if "%~1"=="" goto :main
if /i "%~1"=="--mock-mode" set "MOCK_MODE=true"
if /i "%~1"=="-m" set "MOCK_MODE=true"
if /i "%~1"=="--mock-file" (
    shift
    set "MOCK_FILE=%~1"
)
shift
goto :parse_args

:main
echo === Ghost Terminal Echo ===

REM Get project root (kiroween directory)
set "PROJECT_ROOT=%CD%\kiroween"

call :get_command_history
echo.
echo [Ghost] Retrieved !HISTORY_COUNT! command(s) from history:

REM Display first 5 commands
set /a "display_count=0"
for /f "tokens=*" %%a in ('type "!TEMP_HISTORY!" 2^>nul') do (
    set /a "display_count+=1"
    if !display_count! leq 5 (
        echo   !display_count!: %%a
    )
)

if !HISTORY_COUNT! gtr 5 (
    set /a "remaining=!HISTORY_COUNT!-5"
    echo   ... and !remaining! more commands
)

REM Generate possessed session log
if !HISTORY_COUNT! gtr 0 (
    echo.
    echo [Ghost] Generating possessed session log...
    call "!PROJECT_ROOT!\utils\spook_utils.bat" log "!TEMP_HISTORY!"
)

REM Cleanup
if exist "!TEMP_HISTORY!" del "!TEMP_HISTORY!" >nul 2>&1
goto :eof

:get_command_history
REM Function to read command history (last 30 lines)
REM Sets HISTORY_COUNT variable and creates temporary file with history

set "TEMP_HISTORY=%TEMP%\ghost_history_%RANDOM%.tmp"
set "HISTORY_COUNT=0"

if /i "!MOCK_MODE!"=="true" (
    set "HISTORY_SOURCE=!PROJECT_ROOT!\!MOCK_FILE!"
    echo [Ghost] Using mock history from: !HISTORY_SOURCE!
    
    if exist "!HISTORY_SOURCE!" (
        REM Count total lines in mock file
        set /a "total_lines=0"
        for /f %%a in ('type "!HISTORY_SOURCE!" ^| find /c /v ""') do set "total_lines=%%a"
        
        REM Get last 30 lines (or all if fewer than 30)
        if !total_lines! leq 30 (
            copy "!HISTORY_SOURCE!" "!TEMP_HISTORY!" >nul 2>&1
            set "HISTORY_COUNT=!total_lines!"
        ) else (
            REM Get last 30 lines using more command
            set /a "skip_lines=!total_lines!-30"
            more +!skip_lines! "!HISTORY_SOURCE!" > "!TEMP_HISTORY!" 2>nul
            set "HISTORY_COUNT=30"
        )
    ) else (
        echo [Ghost] Warning: Mock history file not found: !HISTORY_SOURCE!
        echo. > "!TEMP_HISTORY!"
        set "HISTORY_COUNT=0"
    )
) else (
    REM Read from real PowerShell history
    set "PS_HISTORY=%APPDATA%\Microsoft\Windows\PowerShell\PSReadLine\ConsoleHost_history.txt"
    echo [Ghost] Reading real history from: !PS_HISTORY!
    
    if exist "!PS_HISTORY!" (
        REM Count total lines in history file
        set /a "total_lines=0"
        for /f %%a in ('type "!PS_HISTORY!" ^| find /c /v ""') do set "total_lines=%%a"
        
        REM Get last 30 lines (or all if fewer than 30)
        if !total_lines! leq 30 (
            copy "!PS_HISTORY!" "!TEMP_HISTORY!" >nul 2>&1
            set "HISTORY_COUNT=!total_lines!"
        ) else (
            REM Get last 30 lines using more command
            set /a "skip_lines=!total_lines!-30"
            more +!skip_lines! "!PS_HISTORY!" > "!TEMP_HISTORY!" 2>nul
            set "HISTORY_COUNT=30"
        )
    ) else (
        echo [Ghost] Warning: PowerShell history file not found: !PS_HISTORY!
        echo. > "!TEMP_HISTORY!"
        set "HISTORY_COUNT=0"
    )
)
goto :eof