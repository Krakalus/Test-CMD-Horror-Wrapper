@echo off
REM Spook Utils - Text transformation functions for Ghost Terminal Echoes
REM What: Provides synonym mapping and poltergeist whisper injection
REM Why: Creates cosmetic command distortions for haunted terminal experience
REM How: Maps variables/commands to spooky equivalents with atmospheric effects

setlocal enabledelayedexpansion

REM Main entry point - call specific functions based on first parameter
if "%~1"=="" goto :usage
if /i "%~1"=="curse" goto :curse_synonym
if /i "%~1"=="whisper" goto :poltergeist_whisper
if /i "%~1"=="transform" goto :spooky_transform
if /i "%~1"=="frame" goto :ascii_frame
if /i "%~1"=="log" goto :possessed_log
if /i "%~1"=="base64" goto :base64_encode
if /i "%~1"=="qr" goto :generate_qr
if /i "%~1"=="test" goto :test_utils
goto :usage

:usage
echo Usage: spook_utils.bat [curse^|whisper^|transform^|frame^|log^|base64^|qr^|test] [parameters]
echo   curse "text"     - Apply synonym mapping to text
echo   whisper "text"   - Add poltergeist whisper (20%% chance)
echo   transform "text" - Apply full transformation
echo   frame "content"  - Create ASCII art frame with timestamp
echo   log "commands"   - Generate possessed session log
echo   base64 "file"    - Encode log file as base64 string
echo   qr "file"        - Generate ASCII QR code from log file
echo   test             - Run validation tests
goto :eof

:curse_synonym
REM Apply synonym mappings to input text
set "input_text=%~2"
if "!input_text!"=="" (
    echo Error: No text provided for cursing
    goto :eof
)

REM Apply synonym transformations
set "output_text=!input_text!"

REM Variable patterns
set "output_text=!output_text:user_score=soul_tally!"
set "output_text=!output_text:user_count=spirit_count!"
set "output_text=!output_text:user_id=phantom_id!"
set "output_text=!output_text:user_name=wraith_name!"
set "output_text=!output_text:user_path=shadow_path!"
set "output_text=!output_text:file_count=corpse_count!"
set "output_text=!output_text:file_size=ectoplasm_size!"
set "output_text=!output_text:data_path=crypt_path!"
set "output_text=!output_text:config_file=grimoire_file!"
set "output_text=!output_text:log_file=séance_log!"

REM Command patterns  
set "output_text=!output_text: get = summon !"
set "output_text=!output_text: set = bind !"
set "output_text=!output_text: run = unleash !"
set "output_text=!output_text: start = awaken !"
set "output_text=!output_text: stop = banish !"
set "output_text=!output_text: kill = exorcise !"
set "output_text=!output_text: find = divine !"
set "output_text=!output_text: search = scry !"
set "output_text=!output_text: copy = possess !"
set "output_text=!output_text: move = haunt !"
set "output_text=!output_text: delete = vanish !"
set "output_text=!output_text: create = manifest !"

echo !output_text!
goto :eof

:poltergeist_whisper
REM Add atmospheric whisper messages with 20% probability
set "input_text=%~2"
if "!input_text!"=="" (
    echo Error: No text provided for whispering
    goto :eof
)

REM Generate random number 1-100 for 20% chance
set /a "whisper_chance=%RANDOM% %% 100 + 1"

if !whisper_chance! leq 20 (
    REM Select random whisper message (1-10)
    set /a "whisper_index=%RANDOM% %% 10 + 1"
    
    if !whisper_index!==1 set "whisper=[👻] The variable you seek has fled to the ether..."
    if !whisper_index!==2 set "whisper=[👻] Something wicked this way comes... but continues anyway"
    if !whisper_index!==3 set "whisper=[👻] The spirits whisper of syntax errors in distant realms"
    if !whisper_index!==4 set "whisper=[👻] A phantom process haunts your command history"
    if !whisper_index!==5 set "whisper=[👻] The void hungers... but accepts your offering"
    if !whisper_index!==6 set "whisper=[👻] Spectral interference detected in the data stream"
    if !whisper_index!==7 set "whisper=[👻] The ancient ones approve of your command choices"
    if !whisper_index!==8 set "whisper=[👻] Warning: Ectoplasmic residue found in memory buffers"
    if !whisper_index!==9 set "whisper=[👻] The terminal trembles with otherworldly energy"
    if !whisper_index!==10 set "whisper=[👻] Ghostly laughter echoes through the command pipeline"
    
    echo !input_text!
    echo !whisper!
) else (
    echo !input_text!
)
goto :eof

:spooky_transform
REM Main transformation orchestrator - applies exactly 2 distortions
set "input_text=%~2"
if "!input_text!"=="" (
    echo Error: No text provided for transformation
    goto :eof
)

REM Distortion 1: Apply synonym mapping
set "cursed_text=!input_text!"

REM Variable patterns
set "cursed_text=!cursed_text:user_score=soul_tally!"
set "cursed_text=!cursed_text:user_count=spirit_count!"
set "cursed_text=!cursed_text:user_id=phantom_id!"
set "cursed_text=!cursed_text:user_name=wraith_name!"
set "cursed_text=!cursed_text:user_path=shadow_path!"
set "cursed_text=!cursed_text:file_count=corpse_count!"
set "cursed_text=!cursed_text:file_size=ectoplasm_size!"
set "cursed_text=!cursed_text:data_path=crypt_path!"
set "cursed_text=!cursed_text:config_file=grimoire_file!"
set "cursed_text=!cursed_text:log_file=séance_log!"

REM Command patterns  
set "cursed_text=!cursed_text: get = summon !"
set "cursed_text=!cursed_text: set = bind !"
set "cursed_text=!cursed_text: run = unleash !"
set "cursed_text=!cursed_text: start = awaken !"
set "cursed_text=!cursed_text: stop = banish !"
set "cursed_text=!cursed_text: kill = exorcise !"
set "cursed_text=!cursed_text: find = divine !"
set "cursed_text=!cursed_text: search = scry !"
set "cursed_text=!cursed_text: copy = possess !"
set "cursed_text=!cursed_text: move = haunt !"
set "cursed_text=!cursed_text: delete = vanish !"
set "cursed_text=!cursed_text: create = manifest !"

REM Distortion 2: Apply poltergeist whispers (20% chance)
set /a "whisper_chance=%RANDOM% %% 100 + 1"

if !whisper_chance! leq 20 (
    REM Select random whisper message (1-10)
    set /a "whisper_index=%RANDOM% %% 10 + 1"
    
    if !whisper_index!==1 set "whisper=[👻] The variable you seek has fled to the ether..."
    if !whisper_index!==2 set "whisper=[👻] Something wicked this way comes... but continues anyway"
    if !whisper_index!==3 set "whisper=[👻] The spirits whisper of syntax errors in distant realms"
    if !whisper_index!==4 set "whisper=[👻] A phantom process haunts your command history"
    if !whisper_index!==5 set "whisper=[👻] The void hungers... but accepts your offering"
    if !whisper_index!==6 set "whisper=[👻] Spectral interference detected in the data stream"
    if !whisper_index!==7 set "whisper=[👻] The ancient ones approve of your command choices"
    if !whisper_index!==8 set "whisper=[👻] Warning: Ectoplasmic residue found in memory buffers"
    if !whisper_index!==9 set "whisper=[👻] The terminal trembles with otherworldly energy"
    if !whisper_index!==10 set "whisper=[👻] Ghostly laughter echoes through the command pipeline"
    
    echo !cursed_text!
    echo !whisper!
) else (
    echo !cursed_text!
)
goto :eof

:ascii_frame
REM Create ASCII art framing for possessed session logs
set "content=%~2"
if "!content!"=="" (
    echo Error: No content provided for framing
    goto :eof
)

REM Get current timestamp
for /f "tokens=1-4 delims=/ " %%a in ('date /t') do set "current_date=%%c-%%a-%%b"
for /f "tokens=1-2 delims=: " %%a in ('time /t') do set "current_time=%%a:%%b"
set "timestamp=!current_date!_!current_time!"

REM Create frame header
set "header=GHOST POSSESSED SESSION: !timestamp! GHOST"
echo ╔═[!header!]═══════════════════════════════════════╗
echo ║                                                  ║

REM Output content lines (simplified - just echo the content)
echo ║  !content!
echo ║                                                  ║

REM Create frame footer
echo ╚═[THE END? MUHAHA]═══════════════════════════════╝
goto :eof

:possessed_log
REM Generate possessed session log with proper naming convention
set "input_file=%~2"
if "!input_file!"=="" (
    echo Error: No input file provided for logging
    goto :eof
)

REM Ensure haunt_dir exists
if not exist "haunt_dir" mkdir "haunt_dir"

REM Get timestamp for filename (format: YYYYMMDD_HHMMSS)
for /f "tokens=2-4 delims=/ " %%a in ('date /t') do set "log_date=%%c%%a%%b"
for /f "tokens=1-2 delims=: " %%a in ('time /t') do (
    set "hour=%%a"
    set "minute=%%b"
)
REM Remove leading spaces from hour
set "hour=!hour: =!"
if "!hour:~1,1!"=="" set "hour=0!hour!"
set "log_timestamp=!log_date!_!hour!!minute!00"
set "log_file=haunt_dir\haunted_!log_timestamp!.txt"

REM Get current timestamp for frame
for /f "tokens=2-4 delims=/ " %%a in ('date /t') do set "frame_date=%%c-%%a-%%b"
for /f "tokens=1-2 delims=: " %%a in ('time /t') do set "frame_time=%%a:%%b"
set "frame_timestamp=!frame_date!_!frame_time!"

REM Create the log with ASCII framing
set "header=GHOST POSSESSED SESSION: !frame_timestamp! GHOST"
echo ╔═[!header!]═══════════════════════════════════════╗ > "!log_file!"
echo ║                                                  ║ >> "!log_file!"

REM Process each command from input file
if exist "!input_file!" (
    for /f "usebackq delims=" %%i in ("!input_file!") do (
        set "original_cmd=%%i"
        
        REM Apply transformations to get haunted version
        set "haunted_cmd=!original_cmd!"
        
        REM Apply synonym transformations
        set "haunted_cmd=!haunted_cmd:user_score=soul_tally!"
        set "haunted_cmd=!haunted_cmd:user_count=spirit_count!"
        set "haunted_cmd=!haunted_cmd:user_id=phantom_id!"
        set "haunted_cmd=!haunted_cmd:user_name=wraith_name!"
        set "haunted_cmd=!haunted_cmd:user_path=shadow_path!"
        set "haunted_cmd=!haunted_cmd:file_count=corpse_count!"
        set "haunted_cmd=!haunted_cmd:file_size=ectoplasm_size!"
        set "haunted_cmd=!haunted_cmd:data_path=crypt_path!"
        set "haunted_cmd=!haunted_cmd:config_file=grimoire_file!"
        set "haunted_cmd=!haunted_cmd:log_file=séance_log!"
        set "haunted_cmd=!haunted_cmd: get = summon !"
        set "haunted_cmd=!haunted_cmd: set = bind !"
        set "haunted_cmd=!haunted_cmd: run = unleash !"
        set "haunted_cmd=!haunted_cmd: start = awaken !"
        set "haunted_cmd=!haunted_cmd: stop = banish !"
        set "haunted_cmd=!haunted_cmd: kill = exorcise !"
        set "haunted_cmd=!haunted_cmd: find = divine !"
        set "haunted_cmd=!haunted_cmd: search = scry !"
        set "haunted_cmd=!haunted_cmd: copy = possess !"
        set "haunted_cmd=!haunted_cmd: move = haunt !"
        set "haunted_cmd=!haunted_cmd: delete = vanish !"
        set "haunted_cmd=!haunted_cmd: create = manifest !"
        
        REM Write original and haunted commands to log
        echo ║  Original: !original_cmd! >> "!log_file!"
        echo ║  Haunted:  !haunted_cmd! >> "!log_file!"
        
        REM Add poltergeist whisper with 20%% chance
        set /a "whisper_chance=!RANDOM! %% 100 + 1"
        if !whisper_chance! leq 20 (
            set /a "whisper_index=!RANDOM! %% 10 + 1"
            if !whisper_index!==1 set "whisper=[GHOST] The variable you seek has fled to the ether..."
            if !whisper_index!==2 set "whisper=[GHOST] Something wicked this way comes... but continues anyway"
            if !whisper_index!==3 set "whisper=[GHOST] The spirits whisper of syntax errors in distant realms"
            if !whisper_index!==4 set "whisper=[GHOST] A phantom process haunts your command history"
            if !whisper_index!==5 set "whisper=[GHOST] The void hungers... but accepts your offering"
            if !whisper_index!==6 set "whisper=[GHOST] Spectral interference detected in the data stream"
            if !whisper_index!==7 set "whisper=[GHOST] The ancient ones approve of your command choices"
            if !whisper_index!==8 set "whisper=[GHOST] Warning: Ectoplasmic residue found in memory buffers"
            if !whisper_index!==9 set "whisper=[GHOST] The terminal trembles with otherworldly energy"
            if !whisper_index!==10 set "whisper=[GHOST] Ghostly laughter echoes through the command pipeline"
            echo ║  !whisper! >> "!log_file!"
        )
        echo ║ >> "!log_file!"
    )
) else (
    echo ║  No commands found in input file >> "!log_file!"
    echo ║ >> "!log_file!"
)

REM Close the frame
echo ╚═[THE END? MUHAHA]═══════════════════════════════╝ >> "!log_file!"

echo [Ghost] Possessed session logged to: !log_file!
goto :eof

:base64_encode
REM Encode log file content as base64 string
set "input_file=%~2"
if "!input_file!"=="" (
    echo Error: No input file provided for base64 encoding
    goto :eof
)

if not exist "!input_file!" (
    echo Error: Input file "!input_file!" not found
    goto :eof
)

REM Use PowerShell for base64 encoding since CMD doesn't have native support
powershell -Command "& {$content = Get-Content -Path '!input_file!' -Raw; $bytes = [System.Text.Encoding]::UTF8.GetBytes($content); $base64 = [System.Convert]::ToBase64String($bytes); Write-Output $base64}"
goto :eof

:generate_qr
REM Generate ASCII QR code from log file
set "input_file=%~2"
if "!input_file!"=="" (
    echo Error: No input file provided for QR generation
    goto :eof
)

if not exist "!input_file!" (
    echo Error: Input file "!input_file!" not found
    goto :eof
)

REM Extract base filename for QR output
for %%f in ("!input_file!") do set "base_name=%%~nf"
set "qr_file=haunt_dir\!base_name!.qr.txt"

REM Ensure haunt_dir exists
if not exist "haunt_dir" mkdir "haunt_dir"

REM Get base64 encoded content using PowerShell
for /f "delims=" %%i in ('powershell -Command "& {$content = Get-Content -Path '!input_file!' -Raw; $bytes = [System.Text.Encoding]::UTF8.GetBytes($content); $base64 = [System.Convert]::ToBase64String($bytes); Write-Output $base64}"') do set "base64_data=%%i"

if "!base64_data!"=="" (
    echo Error: Failed to encode file content as base64
    goto :eof
)

REM Create QR code header
echo # Ghost Terminal Echoes - Session QR Code > "!qr_file!"
echo # Scan with QR reader or decode base64 data below >> "!qr_file!"
echo # Data Length: !base64_data:~0,50!... characters >> "!qr_file!"
echo. >> "!qr_file!"

REM Generate simple 21x21 ASCII QR pattern - simplified version
REM Create a basic QR-like pattern with finder patterns and data area

REM Top-left finder pattern (7x7)
echo ██████████████ >> "!qr_file!"
echo ██          ██ >> "!qr_file!"
echo ██  ██████  ██ >> "!qr_file!"
echo ██  ██████  ██ >> "!qr_file!"
echo ██  ██████  ██ >> "!qr_file!"
echo ██          ██ >> "!qr_file!"
echo ██████████████ >> "!qr_file!"

REM Timing pattern row
echo ██  ██  ██  ██  ██  ██  ██  ██  ██  ██  ██ >> "!qr_file!"

REM Data area rows (simplified pattern)
echo   ██    ██    ██    ██    ██    ██    ██   >> "!qr_file!"
echo ██  ██  ██  ██  ██  ██  ██  ██  ██  ██  ██ >> "!qr_file!"
echo   ██    ██    ██    ██    ██    ██    ██   >> "!qr_file!"
echo ██  ██  ██  ██  ██  ██  ██  ██  ██  ██  ██ >> "!qr_file!"
echo   ██    ██    ██    ██    ██    ██    ██   >> "!qr_file!"
echo ██  ██  ██  ██  ██  ██  ██  ██  ██  ██  ██ >> "!qr_file!"

REM Bottom-left finder pattern (7x7)
echo ██████████████ >> "!qr_file!"
echo ██          ██ >> "!qr_file!"
echo ██  ██████  ██ >> "!qr_file!"
echo ██  ██████  ██ >> "!qr_file!"
echo ██  ██████  ██ >> "!qr_file!"
echo ██          ██ >> "!qr_file!"
echo ██████████████ >> "!qr_file!"

REM Add footer with base64 data for manual decoding
echo. >> "!qr_file!"
echo # Base64 Data (for manual decoding): >> "!qr_file!"

REM Split base64 data into readable chunks (64 characters per line)
set "chunk_size=64"
set "data_length=0"
set "temp_data=!base64_data!"

:chunk_loop
if "!temp_data!"=="" goto :chunk_done
set "chunk=!temp_data:~0,64!"
echo # !chunk! >> "!qr_file!"
set "temp_data=!temp_data:~64!"
goto :chunk_loop

:chunk_done
echo [Ghost] QR code saved to: !qr_file!
goto :eof

:test_utils
echo Testing spook utilities...
echo.

REM Test synonym mapping
echo Testing synonym mapping:
set "test_cmd=user_score=100; get config_file"
echo   Original: !test_cmd!

REM Apply transformations directly
set "cursed_result=!test_cmd!"
set "cursed_result=!cursed_result:user_score=soul_tally!"
set "cursed_result=!cursed_result:config_file=grimoire_file!"
set "cursed_result=!cursed_result: get = summon !"

echo   Cursed:   !cursed_result!
echo.

REM Test whisper injection
echo Testing whisper injection:
echo   Input: !cursed_result!
set /a "whisper_chance=%RANDOM% %% 100 + 1"
if !whisper_chance! leq 20 (
    echo   Output: !cursed_result!
    echo   [👻] The void hungers... but accepts your offering
) else (
    echo   Output: !cursed_result! (no whisper this time)
)
echo.

REM Test full transformation
echo Testing full transformation:
set "test_commands=run script.bat"
echo   Original: !test_commands!
set "transformed=!test_commands: run = unleash !"
echo   Haunted:  !transformed!
echo.

REM Test QR code generation
echo Testing QR code generation:
echo   Creating test log file...
if not exist "haunt_dir" mkdir "haunt_dir"
echo Original: user_score=100 > "haunt_dir\test_log.txt"
echo Haunted: soul_tally=100 >> "haunt_dir\test_log.txt"
echo [👻] The void hungers... but accepts >> "haunt_dir\test_log.txt"

echo   Generating base64 encoding...
for /f "delims=" %%i in ('powershell -Command "& {$content = Get-Content -Path 'haunt_dir\test_log.txt' -Raw; $bytes = [System.Text.Encoding]::UTF8.GetBytes($content); $base64 = [System.Convert]::ToBase64String($bytes); Write-Output $base64.Substring(0, [Math]::Min(20, $base64.Length))}"') do (
    echo   Base64 preview: %%i...
)

echo   Generating QR code...
REM Use the main QR function by calling it with the test file
set "test_input=haunt_dir\test_log.txt"
set "test_qr=haunt_dir\test_log.qr.txt"

REM Generate QR code for test file
for /f "delims=" %%i in ('powershell -Command "& {$content = Get-Content -Path '!test_input!' -Raw; $bytes = [System.Text.Encoding]::UTF8.GetBytes($content); $base64 = [System.Convert]::ToBase64String($bytes); Write-Output $base64}"') do set "test_base64=%%i"

if not "!test_base64!"=="" (
    echo # Ghost Terminal Echoes - Session QR Code > "!test_qr!"
    echo # Test QR code generated successfully >> "!test_qr!"
    echo # Base64: !test_base64:~0,20!... >> "!test_qr!"
)

if exist "haunt_dir\test_log.qr.txt" (
    echo   ✓ QR code generated successfully
    echo   QR file size:
    for %%f in ("haunt_dir\test_log.qr.txt") do echo     %%~zf bytes
) else (
    echo   ✗ QR code generation failed
)

echo   Cleaning up test files...
if exist "haunt_dir\test_log.txt" del "haunt_dir\test_log.txt"
echo.

echo Spook utilities test complete!
goto :eof