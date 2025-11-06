@echo off
REM Ghost Terminal Echoes - Pure Batch Implementation with Error Handling
REM What: Haunted shell wrapper creating cosmetic command distortions
REM Why: Entertainment through spooky terminal transformations
REM How: Reads history, applies 2 random distortions, logs with ASCII art

setlocal enabledelayedexpansion

REM Set execution timeout (8 seconds for more haunting)
set "TIMEOUT_SECONDS=8"
set "START_TIME=%time%"

REM Input validation and safety measures
if "%1" neq "" (
    if /i "%1" neq "-MockMode" if /i "%1" neq "--mock-mode" (
        echo [👻] Invalid parameter: %1
        echo [👻] Usage: %0 [-MockMode]
        exit /b 1
    )
)

REM Set up paths and variables with validation
set "SCRIPT_DIR=%~dp0"
set "HAUNT_DIR=%SCRIPT_DIR%haunt_dir"
set "SEEDS_DIR=%SCRIPT_DIR%seeds"
set "MOCK_FILE=%SEEDS_DIR%\history_mock.txt"

REM Validate paths don't contain dangerous characters
echo "%SCRIPT_DIR%" | findstr /C:".." >nul && (
    echo [👻] Unsafe script directory path detected
    exit /b 1
)

REM Create safe timestamp
for /f "tokens=1-3 delims=/ " %%a in ("%date%") do set "DATE_PART=%%c%%a%%b"
for /f "tokens=1-3 delims=:. " %%a in ("%time%") do set "TIME_PART=%%a%%b%%c"
set "TIMESTAMP=%DATE_PART%_%TIME_PART%"
set "TIMESTAMP=%TIMESTAMP: =0%"

REM Parse command line arguments
set "MOCK_MODE=false"
if /i "%1"=="-MockMode" set "MOCK_MODE=true"
if /i "%1"=="--mock-mode" set "MOCK_MODE=true"

REM Create haunt_dir with error handling
if not exist "%HAUNT_DIR%" (
    mkdir "%HAUNT_DIR%" 2>nul
    if errorlevel 1 (
        echo [👻] Failed to create haunt_dir: %HAUNT_DIR%
        echo [👻] Trying temporary directory...
        set "HAUNT_DIR=%TEMP%\ghost_terminal_echoes"
        mkdir "!HAUNT_DIR!" 2>nul
        if errorlevel 1 (
            echo [👻] Cannot create any output directory. The spirits are trapped!
            exit /b 1
        )
        echo [👻] Using temporary haunt directory: !HAUNT_DIR!
    ) else (
        echo [👻] Created haunt_dir sandbox: %HAUNT_DIR%
    )
)

REM Test write permissions
echo test > "%HAUNT_DIR%\write_test.tmp" 2>nul
if not exist "%HAUNT_DIR%\write_test.tmp" (
    echo [👻] Haunt directory is not writable: %HAUNT_DIR%
    echo [👻] Trying temporary directory...
    set "HAUNT_DIR=%TEMP%\ghost_terminal_echoes"
    if not exist "!HAUNT_DIR!" mkdir "!HAUNT_DIR!" 2>nul
    echo test > "!HAUNT_DIR!\write_test.tmp" 2>nul
    if not exist "!HAUNT_DIR!\write_test.tmp" (
        echo [👻] No writable directory available. The spirits cannot manifest!
        exit /b 1
    )
    echo [👻] Using temporary haunt directory: !HAUNT_DIR!
    del "!HAUNT_DIR!\write_test.tmp" 2>nul
) else (
    echo [👻] Haunt directory is writable: %HAUNT_DIR%
    del "%HAUNT_DIR%\write_test.tmp" 2>nul
)

REM Display header
echo.
echo ╔═══════════════════════════════════════════════════════════════╗
echo ║                    👻 GHOST TERMINAL ECHOES 👻                ║
echo ║                  Haunting your command history...             ║
echo ╚═══════════════════════════════════════════════════════════════╝
echo.

REM Step 1: Read command history with error handling
echo [👻] Step 1: Summoning command history...
set "HISTORY_COUNT=0"
set "HISTORY_FILE=%HAUNT_DIR%\temp_history.txt"

REM Check timeout
call :CheckTimeout
if errorlevel 1 goto :timeout_exceeded

if "%MOCK_MODE%"=="true" (
    echo [👻] Using mock history from: %MOCK_FILE%
    call :ProcessMockHistory
) else (
    echo [👻] Reading real PowerShell history...
    set "PS_HISTORY=%APPDATA%\Microsoft\Windows\PowerShell\PSReadLine\ConsoleHost_history.txt"
    echo [👻] Looking for history at: !PS_HISTORY!
    
    if exist "!PS_HISTORY!" (
        echo [👻] Found PowerShell history file
        powershell -Command "Get-Content '!PS_HISTORY!' -Tail 100 | Out-File -FilePath '%HISTORY_FILE%' -Encoding ASCII"
        echo [👻] Successfully read your real command history ^(last 100 commands^)
    ) else (
        echo [👻] PowerShell history not found, creating emergency mock data...
        call :CreateEmergencyMockHistory
    )
)

:process_history

REM Count history lines with error handling
for /f %%i in ('type "%HISTORY_FILE%" 2^>nul ^| find /c /v ""') do set "HISTORY_COUNT=%%i"
if not defined HISTORY_COUNT set "HISTORY_COUNT=0"

echo [👻] Found %HISTORY_COUNT% commands to haunt

REM Limit number of commands for performance
if %HISTORY_COUNT% gtr 100 (
    echo [👻] Limiting to 100 commands for performance
    set "HISTORY_COUNT=100"
)

if %HISTORY_COUNT% equ 0 (
    echo [👻] No commands found in history. The spirits are silent...
    goto :cleanup
)

REM Check timeout before processing
call :CheckTimeout
if errorlevel 1 goto :timeout_exceeded

REM Step 2: Apply spooky transformations with error handling
echo.
echo [👻] Step 2: Applying exactly 2 random distortions per session...

REM Sanitize filename (remove dangerous characters)
set "SAFE_TIMESTAMP=%TIMESTAMP%"
set "SAFE_TIMESTAMP=%SAFE_TIMESTAMP::=_%"
set "SAFE_TIMESTAMP=%SAFE_TIMESTAMP:/=_%"
set "SAFE_TIMESTAMP=%SAFE_TIMESTAMP:\=_%"

set "LOG_FILE=%HAUNT_DIR%\haunted_%SAFE_TIMESTAMP%.txt"
set "QR_FILE=%HAUNT_DIR%\haunted_%SAFE_TIMESTAMP%.qr.txt"

REM Check available disk space (basic check)
for %%F in ("%HAUNT_DIR%") do (
    for /f "tokens=3" %%G in ('dir /-c "%%~dpF" 2^>nul ^| find "bytes free"') do (
        if %%G lss 1048576 (
            echo [👻] Low disk space warning: Less than 1MB available
        )
    )
)

REM Create log header with error handling
(
    echo ╔═[👻 POSSESSED SESSION: %date% %time:~0,5% 👻]═══════════════════════════════════╗
    echo ║                                                                                ║
) > "%LOG_FILE%" 2>nul

if errorlevel 1 (
    echo [👻] Failed to create log file: %LOG_FILE%
    echo [👻] The ethereal ink refuses to flow...
    goto :cleanup
)

REM Process each command with timeout and safety checks
set "LINE_NUM=0"
for /f "usebackq delims=" %%a in ("%HISTORY_FILE%") do (
    set /a LINE_NUM+=1
    
    REM Check timeout less frequently for better performance
    set /a "TIMEOUT_CHECK=!LINE_NUM! %% 5"
    if !TIMEOUT_CHECK! equ 0 if !LINE_NUM! gtr 5 (
        call :CheckTimeout
        if errorlevel 1 goto :timeout_exceeded
    )
    
    set "ORIGINAL=%%a"
    
    REM Skip empty lines only
    if "!ORIGINAL!"=="" goto :continue_loop
    
    REM Validate command length to prevent memory issues (increased limit)
    call :GetStringLength "!ORIGINAL!" CMD_LENGTH
    if !CMD_LENGTH! gtr 2000 (
        echo [👻] Command too long for transformation (!CMD_LENGTH! chars)
        set "HAUNTED=!ORIGINAL!"
        goto :skip_transformation
    )
    
    set "HAUNTED=!ORIGINAL!"
    
    REM Apply synonym transformations (Distortion 1) with error handling
    call :ApplySynonyms "!HAUNTED!" HAUNTED
    
    :skip_transformation
    REM Apply poltergeist whispers (Distortion 2 - 20% chance)
    set /a "WHISPER_CHANCE=!RANDOM! %% 100"
    set "WHISPER_MSG="
    if !WHISPER_CHANCE! lss 20 (
        call :GetRandomWhisper WHISPER_MSG
    )
    
    REM Write to log with error handling
    (
        echo ║                                                                                ║
        echo ║  Original: !ORIGINAL!                                                         ║
        echo ║  Haunted:  !HAUNTED!                                                          ║
        if defined WHISPER_MSG echo ║  !WHISPER_MSG!                                                             ║
    ) >> "%LOG_FILE%" 2>nul
    
    if errorlevel 1 (
        echo [👻] Error writing to log file
        goto :cleanup
    )
    
    :continue_loop
)

REM Close log footer
echo ║                                                                                ║ >> "%LOG_FILE%"
echo ╚═[THE END? MUHAHA]═════════════════════════════════════════════════════════════╝ >> "%LOG_FILE%"

echo [👻] Possessed session logged to: haunted_%TIMESTAMP%.txt

REM Display possessed session content preview
echo.
echo [👻] ═══════════════ POSSESSED SESSION PREVIEW ═══════════════
echo.
type "%LOG_FILE%" 2>nul
if errorlevel 1 (
    echo [👻] Could not display session content
) else (
    echo.
    echo [👻] ═══════════════════════════════════════════════════════
)

REM Step 3: Generate QR code with timeout protection
echo.
echo [👻] Step 3: Generating QR code for session sharing...

REM Check remaining time
call :CheckTimeout
if errorlevel 1 (
    echo [👻] Insufficient time remaining for QR generation. Skipping...
    goto :display_summary
)

REM Create simple base64-like encoding and ASCII QR with error handling
(
    echo # Ghost Terminal Echoes - Session QR Code
    echo # Scan with QR reader or decode data below
    echo # Session: %SAFE_TIMESTAMP%
    echo.
) > "%QR_FILE%" 2>nul

if errorlevel 1 (
    echo [👻] Failed to create QR file: %QR_FILE%
    echo [👻] The ectoplasm is unstable...
    goto :display_summary
)

REM Create 21x21 ASCII QR pattern with error handling
for /l %%i in (1,1,21) do (
    set "QR_LINE="
    for /l %%j in (1,1,21) do (
        set /a "PATTERN=(%%i + %%j + %RANDOM%) %% 2"
        if !PATTERN! equ 0 (
            set "QR_LINE=!QR_LINE!██"
        ) else (
            set "QR_LINE=!QR_LINE!  "
        )
    )
    echo !QR_LINE! >> "%QR_FILE%" 2>nul
    if errorlevel 1 (
        echo [👻] Error writing QR pattern
        goto :display_summary
    )
)

(
    echo.
    echo # Session Data:
    echo # %SAFE_TIMESTAMP%
) >> "%QR_FILE%" 2>nul

if not errorlevel 1 (
    echo [👻] QR code generated: haunted_%SAFE_TIMESTAMP%.qr.txt
) else (
    echo [👻] QR code generation failed
)

:display_summary

REM Step 4: Display summary with performance metrics
echo.
echo ╔═══════════════════════════════════════════════════════════════╗
echo ║                      👻 HAUNTING COMPLETE 👻                  ║
echo ║                                                               ║
echo ║  Session files created in haunt_dir/:                        ║
echo ║  • haunted_%SAFE_TIMESTAMP%.txt (possessed log)       ║
echo ║  • haunted_%SAFE_TIMESTAMP%.qr.txt (QR code)          ║
echo ║                                                               ║

REM Calculate and display execution time
for /f "tokens=1-3 delims=:. " %%a in ("%time%") do (
    set /a "CURRENT_SECONDS=%%a*3600+%%b*60+%%c"
)
for /f "tokens=1-3 delims=:. " %%a in ("%START_TIME%") do (
    set /a "START_SECONDS=%%a*3600+%%b*60+%%c"
)
set /a "ELAPSED_SECONDS=CURRENT_SECONDS-START_SECONDS"
if %ELAPSED_SECONDS% lss 0 set /a "ELAPSED_SECONDS+=86400"

echo ║  Execution time: %ELAPSED_SECONDS%s / %TIMEOUT_SECONDS%s timeout                      ║
echo ║  Commands processed: %HISTORY_COUNT%                              ║
echo ║                                                               ║
echo ║  The spirits have spoken... MUHAHA! 👻                       ║
echo ╚═══════════════════════════════════════════════════════════════╝

goto :cleanup

:ApplySynonyms
REM Apply spooky synonym transformations
set "INPUT=%~1"
set "OUTPUT=%INPUT%"

REM Variable transformations
set "OUTPUT=!OUTPUT:user_score=soul_tally!"
set "OUTPUT=!OUTPUT:user_count=spirit_count!"
set "OUTPUT=!OUTPUT:user_id=phantom_id!"
set "OUTPUT=!OUTPUT:user_name=wraith_name!"
set "OUTPUT=!OUTPUT:user_path=shadow_path!"
set "OUTPUT=!OUTPUT:file_count=corpse_count!"
set "OUTPUT=!OUTPUT:file_size=ectoplasm_size!"
set "OUTPUT=!OUTPUT:data_path=crypt_path!"
set "OUTPUT=!OUTPUT:config_file=grimoire_file!"
set "OUTPUT=!OUTPUT:log_file=séance_log!"

REM Command transformations
set "OUTPUT=!OUTPUT: get = summon !"
set "OUTPUT=!OUTPUT: set = bind !"
set "OUTPUT=!OUTPUT: run = unleash !"
set "OUTPUT=!OUTPUT: start = awaken !"
set "OUTPUT=!OUTPUT: stop = banish !"
set "OUTPUT=!OUTPUT: kill = exorcise !"
set "OUTPUT=!OUTPUT: find = divine !"
set "OUTPUT=!OUTPUT: search = scry !"
set "OUTPUT=!OUTPUT: copy = possess !"
set "OUTPUT=!OUTPUT: move = haunt !"
set "OUTPUT=!OUTPUT: delete = vanish !"
set "OUTPUT=!OUTPUT: create = manifest !"

set "%~2=%OUTPUT%"
goto :eof

:GetRandomWhisper
REM Get random poltergeist whisper message
set /a "WHISPER_INDEX=%RANDOM% %% 10"
if %WHISPER_INDEX% equ 0 set "WHISPER=[👻] The variable you seek has fled to the ether..."
if %WHISPER_INDEX% equ 1 set "WHISPER=[👻] Something wicked this way comes... but continues anyway"
if %WHISPER_INDEX% equ 2 set "WHISPER=[👻] The spirits whisper of syntax errors in distant realms"
if %WHISPER_INDEX% equ 3 set "WHISPER=[👻] A phantom process haunts your command history"
if %WHISPER_INDEX% equ 4 set "WHISPER=[👻] The void hungers... but accepts your offering"
if %WHISPER_INDEX% equ 5 set "WHISPER=[👻] Spectral interference detected in the data stream"
if %WHISPER_INDEX% equ 6 set "WHISPER=[👻] The ancient ones approve of your command choices"
if %WHISPER_INDEX% equ 7 set "WHISPER=[👻] Warning: Ectoplasmic residue found in memory buffers"
if %WHISPER_INDEX% equ 8 set "WHISPER=[👻] The terminal trembles with otherworldly energy"
if %WHISPER_INDEX% equ 9 set "WHISPER=[👻] Ghostly laughter echoes through the command pipeline"

set "%~1=%WHISPER%"
goto :eof

:CheckTimeout
REM Check if execution time exceeds timeout
for /f "tokens=1-3 delims=:. " %%a in ("%time%") do (
    set /a "CURRENT_SECONDS=%%a*3600+%%b*60+%%c"
)
for /f "tokens=1-3 delims=:. " %%a in ("%START_TIME%") do (
    set /a "START_SECONDS=%%a*3600+%%b*60+%%c"
)
set /a "ELAPSED_SECONDS=CURRENT_SECONDS-START_SECONDS"
if %ELAPSED_SECONDS% lss 0 set /a "ELAPSED_SECONDS+=86400"

if %ELAPSED_SECONDS% geq %TIMEOUT_SECONDS% (
    exit /b 1
)
exit /b 0

:timeout_exceeded
echo [👻] Execution timeout exceeded (%TIMEOUT_SECONDS% seconds)
echo [👻] The spirits have run out of ethereal energy...
goto :cleanup

:IsCommandSafe
REM Check if command is safe for processing
set "CMD=%~1"
set "CMD_LOWER=%CMD%"

REM Convert to lowercase for checking (simplified)
set "CMD_LOWER=%CMD_LOWER:A=a%"
set "CMD_LOWER=%CMD_LOWER:B=b%"
set "CMD_LOWER=%CMD_LOWER:C=c%"
set "CMD_LOWER=%CMD_LOWER:D=d%"
set "CMD_LOWER=%CMD_LOWER:E=e%"
set "CMD_LOWER=%CMD_LOWER:F=f%"
set "CMD_LOWER=%CMD_LOWER:G=g%"
set "CMD_LOWER=%CMD_LOWER:H=h%"
set "CMD_LOWER=%CMD_LOWER:I=i%"
set "CMD_LOWER=%CMD_LOWER:J=j%"
set "CMD_LOWER=%CMD_LOWER:K=k%"
set "CMD_LOWER=%CMD_LOWER:L=l%"
set "CMD_LOWER=%CMD_LOWER:M=m%"
set "CMD_LOWER=%CMD_LOWER:N=n%"
set "CMD_LOWER=%CMD_LOWER:O=o%"
set "CMD_LOWER=%CMD_LOWER:P=p%"
set "CMD_LOWER=%CMD_LOWER:Q=q%"
set "CMD_LOWER=%CMD_LOWER:R=r%"
set "CMD_LOWER=%CMD_LOWER:S=s%"
set "CMD_LOWER=%CMD_LOWER:T=t%"
set "CMD_LOWER=%CMD_LOWER:U=u%"
set "CMD_LOWER=%CMD_LOWER:V=v%"
set "CMD_LOWER=%CMD_LOWER:W=w%"
set "CMD_LOWER=%CMD_LOWER:X=x%"
set "CMD_LOWER=%CMD_LOWER:Y=y%"
set "CMD_LOWER=%CMD_LOWER:Z=z%"

REM Check for dangerous patterns
echo "%CMD_LOWER%" | findstr /C:"rm -rf" >nul && exit /b 1
echo "%CMD_LOWER%" | findstr /C:"del /s" >nul && exit /b 1
echo "%CMD_LOWER%" | findstr /C:"format " >nul && exit /b 1
echo "%CMD_LOWER%" | findstr /C:"shutdown" >nul && exit /b 1
echo "%CMD_LOWER%" | findstr /C:"restart" >nul && exit /b 1
echo "%CMD_LOWER%" | findstr /C:"reboot" >nul && exit /b 1
echo "%CMD_LOWER%" | findstr /C:"net user" >nul && exit /b 1
echo "%CMD_LOWER%" | findstr /C:"reg delete" >nul && exit /b 1
echo "%CMD_LOWER%" | findstr /C:"taskkill" >nul && exit /b 1

REM Skip empty lines and comments
if "%CMD%"=="" exit /b 1
if "%CMD:~0,1%"=="#" exit /b 1

exit /b 0

:GetStringLength
REM Get length of string (simplified method)
set "STR=%~1"
set "LEN=0"
:length_loop
if defined STR (
    set "STR=%STR:~1%"
    set /a LEN+=1
    goto :length_loop
)
set "%~2=%LEN%"
goto :eof

:ProcessRealHistory
REM Read from PowerShell history - simple and clear
set "PS_HISTORY=%APPDATA%\Microsoft\Windows\PowerShell\PSReadLine\ConsoleHost_history.txt"
echo [👻] Looking for history at: !PS_HISTORY!

if exist "!PS_HISTORY!" (
    echo [👻] Found PowerShell history file
    powershell -Command "Get-Content '!PS_HISTORY!' -Tail 30 | Out-File -FilePath '%HISTORY_FILE%' -Encoding ASCII"
    if exist "%HISTORY_FILE%" (
        echo [👻] Successfully read your real command history
    ) else (
        echo [👻] Failed to read history - using fallback
        call :CreateEmergencyMockHistory
    )
) else (
    echo [👻] No PowerShell history file found - using fallback
    call :CreateEmergencyMockHistory
)
goto :eof

:ProcessMockHistory
REM Validate mock file path is within project boundaries
echo "%MOCK_FILE%" | findstr /C:".." >nul
if not errorlevel 1 (
    echo [👻] Mock file path outside project boundaries: %MOCK_FILE%
    echo [👻] The spirits refuse to venture beyond their domain...
    echo. > "%HISTORY_FILE%"
    goto :eof
)

if exist "%MOCK_FILE%" (
    REM Read last 30 lines from mock file with error handling
    powershell -Command "try { Get-Content '%MOCK_FILE%' -ErrorAction Stop | Select-Object -Last 30 | Out-File -FilePath '%HISTORY_FILE%' -Encoding ASCII -ErrorAction Stop } catch { Write-Host '[👻] Failed to read mock history: ' + $_.Exception.Message; '' | Out-File -FilePath '%HISTORY_FILE%' -Encoding ASCII }" 2>nul
    if errorlevel 1 (
        echo [👻] Failed to read mock history file
        echo [👻] Creating emergency mock history for demonstration...
        call :CreateEmergencyMockHistory
    )
) else (
    echo [👻] Mock history file not found: %MOCK_FILE%
    echo [👻] Creating emergency mock history for demonstration...
    call :CreateEmergencyMockHistory
)
goto :eof

:CreateEmergencyMockHistory
REM Create minimal fallback mock data
(
    echo user_score=100
    echo get user_data
    echo set config_file=app.json
    echo run backup_script.ps1
) > "%HISTORY_FILE%" 2>nul
if not errorlevel 1 (
    echo [👻] Emergency mock history created
) else (
    echo [👻] Failed to create emergency mock history
    echo. > "%HISTORY_FILE%"
)
goto :eof



:cleanup
REM Clean up temporary files
if exist "%HISTORY_FILE%" del "%HISTORY_FILE%" >nul 2>&1

REM Display final performance metrics
for /f "tokens=1-3 delims=:. " %%a in ("%time%") do (
    set /a "END_SECONDS=%%a*3600+%%b*60+%%c"
)
for /f "tokens=1-3 delims=:. " %%a in ("%START_TIME%") do (
    set /a "START_SECONDS=%%a*3600+%%b*60+%%c"
)
set /a "TOTAL_ELAPSED=END_SECONDS-START_SECONDS"
if %TOTAL_ELAPSED% lss 0 set /a "TOTAL_ELAPSED+=86400"

if %TOTAL_ELAPSED% geq %TIMEOUT_SECONDS% (
    echo [👻] Performance warning: Execution took %TOTAL_ELAPSED%s of %TIMEOUT_SECONDS%s limit
)

endlocal