# Design Document

## Overview

Ghost Terminal Echoes is implemented as a hybrid Windows solution using a batch file wrapper that calls PowerShell scripts internally. The architecture prioritizes simplicity, safety, and Windows compatibility while delivering the core haunted terminal experience through cosmetic text transformations.

## Architecture

```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   haunt.bat     │───▶│ ghost_echo.ps1   │───▶│  ./haunt_dir/   │
│ (CMD Interface) │    │ (Core Logic)     │    │ (Output Files)  │
└─────────────────┘    └──────────────────┘    └─────────────────┘
                              │
                              ▼
                       ┌──────────────────┐
                       │ spook_utils.ps1  │
                       │ (Transformations)│
                       └──────────────────┘
```

### Component Responsibilities

- **haunt.bat**: Entry point, CMD compatibility, parameter passing
- **ghost_echo.ps1**: Main orchestration, history reading, session logging
- **spook_utils.ps1**: Text transformations, QR generation, ASCII art
- **haunt_dir/**: Sandboxed output directory for all generated files

## Components and Interfaces

### 1. Entry Point (haunt.bat)
```batch
@echo off
REM Provides CMD compatibility and parameter forwarding
powershell -ExecutionPolicy Bypass -File "%~dp0scripts\ghost_echo.ps1" %*
```

### 2. Core Engine (ghost_echo.ps1)
**Primary Functions:**
- `Get-CommandHistory`: Reads last 30 lines from PowerShell history or mock file
- `Invoke-HauntSession`: Orchestrates the complete haunting process
- `New-PossessedLog`: Creates timestamped log with ASCII framing

**Key Variables:**
- `$HistorySource`: Path to command history (real or mock)
- `$SessionTimestamp`: Unique identifier for current session
- `$HauntDir`: Output directory path (./haunt_dir/)

### 3. Transformation Engine (spook_utils.ps1)
**Transformation Functions:**
- `Get-CursedSynonym`: Maps variables to spooky equivalents
- `Add-PoltergeistWhisper`: Injects atmospheric fake errors
- `ConvertTo-SpookyCommand`: Applies all cosmetic distortions

**Synonym Mappings:**
```powershell
$SynonymMap = @{
    'user_score' = 'soul_tally'
    'user_count' = 'spirit_count'
    'get' = 'summon'
    'set' = 'bind'
    'run' = 'unleash'
}
```

### 4. QR Generator
**Simple Text-Based QR:**
- Base64 encode session log
- Generate minimal ASCII QR pattern (21x21 grid)
- Output to .qr.txt file for manual scanning

## Data Models

### Session Log Structure
```
╔═[👻 POSSESSED SESSION: 2025-11-06_17:04 👻]═╗
║                                            ║
║  Original: user_score=10                   ║
║  Haunted:  soul_tally=10                   ║
║  [👻] The void hungers... but accepts      ║
║                                            ║
╚═[THE END? MUHAHA]═════════════════════════╝
```

### File Naming Convention
- Session logs: `haunted_[timestamp].txt`
- QR codes: `haunted_[timestamp].qr.txt`
- Timestamp format: `YYYYMMDD_HHMMSS`

## Error Handling

### Graceful Degradation
- **Missing history file**: Use empty session with warning
- **Permission issues**: Log to temp directory with notification
- **PowerShell execution policy**: Bypass only for our specific script
- **Invalid commands**: Skip transformation, log original

### Safety Measures
- All file operations contained to `./haunt_dir/`
- No command execution, only text processing
- Timeout protection (2-second maximum runtime)
- Input validation for all user parameters

## Testing Strategy

### Mock Mode Implementation
- `--mock-mode` parameter uses `seeds/history_mock.txt`
- Deterministic random seed for reproducible results
- Sample test commands covering all transformation types

### Validation Points
1. **History Reading**: Verify correct file access and line counting
2. **Transformations**: Test each synonym mapping and whisper injection
3. **File Output**: Confirm proper ASCII framing and file creation
4. **QR Generation**: Validate base64 encoding and QR structure
5. **Cross-Shell**: Test batch wrapper from CMD and direct PowerShell execution

### Performance Requirements
- Complete execution under 2 seconds
- Memory usage under 50MB
- No persistent processes or background tasks

## Implementation Notes

### Windows-Specific Adaptations
- PowerShell history location: `$env:APPDATA\Microsoft\Windows\PowerShell\PSReadLine\ConsoleHost_history.txt`
- Use `Get-Random` instead of `$RANDOM`
- PowerShell regex instead of sed/awk
- Native file operations instead of Unix utilities

### Security Considerations
- ExecutionPolicy bypass limited to our script only
- No network operations or external dependencies
- All transformations are read-only text processing
- Sandbox directory prevents system file modification