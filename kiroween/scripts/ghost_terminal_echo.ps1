# Ghost Terminal Echo - Main orchestration script
# Reads command history and applies spooky transformations
# Handles both real PowerShell history and mock mode for testing

param(
    [switch]$MockMode,
    [string]$MockFile = "seeds/history_mock.txt",
    [int]$TimeoutSeconds = 2
)

# Input validation
if ($TimeoutSeconds -lt 1 -or $TimeoutSeconds -gt 30) {
    Write-Warning "[👻] Invalid timeout value: $TimeoutSeconds seconds. Using default of 2 seconds."
    $TimeoutSeconds = 2
}

if ($MockFile -and ($MockFile.Contains("..") -or $MockFile.Contains("~") -or [System.IO.Path]::IsPathRooted($MockFile))) {
    Write-Warning "[👻] Invalid mock file path: $MockFile. Using default."
    $MockFile = "seeds/history_mock.txt"
}

# Import spook utilities with graceful degradation
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ProjectRoot = Split-Path -Parent $ScriptDir
$SpookUtilsPath = Join-Path $ProjectRoot "utils\spook_utils.ps1"

# Ensure we stay within haunt_dir sandbox
$HauntDir = Join-Path $ProjectRoot "haunt_dir"
if (-not (Test-Path $HauntDir)) {
    try {
        New-Item -ItemType Directory -Path $HauntDir -Force -ErrorAction Stop | Out-Null
        Write-Host "[👻] Created haunt_dir sandbox: $HauntDir" -ForegroundColor Green
    }
    catch {
        Write-Error "[👻] Failed to create haunt_dir sandbox: $($_.Exception.Message)"
        Write-Host "[👻] The spirits cannot manifest without their sacred directory..." -ForegroundColor Red
        exit 1
    }
}

# Validate haunt_dir is writable
try {
    $TestFile = Join-Path $HauntDir "ghost_test_$(Get-Random).tmp"
    "test" | Out-File -FilePath $TestFile -ErrorAction Stop
    Remove-Item $TestFile -ErrorAction SilentlyContinue
}
catch {
    Write-Error "[👻] Haunt directory is not writable: $HauntDir"
    Write-Host "[👻] The spirits require write permissions to manifest..." -ForegroundColor Red
    exit 1
}

if (Test-Path $SpookUtilsPath) {
    try {
        . $SpookUtilsPath
        Write-Host "[👻] Spook utilities loaded successfully" -ForegroundColor Green
    }
    catch {
        Write-Error "[👻] Failed to load spook utilities: $($_.Exception.Message)"
        Write-Host "[👻] The ancient scripts are corrupted..." -ForegroundColor Red
        exit 1
    }
} else {
    Write-Error "[👻] Spook utilities not found at: $SpookUtilsPath"
    Write-Host "[👻] The grimoire of transformations has vanished..." -ForegroundColor Red
    Write-Host "[👻] Expected location: $SpookUtilsPath" -ForegroundColor Yellow
    exit 1
}

function Invoke-WithTimeout {
    <#
    .SYNOPSIS
    Executes a script block with timeout protection
    .DESCRIPTION
    Runs code with a maximum execution time limit
    .PARAMETER ScriptBlock
    Code to execute
    .PARAMETER TimeoutSeconds
    Maximum execution time in seconds
    #>
    param(
        [scriptblock]$ScriptBlock,
        [int]$TimeoutSeconds = 2
    )
    
    $Job = Start-Job -ScriptBlock $ScriptBlock
    
    try {
        $Result = Wait-Job $Job -Timeout $TimeoutSeconds
        if ($Result) {
            return Receive-Job $Job
        } else {
            Write-Warning "[👻] Operation timed out after $TimeoutSeconds seconds"
            Stop-Job $Job -Force
            return $null
        }
    }
    finally {
        Remove-Job $Job -Force -ErrorAction SilentlyContinue
    }
}

function Test-SystemResources {
    <#
    .SYNOPSIS
    Checks system resources before intensive operations
    .DESCRIPTION
    Validates available memory and CPU before proceeding
    #>
    
    try {
        # Check available memory (require at least 50MB free)
        $MemoryInfo = Get-WmiObject -Class Win32_OperatingSystem -ErrorAction SilentlyContinue
        if ($MemoryInfo) {
            $FreeMemoryMB = [Math]::Round($MemoryInfo.FreePhysicalMemory / 1024, 2)
            if ($FreeMemoryMB -lt 50) {
                Write-Warning "[👻] Low memory: $FreeMemoryMB MB available"
                return $false
            }
        }
        
        # Check CPU usage (basic check)
        $ProcessorInfo = Get-WmiObject -Class Win32_Processor -ErrorAction SilentlyContinue
        if ($ProcessorInfo -and $ProcessorInfo.LoadPercentage -gt 90) {
            Write-Warning "[👻] High CPU usage: $($ProcessorInfo.LoadPercentage)%"
            return $false
        }
        
        return $true
    }
    catch {
        Write-Warning "[👻] Could not check system resources: $($_.Exception.Message)"
        return $true  # Assume OK if we can't check
    }
}

function Test-CommandSafety {
    <#
    .SYNOPSIS
    Validates that commands are safe for cosmetic transformation
    .DESCRIPTION
    Filters out potentially dangerous commands that shouldn't be processed
    .PARAMETER Command
    Command string to validate
    #>
    param(
        [string]$Command
    )
    
    if ([string]::IsNullOrWhiteSpace($Command)) {
        return $false
    }
    
    # Remove leading/trailing whitespace and convert to lowercase for checking
    $CleanCommand = $Command.Trim().ToLower()
    
    # Skip empty lines and comments
    if ($CleanCommand -eq "" -or $CleanCommand.StartsWith("#")) {
        return $false
    }
    
    # Dangerous command patterns to filter out
    $DangerousPatterns = @(
        "rm -rf",
        "del /s",
        "format ",
        "shutdown",
        "restart",
        "reboot",
        "net user",
        "net localgroup",
        "reg delete",
        "reg add",
        "sc delete",
        "sc create",
        "taskkill",
        "wmic",
        "powershell -enc",
        "invoke-expression",
        "iex ",
        "downloadstring",
        "webclient",
        "start-process",
        "invoke-command",
        "enter-pssession",
        "new-pssession"
    )
    
    # Check for dangerous patterns
    foreach ($Pattern in $DangerousPatterns) {
        if ($CleanCommand.Contains($Pattern)) {
            return $false
        }
    }
    
    # Check for suspicious file extensions in commands
    $SuspiciousExtensions = @(".exe", ".bat", ".cmd", ".ps1", ".vbs", ".js", ".jar")
    foreach ($Extension in $SuspiciousExtensions) {
        if ($CleanCommand.Contains($Extension) -and 
            ($CleanCommand.Contains("invoke") -or $CleanCommand.Contains("start") -or $CleanCommand.Contains("call"))) {
            return $false
        }
    }
    
    return $true
}

function Get-CommandHistory {
    <#
    .SYNOPSIS
    Reads the last 30 lines from PowerShell command history or mock file
    .DESCRIPTION
    Retrieves command history from either the real PowerShell history file or a mock file for testing
    .PARAMETER MockMode
    If true, reads from mock file instead of real history
    .PARAMETER MockFile
    Path to mock history file (relative to script directory)
    #>
    param(
        [bool]$UseMockMode = $false,
        [string]$MockFilePath = "seeds/history_mock.txt"
    )
    
    $ScriptDir = Split-Path -Parent $MyInvocation.ScriptName
    $ProjectRoot = Split-Path -Parent $ScriptDir
    
    if ($UseMockMode) {
        $MockPath = Join-Path $ProjectRoot $MockFilePath
        Write-Host "[👻] Using mock history from: $MockPath" -ForegroundColor Cyan
        
        # Validate mock file path stays within project boundaries
        $ResolvedMockPath = Resolve-Path $MockPath -ErrorAction SilentlyContinue
        $ResolvedProjectRoot = Resolve-Path $ProjectRoot -ErrorAction SilentlyContinue
        
        if ($ResolvedMockPath -and $ResolvedProjectRoot -and 
            -not $ResolvedMockPath.Path.StartsWith($ResolvedProjectRoot.Path)) {
            Write-Warning "[👻] Mock file path outside project boundaries: $MockPath"
            Write-Host "[👻] The spirits refuse to venture beyond their domain..." -ForegroundColor Yellow
            return @()
        }
        
        if (Test-Path $MockPath) {
            try {
                $HistoryLines = Get-Content $MockPath -ErrorAction Stop
                if ($HistoryLines -and $HistoryLines.Count -gt 0) {
                    # Filter out potentially dangerous commands
                    $SafeLines = @()
                    foreach ($Line in $HistoryLines) {
                        if (Test-CommandSafety -Command $Line) {
                            $SafeLines += $Line
                        } else {
                            Write-Host "[👻] Filtered unsafe command from history" -ForegroundColor Yellow
                        }
                    }
                    
                    if ($SafeLines.Count -gt 0) {
                        # Return last 30 lines or all lines if fewer than 30
                        $LineCount = [Math]::Min(30, $SafeLines.Count)
                        return $SafeLines[-$LineCount..-1]
                    } else {
                        Write-Warning "[👻] No safe commands found in mock history"
                        return @()
                    }
                } else {
                    Write-Warning "[👻] Mock history file is empty"
                    return @()
                }
            }
            catch {
                Write-Warning "[👻] Failed to read mock history file: $($_.Exception.Message)"
                Write-Host "[👻] The mock spirits are uncooperative..." -ForegroundColor Yellow
                return @()
            }
        } else {
            Write-Warning "[👻] Mock history file not found: $MockPath"
            Write-Host "[👻] Creating emergency mock history for demonstration..." -ForegroundColor Yellow
            
            # Create minimal fallback mock data
            $FallbackCommands = @(
                "user_score=100",
                "get user_data",
                "set config_file=app.json",
                "run backup_script.ps1"
            )
            
            try {
                # Ensure seeds directory exists
                $SeedsDir = Split-Path -Parent $MockPath
                if (-not (Test-Path $SeedsDir)) {
                    New-Item -ItemType Directory -Path $SeedsDir -Force | Out-Null
                }
                
                $FallbackCommands | Out-File -FilePath $MockPath -Encoding UTF8
                Write-Host "[👻] Emergency mock history created at: $MockPath" -ForegroundColor Green
                return $FallbackCommands
            }
            catch {
                Write-Warning "[👻] Failed to create emergency mock history: $($_.Exception.Message)"
                return $FallbackCommands
            }
        }
    } else {
        # Read from real PowerShell history
        $HistoryPath = "$env:APPDATA\Microsoft\Windows\PowerShell\PSReadLine\ConsoleHost_history.txt"
        Write-Host "[👻] Reading real history from: $HistoryPath" -ForegroundColor Cyan
        
        # Validate environment variables exist
        if (-not $env:APPDATA) {
            Write-Warning "[👻] APPDATA environment variable not found"
            Write-Host "[👻] The spirits cannot locate your command history..." -ForegroundColor Yellow
            return @()
        }
        
        if (Test-Path $HistoryPath) {
            try {
                # Check file permissions before reading
                $FileInfo = Get-Item $HistoryPath -ErrorAction Stop
                if ($FileInfo.Length -eq 0) {
                    Write-Warning "[👻] History file exists but is empty"
                    return @()
                }
                
                if ($FileInfo.Length -gt 10MB) {
                    Write-Warning "[👻] History file is very large ($([Math]::Round($FileInfo.Length/1MB, 2)) MB)"
                    Write-Host "[👻] Reading only the last portion to avoid memory issues..." -ForegroundColor Yellow
                }
                
                $HistoryLines = Get-Content $HistoryPath -ErrorAction Stop -Tail 100
                if ($HistoryLines -and $HistoryLines.Count -gt 0) {
                    # Filter out potentially dangerous commands
                    $SafeLines = @()
                    foreach ($Line in $HistoryLines) {
                        if (Test-CommandSafety -Command $Line) {
                            $SafeLines += $Line
                        }
                    }
                    
                    if ($SafeLines.Count -gt 0) {
                        # Return last 30 lines or all lines if fewer than 30
                        $LineCount = [Math]::Min(30, $SafeLines.Count)
                        return $SafeLines[-$LineCount..-1]
                    } else {
                        Write-Warning "[👻] No safe commands found in history"
                        return @()
                    }
                } else {
                    Write-Warning "[👻] History file contains no readable content"
                    return @()
                }
            } catch [System.UnauthorizedAccessException] {
                Write-Warning "[👻] Access denied to history file: $HistoryPath"
                Write-Host "[👻] The spirits lack permission to read your command history..." -ForegroundColor Yellow
                return @()
            } catch [System.IO.IOException] {
                Write-Warning "[👻] IO error reading history file: $($_.Exception.Message)"
                Write-Host "[👻] The history file is locked by another process..." -ForegroundColor Yellow
                return @()
            } catch {
                Write-Warning "[👻] Unexpected error reading history file: $($_.Exception.Message)"
                Write-Host "[👻] The ancient scrolls are corrupted..." -ForegroundColor Yellow
                return @()
            }
        } else {
            Write-Warning "[👻] PowerShell history file not found: $HistoryPath"
            Write-Host "[👻] No command history found. The spirits have nothing to haunt..." -ForegroundColor Yellow
            
            # Check alternative history locations
            $AlternativePaths = @(
                "$env:USERPROFILE\Documents\PowerShell\Microsoft.PowerShell_profile.ps1",
                "$env:USERPROFILE\.config\powershell\Microsoft.PowerShell_profile.ps1"
            )
            
            foreach ($AltPath in $AlternativePaths) {
                if (Test-Path $AltPath) {
                    Write-Host "[👻] Found alternative PowerShell configuration at: $AltPath" -ForegroundColor Cyan
                    break
                }
            }
            
            return @()
        }
    }
}

function New-PossessedLog {
    <#
    .SYNOPSIS
    Creates timestamped log with ASCII framing in haunt_dir
    .DESCRIPTION
    Writes possessed session log with both original and distorted commands
    .PARAMETER OriginalCommands
    Array of original command strings
    .PARAMETER DistortedCommands
    Array of distorted command strings (may include whispers)
    .PARAMETER Timestamp
    Session timestamp for file naming
    #>
    param(
        [string[]]$OriginalCommands,
        [string[][]]$DistortedCommands,
        [string]$Timestamp = (Get-Date -Format "yyyyMMdd_HHmmss")
    )
    
    $ScriptDir = Split-Path -Parent $MyInvocation.ScriptName
    $ProjectRoot = Split-Path -Parent $ScriptDir
    $HauntDir = Join-Path $ProjectRoot "haunt_dir"
    
    # Ensure haunt_dir exists and is writable
    if (-not (Test-Path $HauntDir)) {
        try {
            New-Item -ItemType Directory -Path $HauntDir -Force -ErrorAction Stop | Out-Null
        }
        catch {
            Write-Warning "[👻] Failed to create haunt_dir: $($_.Exception.Message)"
            # Try alternative location in temp directory
            $TempHauntDir = Join-Path $env:TEMP "ghost_terminal_echoes"
            try {
                New-Item -ItemType Directory -Path $TempHauntDir -Force -ErrorAction Stop | Out-Null
                $HauntDir = $TempHauntDir
                Write-Host "[👻] Using temporary haunt directory: $HauntDir" -ForegroundColor Yellow
            }
            catch {
                Write-Error "[👻] Cannot create any output directory. The spirits are trapped!"
                return $null
            }
        }
    }
    
    # Validate directory is writable
    try {
        $TestFile = Join-Path $HauntDir "write_test_$(Get-Random).tmp"
        "test" | Out-File -FilePath $TestFile -ErrorAction Stop
        Remove-Item $TestFile -ErrorAction SilentlyContinue
    }
    catch {
        Write-Warning "[👻] Haunt directory is not writable: $HauntDir"
        # Try alternative location in temp directory
        $TempHauntDir = Join-Path $env:TEMP "ghost_terminal_echoes"
        try {
            if (-not (Test-Path $TempHauntDir)) {
                New-Item -ItemType Directory -Path $TempHauntDir -Force -ErrorAction Stop | Out-Null
            }
            $TestFile = Join-Path $TempHauntDir "write_test_$(Get-Random).tmp"
            "test" | Out-File -FilePath $TestFile -ErrorAction Stop
            Remove-Item $TestFile -ErrorAction SilentlyContinue
            $HauntDir = $TempHauntDir
            Write-Host "[👻] Using temporary haunt directory: $HauntDir" -ForegroundColor Yellow
        }
        catch {
            Write-Error "[👻] No writable directory available. The spirits cannot manifest!"
            return $null
        }
    }
    
    # Build log content
    $LogContent = @()
    
    for ($i = 0; $i -lt $OriginalCommands.Count; $i++) {
        $Original = $OriginalCommands[$i]
        $Distorted = $DistortedCommands[$i]
        
        $LogContent += ""
        $LogContent += "Original: $Original"
        
        # Handle case where distortion returns multiple lines (with whispers)
        if ($Distorted.Count -gt 1) {
            $LogContent += "Haunted:  $($Distorted[0])"
            # Add whisper messages
            for ($j = 1; $j -lt $Distorted.Count; $j++) {
                $LogContent += $Distorted[$j]
            }
        } else {
            $LogContent += "Haunted:  $($Distorted[0])"
        }
    }
    
    # Create ASCII framed log
    $FramedLog = New-ASCIIFrame -Content $LogContent -Timestamp (Get-Date -Format "yyyy-MM-dd_HH:mm")
    
    # Write to file
    $LogFileName = "haunted_$Timestamp.txt"
    $LogFilePath = Join-Path $HauntDir $LogFileName
    
    try {
        # Validate filename is safe
        if ($LogFileName -match '[<>:"/\\|?*]') {
            $SafeTimestamp = $Timestamp -replace '[<>:"/\\|?*]', '_'
            $LogFileName = "haunted_$SafeTimestamp.txt"
            $LogFilePath = Join-Path $HauntDir $LogFileName
            Write-Host "[👻] Sanitized filename for safety: $LogFileName" -ForegroundColor Yellow
        }
        
        # Check available disk space (require at least 1MB free)
        $Drive = Split-Path -Qualifier $HauntDir
        if ($Drive) {
            $DriveInfo = Get-WmiObject -Class Win32_LogicalDisk -Filter "DeviceID='$Drive'" -ErrorAction SilentlyContinue
            if ($DriveInfo -and $DriveInfo.FreeSpace -lt 1MB) {
                Write-Warning "[👻] Low disk space on $Drive. Available: $([Math]::Round($DriveInfo.FreeSpace/1MB, 2)) MB"
            }
        }
        
        $FramedLog | Out-File -FilePath $LogFilePath -Encoding UTF8 -ErrorAction Stop
        
        # Verify file was created successfully
        if (Test-Path $LogFilePath) {
            $FileSize = (Get-Item $LogFilePath).Length
            Write-Host "[👻] Possessed session logged to: $LogFileName ($FileSize bytes)" -ForegroundColor Green
            return $LogFilePath
        } else {
            Write-Warning "[👻] Log file was not created successfully"
            return $null
        }
    }
    catch [System.UnauthorizedAccessException] {
        Write-Warning "[👻] Access denied writing to: $LogFilePath"
        Write-Host "[👻] The spirits lack permission to write their manifestation..." -ForegroundColor Yellow
        return $null
    }
    catch [System.IO.DirectoryNotFoundException] {
        Write-Warning "[👻] Directory not found: $HauntDir"
        Write-Host "[👻] The spirit realm has vanished..." -ForegroundColor Yellow
        return $null
    }
    catch [System.IO.IOException] {
        Write-Warning "[👻] IO error writing log file: $($_.Exception.Message)"
        Write-Host "[👻] The ethereal ink refuses to flow..." -ForegroundColor Yellow
        return $null
    }
    catch {
        Write-Warning "[👻] Unexpected error writing log file: $($_.Exception.Message)"
        Write-Host "[👻] The ancient scribes have abandoned their posts..." -ForegroundColor Yellow
        return $null
    }
}

function Invoke-HauntSession {
    <#
    .SYNOPSIS
    Orchestrates the complete haunting process with timeout protection
    .DESCRIPTION
    Coordinates history reading, transformations, logging, and QR generation with performance monitoring
    .PARAMETER UseMockMode
    Whether to use mock history data
    .PARAMETER MockFilePath
    Path to mock history file
    .PARAMETER TimeoutSeconds
    Maximum execution time in seconds
    #>
    param(
        [bool]$UseMockMode = $false,
        [string]$MockFilePath = "seeds/history_mock.txt",
        [int]$TimeoutSeconds = 2
    )
    
    $SessionStartTime = Get-Date
    $SessionTimestamp = Get-Date -Format "yyyyMMdd_HHmmss"
    
    # Check system resources before starting
    if (-not (Test-SystemResources)) {
        Write-Host "[👻] System resources are low. The spirits may be sluggish..." -ForegroundColor Yellow
    }
    
    Write-Host "╔═══════════════════════════════════════════════════════════════╗" -ForegroundColor Magenta
    Write-Host "║                    👻 GHOST TERMINAL ECHOES 👻                ║" -ForegroundColor Magenta
    Write-Host "║                  Haunting your command history...             ║" -ForegroundColor Magenta
    Write-Host "╚═══════════════════════════════════════════════════════════════╝" -ForegroundColor Magenta
    Write-Host ""
    
    # Step 1: Read command history with timeout protection
    Write-Host "[👻] Step 1: Summoning command history..." -ForegroundColor Cyan
    
    $HistoryScriptBlock = {
        param($UseMockMode, $MockFilePath)
        Get-CommandHistory -UseMockMode $UseMockMode -MockFilePath $MockFilePath
    }
    
    $History = Invoke-WithTimeout -ScriptBlock { 
        Get-CommandHistory -UseMockMode $UseMockMode -MockFilePath $MockFilePath 
    } -TimeoutSeconds ([Math]::Min($TimeoutSeconds, 1))
    
    if (-not $History) {
        Write-Host "[👻] History reading timed out or failed. The spirits are unresponsive..." -ForegroundColor Red
        return
    }
    
    if ($History.Count -eq 0) {
        Write-Host "[👻] No commands found in history. The spirits are silent..." -ForegroundColor Yellow
        return
    }
    
    # Limit number of commands to process for performance
    $MaxCommands = 30
    if ($History.Count -gt $MaxCommands) {
        Write-Host "[👻] Limiting to $MaxCommands commands for performance" -ForegroundColor Yellow
        $History = $History[0..($MaxCommands-1)]
    }
    
    Write-Host "[👻] Found $($History.Count) commands to haunt" -ForegroundColor Green
    
    # Check elapsed time
    $ElapsedSeconds = ((Get-Date) - $SessionStartTime).TotalSeconds
    if ($ElapsedSeconds -gt ($TimeoutSeconds * 0.5)) {
        Write-Warning "[👻] Already used $([Math]::Round($ElapsedSeconds, 1))s of $TimeoutSeconds s timeout"
    }
    
    # Step 2: Apply spooky transformations with timeout protection
    Write-Host "`n[👻] Step 2: Applying exactly 2 random distortions per session..." -ForegroundColor Cyan
    $DistortedCommands = @()
    
    $TransformationScriptBlock = {
        param($History)
        $Results = @()
        foreach ($Command in $History) {
            $SpookyResult = ConvertTo-SpookyCommand -InputText $Command
            $Results += ,$SpookyResult
        }
        return $Results
    }
    
    $RemainingTime = $TimeoutSeconds - ((Get-Date) - $SessionStartTime).TotalSeconds
    if ($RemainingTime -le 0) {
        Write-Warning "[👻] Timeout exceeded during history processing"
        return
    }
    
    $DistortedCommands = Invoke-WithTimeout -ScriptBlock { 
        $Results = @()
        foreach ($Command in $History) {
            $SpookyResult = ConvertTo-SpookyCommand -InputText $Command
            $Results += ,$SpookyResult
        }
        return $Results
    } -TimeoutSeconds ([Math]::Max(1, [Math]::Floor($RemainingTime)))
    
    if (-not $DistortedCommands) {
        Write-Host "[👻] Transformation timed out. Using original commands..." -ForegroundColor Yellow
        $DistortedCommands = @()
        foreach ($Command in $History) {
            $DistortedCommands += ,@($Command)
        }
    }
    
    # Step 3: Create possessed session log with timeout protection
    Write-Host "`n[👻] Step 3: Creating possessed session log..." -ForegroundColor Cyan
    
    $RemainingTime = $TimeoutSeconds - ((Get-Date) - $SessionStartTime).TotalSeconds
    if ($RemainingTime -le 0) {
        Write-Warning "[👻] Timeout exceeded during transformation"
        return
    }
    
    $LogFilePath = Invoke-WithTimeout -ScriptBlock {
        New-PossessedLog -OriginalCommands $History -DistortedCommands $DistortedCommands -Timestamp $SessionTimestamp
    } -TimeoutSeconds ([Math]::Max(1, [Math]::Floor($RemainingTime)))
    
    if (-not $LogFilePath) {
        Write-Host "[👻] Failed to create session log or timed out. The spirits are displeased..." -ForegroundColor Red
        return
    }
    
    # Step 4: Generate QR code with timeout protection
    Write-Host "`n[👻] Step 4: Generating QR code for session sharing..." -ForegroundColor Cyan
    
    $RemainingTime = $TimeoutSeconds - ((Get-Date) - $SessionStartTime).TotalSeconds
    if ($RemainingTime -le 0.5) {
        Write-Warning "[👻] Insufficient time remaining for QR generation. Skipping..."
    } else {
        # Read the log file content for QR generation
        $LogContent = Get-Content $LogFilePath -ErrorAction SilentlyContinue
        if ($LogContent) {
            $QRSuccess = Invoke-WithTimeout -ScriptBlock {
                $Base64Data = ConvertTo-Base64Log -LogContent $LogContent
                
                $ScriptDir = Split-Path -Parent $MyInvocation.ScriptName
                $ProjectRoot = Split-Path -Parent $ScriptDir
                $HauntDir = Join-Path $ProjectRoot "haunt_dir"
                $QRFileName = "haunted_$SessionTimestamp.qr.txt"
                $QRFilePath = Join-Path $HauntDir $QRFileName
                
                return New-ASCIIQRCode -Base64Data $Base64Data -OutputPath $QRFilePath
            } -TimeoutSeconds ([Math]::Max(0.5, [Math]::Floor($RemainingTime)))
            
            if ($QRSuccess) {
                Write-Host "[👻] QR code generated: haunted_$SessionTimestamp.qr.txt" -ForegroundColor Green
            } else {
                Write-Host "[👻] QR code generation failed or timed out. The ectoplasm is unstable..." -ForegroundColor Yellow
            }
        }
    }
    
    # Step 5: Display summary with performance metrics
    $TotalElapsedTime = ((Get-Date) - $SessionStartTime).TotalSeconds
    
    Write-Host "`n╔═══════════════════════════════════════════════════════════════╗" -ForegroundColor Magenta
    Write-Host "║                      👻 HAUNTING COMPLETE 👻                  ║" -ForegroundColor Magenta
    Write-Host "║                                                               ║" -ForegroundColor Magenta
    Write-Host "║  Session files created in haunt_dir/:                        ║" -ForegroundColor Magenta
    Write-Host "║  • haunted_$SessionTimestamp.txt (possessed log)      ║" -ForegroundColor Magenta
    Write-Host "║  • haunted_$SessionTimestamp.qr.txt (QR code)         ║" -ForegroundColor Magenta
    Write-Host "║                                                               ║" -ForegroundColor Magenta
    Write-Host "║  Execution time: $([Math]::Round($TotalElapsedTime, 2))s / $TimeoutSeconds s timeout                    ║" -ForegroundColor Magenta
    Write-Host "║  Commands processed: $($History.Count)                                ║" -ForegroundColor Magenta
    Write-Host "║                                                               ║" -ForegroundColor Magenta
    Write-Host "║  The spirits have spoken... MUHAHA! 👻                       ║" -ForegroundColor Magenta
    Write-Host "╚═══════════════════════════════════════════════════════════════╝" -ForegroundColor Magenta
    
    # Performance warning if we're close to timeout
    if ($TotalElapsedTime -gt ($TimeoutSeconds * 0.8)) {
        Write-Host "`n[👻] Performance warning: Execution took $([Math]::Round($TotalElapsedTime, 2))s of $TimeoutSeconds s limit" -ForegroundColor Yellow
    }
}

# Main execution logic with timeout protection
if ($MyInvocation.InvocationName -ne '.') {
    $MainStartTime = Get-Date
    
    try {
        # Start the haunting session with timeout
        Invoke-HauntSession -UseMockMode $MockMode.IsPresent -MockFilePath $MockFile -TimeoutSeconds $TimeoutSeconds
    }
    catch {
        Write-Error "[👻] Unexpected error during haunting session: $($_.Exception.Message)"
        Write-Host "[👻] The spirits have encountered a disturbance in the ethereal plane..." -ForegroundColor Red
    }
    finally {
        $MainElapsedTime = ((Get-Date) - $MainStartTime).TotalSeconds
        if ($MainElapsedTime -gt $TimeoutSeconds) {
            Write-Warning "[👻] Total execution exceeded timeout: $([Math]::Round($MainElapsedTime, 2))s"
        }
    }
}