# Ghost Terminal Echoes - Installation Guide

## 🎃 Welcome to the Haunted Terminal Experience

Ghost Terminal Echoes is a spooky command-line tool that reads your command history and applies harmless cosmetic transformations for entertainment purposes.

## 📋 Requirements

- Windows operating system
- Command Prompt (CMD) access
- PowerShell (for enhanced features, optional)

## 🚀 Quick Installation

### Option 1: Direct Usage (Recommended)
1. Download or clone this entire `kiroween` folder to your desired location
2. Open Command Prompt (CMD)
3. Navigate to the kiroween folder: `cd path\to\kiroween`
4. Run the haunting: `haunt.bat -MockMode`

### Option 2: Add to PATH (Advanced)
1. Copy the entire `kiroween` folder to a permanent location (e.g., `C:\Tools\kiroween`)
2. Add the folder to your system PATH environment variable
3. Open a new CMD window anywhere
4. Run: `haunt.bat -MockMode` from any directory

## 🎮 Usage

### Basic Commands

```cmd
# Test with mock data (safe for first run)
haunt.bat -MockMode

# Use your real PowerShell command history
haunt.bat

# Alternative syntax
haunt.bat --mock-mode
```

### What It Does

1. **Reads Command History**: Safely reads your last 30 PowerShell commands
2. **Applies Spooky Transformations**: 
   - Maps variables like `user_score` → `soul_tally`
   - Maps commands like `get` → `summon`, `set` → `bind`
   - Adds atmospheric "poltergeist whispers" (20% chance)
3. **Creates Output Files**:
   - `haunted_TIMESTAMP.txt` - ASCII-framed log of original vs haunted commands
   - `haunted_TIMESTAMP.qr.txt` - QR code for sharing sessions

### Safety Features

- ⏱️ **2-second timeout protection** - Won't hang your system
- 🛡️ **Command filtering** - Dangerous commands are automatically filtered out
- 📁 **Sandbox mode** - All output goes to `haunt_dir` folder
- 🔒 **Permission validation** - Graceful fallback to temp directories if needed
- 🚫 **Path traversal protection** - Prevents access outside project boundaries

## 📂 File Structure

```
kiroween/
├── haunt.bat              # Main executable (CMD version)
├── scripts/
│   ├── ghost_terminal_echo.ps1  # PowerShell version
│   └── ghost_terminal_echo.bat  # CMD version (alternative)
├── utils/
│   ├── spook_utils.ps1    # PowerShell utilities
│   └── spook_utils.bat    # CMD utilities
├── seeds/
│   └── history_mock.txt   # Sample command history for testing
├── haunt_dir/             # Output directory for session files
└── README.md              # Project documentation
```

## 🎯 Example Session

```cmd
C:\> cd kiroween
C:\kiroween> haunt.bat -MockMode

╔═══════════════════════════════════════════════════════════════╗
║                    👻 GHOST TERMINAL ECHOES 👻                ║
║                  Haunting your command history...             ║
╚═══════════════════════════════════════════════════════════════╝

[👻] Step 1: Summoning command history...
[👻] Using mock history from: seeds\history_mock.txt
[👻] Found 4 commands to haunt

[👻] Step 2: Applying exactly 2 random distortions per session...
[👻] Possessed session logged to: haunted_20251106_123456.txt

[👻] Step 3: Generating QR code for session sharing...
[👻] QR code generated: haunted_20251106_123456.qr.txt

╔═══════════════════════════════════════════════════════════════╗
║                      👻 HAUNTING COMPLETE 👻                  ║
║  Session files created in haunt_dir/                         ║
║  The spirits have spoken... MUHAHA! 👻                       ║
╚═══════════════════════════════════════════════════════════════╝
```

## 🔧 Troubleshooting

### Permission Issues
- If you get permission errors, the tool will automatically try using your temp directory
- Make sure you have write access to the folder where you placed kiroween

### No Command History Found
- The tool looks for PowerShell command history at: `%APPDATA%\Microsoft\Windows\PowerShell\PSReadLine\ConsoleHost_history.txt`
- If not found, it will create emergency mock data for demonstration

### Timeout Issues
- The tool has a 2-second timeout for safety
- If operations take too long, it will gracefully terminate with a warning

## 🎃 Consent & Privacy

- **Explicit Consent Required**: This tool only runs when you explicitly execute it
- **Local Processing Only**: All processing happens locally on your machine
- **No Network Access**: No data is sent anywhere - everything stays on your computer
- **Harmless Transformations**: Only cosmetic changes for entertainment
- **Safe Command Filtering**: Dangerous commands are automatically filtered out

## 🚨 Important Notes

- This is purely for entertainment purposes
- No actual commands are executed - only cosmetic transformations are applied
- Your original command history remains unchanged
- All output is saved to local files in the `haunt_dir` folder

## 🎭 Have Fun!

Enjoy your haunted terminal experience! The spirits await your commands... 👻

---

*"The terminal trembles with otherworldly energy..."*