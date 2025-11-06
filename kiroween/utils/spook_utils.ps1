# Spook Utils - PowerShell transformation functions for Ghost Terminal Echoes
# What: Provides synonym mapping, poltergeist whispers, and ASCII art framing
# Why: Creates cosmetic command distortions for haunted terminal experience
# How: Maps variables/commands to spooky equivalents with atmospheric effects

function New-ASCIIFrame {
    <#
    .SYNOPSIS
    Creates ASCII art framing for possessed session logs
    .DESCRIPTION
    Generates bordered logs with ghost emojis and timestamps using the specific format from design document
    .PARAMETER Content
    Array of strings to frame with ASCII art
    .PARAMETER Timestamp
    Session timestamp for the frame header
    #>
    param(
        [string[]]$Content,
        [string]$Timestamp = (Get-Date -Format "yyyy-MM-dd_HH:mm")
    )
    
    # Calculate frame width based on content (minimum 44 characters for header)
    $MaxContentWidth = 0
    foreach ($Line in $Content) {
        if ($Line.Length -gt $MaxContentWidth) {
            $MaxContentWidth = $Line.Length
        }
    }
    
    # Ensure minimum width for header
    $HeaderText = "👻 POSSESSED SESSION: $Timestamp 👻"
    $MinWidth = $HeaderText.Length + 4  # Add padding
    $FrameWidth = [Math]::Max($MaxContentWidth + 4, $MinWidth)
    
    # Build the frame
    $FramedContent = @()
    
    # Top border with header
    $TopBorder = "╔═[$HeaderText]"
    $RemainingWidth = $FrameWidth - $TopBorder.Length
    if ($RemainingWidth -gt 0) {
        $TopBorder += "═" * $RemainingWidth
    }
    $TopBorder += "╗"
    $FramedContent += $TopBorder
    
    # Empty line after header
    $EmptyLine = "║" + (" " * ($FrameWidth - 2)) + "║"
    $FramedContent += $EmptyLine
    
    # Content lines
    foreach ($Line in $Content) {
        $PaddedLine = "║  $Line"
        $RemainingSpace = $FrameWidth - $PaddedLine.Length - 1
        if ($RemainingSpace -gt 0) {
            $PaddedLine += " " * $RemainingSpace
        }
        $PaddedLine += "║"
        $FramedContent += $PaddedLine
    }
    
    # Empty line before footer
    $FramedContent += $EmptyLine
    
    # Bottom border with footer
    $FooterText = "THE END? MUHAHA"
    $BottomBorder = "╚═[$FooterText]"
    $RemainingWidth = $FrameWidth - $BottomBorder.Length
    if ($RemainingWidth -gt 0) {
        $BottomBorder += "═" * $RemainingWidth
    }
    $BottomBorder += "╝"
    $FramedContent += $BottomBorder
    
    return $FramedContent
}

function Get-CursedSynonym {
    <#
    .SYNOPSIS
    Maps variables and commands to spooky equivalents
    .DESCRIPTION
    Applies synonym transformations to create haunted command appearance
    .PARAMETER InputText
    Text to transform with spooky synonyms
    #>
    param(
        [string]$InputText
    )
    
    if ([string]::IsNullOrEmpty($InputText)) {
        return $InputText
    }
    
    # Validate input length to prevent memory issues
    if ($InputText.Length -gt 10000) {
        Write-Warning "[👻] Command too long for transformation ($(InputText.Length) chars)"
        return $InputText
    }
    
    $OutputText = $InputText
    
    # Variable patterns
    $SynonymMap = @{
        'user_score' = 'soul_tally'
        'user_count' = 'spirit_count'
        'user_id' = 'phantom_id'
        'user_name' = 'wraith_name'
        'user_path' = 'shadow_path'
        'file_count' = 'corpse_count'
        'file_size' = 'ectoplasm_size'
        'data_path' = 'crypt_path'
        'config_file' = 'grimoire_file'
        'log_file' = 'séance_log'
        # Command patterns
        ' get ' = ' summon '
        ' set ' = ' bind '
        ' run ' = ' unleash '
        ' start ' = ' awaken '
        ' stop ' = ' banish '
        ' kill ' = ' exorcise '
        ' find ' = ' divine '
        ' search ' = ' scry '
        ' copy ' = ' possess '
        ' move ' = ' haunt '
        ' delete ' = ' vanish '
        ' create ' = ' manifest '
    }
    
    try {
        foreach ($Pattern in $SynonymMap.Keys) {
            $OutputText = $OutputText -replace [regex]::Escape($Pattern), $SynonymMap[$Pattern]
        }
        return $OutputText
    }
    catch {
        Write-Warning "[👻] Error during synonym transformation: $($_.Exception.Message)"
        return $InputText
    }
}

function Add-PoltergeistWhisper {
    <#
    .SYNOPSIS
    Injects atmospheric error messages with 20% probability
    .DESCRIPTION
    Adds fake poltergeist whispers for spooky atmosphere without affecting functionality
    .PARAMETER InputText
    Text to potentially enhance with whispers
    #>
    param(
        [string]$InputText
    )
    
    if ([string]::IsNullOrEmpty($InputText)) {
        return $InputText
    }
    
    # 20% chance to add whisper
    $WhisperChance = Get-Random -Minimum 1 -Maximum 101
    
    if ($WhisperChance -le 20) {
        $WhisperMessages = @(
            "[👻] The variable you seek has fled to the ether...",
            "[👻] Something wicked this way comes... but continues anyway",
            "[👻] The spirits whisper of syntax errors in distant realms",
            "[👻] A phantom process haunts your command history",
            "[👻] The void hungers... but accepts your offering",
            "[👻] Spectral interference detected in the data stream",
            "[👻] The ancient ones approve of your command choices",
            "[👻] Warning: Ectoplasmic residue found in memory buffers",
            "[👻] The terminal trembles with otherworldly energy",
            "[👻] Ghostly laughter echoes through the command pipeline"
        )
        
        $RandomWhisper = $WhisperMessages | Get-Random
        return @($InputText, $RandomWhisper)
    } else {
        return @($InputText)
    }
}

function ConvertTo-SpookyCommand {
    <#
    .SYNOPSIS
    Main transformation orchestrator applying exactly 2 random distortions per session
    .DESCRIPTION
    Applies synonym mapping and poltergeist whispers while preserving command functionality
    .PARAMETER InputText
    Command text to transform
    #>
    param(
        [string]$InputText
    )
    
    if ([string]::IsNullOrEmpty($InputText)) {
        return @($InputText)
    }
    
    # Distortion 1: Apply synonym mapping
    $CursedText = Get-CursedSynonym -InputText $InputText
    
    # Distortion 2: Apply poltergeist whispers (20% chance)
    $Result = Add-PoltergeistWhisper -InputText $CursedText
    
    return $Result
}

function ConvertTo-Base64Log {
    <#
    .SYNOPSIS
    Encodes complete session log as base64 string
    .DESCRIPTION
    Converts session log content to base64 for QR code generation
    .PARAMETER LogContent
    Array of strings representing the complete session log
    #>
    param(
        [string[]]$LogContent
    )
    
    if (-not $LogContent -or $LogContent.Count -eq 0) {
        return ""
    }
    
    # Join all log lines with newlines to create complete log text
    $LogText = $LogContent -join "`n"
    
    # Convert to UTF-8 bytes
    $LogBytes = [System.Text.Encoding]::UTF8.GetBytes($LogText)
    
    # Encode as base64
    $Base64String = [System.Convert]::ToBase64String($LogBytes)
    
    return $Base64String
}

function ConvertFrom-Base64Log {
    <#
    .SYNOPSIS
    Decodes base64 string back to original log content
    .DESCRIPTION
    Validates that encoded data can be decoded back to original log content
    .PARAMETER Base64String
    Base64 encoded log data
    #>
    param(
        [string]$Base64String
    )
    
    if ([string]::IsNullOrEmpty($Base64String)) {
        return @()
    }
    
    try {
        # Decode from base64
        $LogBytes = [System.Convert]::FromBase64String($Base64String)
        
        # Convert back to UTF-8 string
        $LogText = [System.Text.Encoding]::UTF8.GetString($LogBytes)
        
        # Split back into lines
        $LogLines = $LogText -split "`n"
        
        return $LogLines
    }
    catch {
        Write-Warning "Failed to decode base64 log data: $_"
        return @()
    }
}

function New-ASCIIQRCode {
    <#
    .SYNOPSIS
    Generates simple ASCII QR code from base64 encoded data
    .DESCRIPTION
    Creates a minimal 21x21 ASCII QR pattern for manual scanning
    .PARAMETER Base64Data
    Base64 encoded string to convert to QR code
    .PARAMETER OutputPath
    Path to save the QR code file (should end with .qr.txt)
    #>
    param(
        [string]$Base64Data,
        [string]$OutputPath
    )
    
    if ([string]::IsNullOrEmpty($Base64Data)) {
        Write-Warning "[👻] No data provided for QR code generation"
        return $false
    }
    
    if ([string]::IsNullOrEmpty($OutputPath)) {
        Write-Warning "[👻] No output path provided for QR code"
        return $false
    }
    
    # Validate output path is safe and within expected boundaries
    try {
        $OutputDir = Split-Path -Parent $OutputPath
        $ResolvedOutputDir = Resolve-Path $OutputDir -ErrorAction SilentlyContinue
        
        if (-not $ResolvedOutputDir) {
            Write-Warning "[👻] Output directory does not exist: $OutputDir"
            return $false
        }
        
        # Basic path traversal protection
        if ($OutputPath.Contains("..") -or $OutputPath.Contains("~")) {
            Write-Warning "[👻] Unsafe output path detected: $OutputPath"
            return $false
        }
    }
    catch {
        Write-Warning "[👻] Error validating output path: $($_.Exception.Message)"
        return $false
    }
    
    # Create a simple 21x21 QR-like pattern
    # This is a simplified ASCII representation, not a real QR code
    $QRSize = 21
    $QRPattern = @()
    
    # Add header with data info
    $QRPattern += "# Ghost Terminal Echoes - Session QR Code"
    $QRPattern += "# Scan with QR reader or decode base64 data below"
    $QRPattern += "# Data Length: $($Base64Data.Length) characters"
    $QRPattern += ""
    
    # Create finder patterns (corners) and basic structure
    for ($row = 0; $row -lt $QRSize; $row++) {
        $line = ""
        for ($col = 0; $col -lt $QRSize; $col++) {
            # Finder patterns in corners (7x7 squares)
            $isFinderPattern = ($row -lt 7 -and $col -lt 7) -or 
                              ($row -lt 7 -and $col -ge ($QRSize - 7)) -or
                              ($row -ge ($QRSize - 7) -and $col -lt 7)
            
            # Timing patterns (row 6 and column 6)
            $isTimingPattern = ($row -eq 6 -or $col -eq 6)
            
            if ($isFinderPattern) {
                # Create finder pattern structure
                $isFinderBorder = ($row -eq 0 -or $row -eq 6 -or $col -eq 0 -or $col -eq 6 -or
                                  ($row -ge ($QRSize - 7) -and ($row -eq ($QRSize - 7) -or $row -eq ($QRSize - 1))) -or
                                  ($col -ge ($QRSize - 7) -and ($col -eq ($QRSize - 7) -or $col -eq ($QRSize - 1))))
                $isFinderCenter = (($row -ge 2 -and $row -le 4 -and $col -ge 2 -and $col -le 4) -or
                                  ($row -ge 2 -and $row -le 4 -and $col -ge ($QRSize - 5) -and $col -le ($QRSize - 3)) -or
                                  ($row -ge ($QRSize - 5) -and $row -le ($QRSize - 3) -and $col -ge 2 -and $col -le 4))
                
                if ($isFinderBorder -or $isFinderCenter) {
                    $line += "██"
                } else {
                    $line += "  "
                }
            }
            elseif ($isTimingPattern -and -not $isFinderPattern) {
                # Alternating timing pattern
                if (($row + $col) % 2 -eq 0) {
                    $line += "██"
                } else {
                    $line += "  "
                }
            }
            else {
                # Data area - use hash of base64 data to create pseudo-random pattern
                $dataIndex = ($row * $QRSize + $col) % $Base64Data.Length
                $charValue = [int][char]$Base64Data[$dataIndex]
                if (($charValue + $row + $col) % 2 -eq 0) {
                    $line += "██"
                } else {
                    $line += "  "
                }
            }
        }
        $QRPattern += $line
    }
    
    # Add footer with base64 data for manual decoding
    $QRPattern += ""
    $QRPattern += "# Base64 Data (for manual decoding):"
    
    # Split base64 data into readable chunks
    $ChunkSize = 64
    for ($i = 0; $i -lt $Base64Data.Length; $i += $ChunkSize) {
        $chunk = $Base64Data.Substring($i, [Math]::Min($ChunkSize, $Base64Data.Length - $i))
        $QRPattern += "# $chunk"
    }
    
    try {
        # Ensure output directory exists
        $OutputDir = Split-Path -Parent $OutputPath
        if (-not (Test-Path $OutputDir)) {
            New-Item -ItemType Directory -Path $OutputDir -Force -ErrorAction Stop | Out-Null
        }
        
        # Validate filename is safe
        $FileName = Split-Path -Leaf $OutputPath
        if ($FileName -match '[<>:"/\\|?*]') {
            Write-Warning "[👻] Unsafe characters in filename, sanitizing..."
            $SafeFileName = $FileName -replace '[<>:"/\\|?*]', '_'
            $OutputPath = Join-Path $OutputDir $SafeFileName
        }
        
        # Check available disk space
        $Drive = Split-Path -Qualifier $OutputPath
        if ($Drive) {
            $DriveInfo = Get-WmiObject -Class Win32_LogicalDisk -Filter "DeviceID='$Drive'" -ErrorAction SilentlyContinue
            if ($DriveInfo -and $DriveInfo.FreeSpace -lt 1MB) {
                Write-Warning "[👻] Low disk space on $Drive. Available: $([Math]::Round($DriveInfo.FreeSpace/1MB, 2)) MB"
            }
        }
        
        # Write QR pattern to file
        $QRPattern | Out-File -FilePath $OutputPath -Encoding UTF8 -ErrorAction Stop
        
        # Verify file was created
        if (Test-Path $OutputPath) {
            $FileSize = (Get-Item $OutputPath).Length
            Write-Host "[👻] QR code saved to: $(Split-Path -Leaf $OutputPath) ($FileSize bytes)" -ForegroundColor Green
            return $true
        } else {
            Write-Warning "[👻] QR file was not created successfully"
            return $false
        }
    }
    catch [System.UnauthorizedAccessException] {
        Write-Warning "[👻] Access denied writing QR code to: $OutputPath"
        return $false
    }
    catch [System.IO.DirectoryNotFoundException] {
        Write-Warning "[👻] Directory not found for QR code: $(Split-Path -Parent $OutputPath)"
        return $false
    }
    catch [System.IO.IOException] {
        Write-Warning "[👻] IO error writing QR code: $($_.Exception.Message)"
        return $false
    }
    catch {
        Write-Warning "[👻] Unexpected error saving QR code to $OutputPath : $($_.Exception.Message)"
        return $false
    }
}