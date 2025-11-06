# 👻 Ghost Terminal Echoes

A spooky command-line tool that haunts your terminal history with harmless cosmetic transformations for pure entertainment.

## 🎃 What It Does

Ghost Terminal Echoes reads your PowerShell command history and applies two types of "haunting":

1. **Synonym Mapping**: Transforms variables and commands into spooky equivalents
   - `user_score` → `soul_tally`
   - `get` → `summon`
   - `set` → `bind`
   - `run` → `unleash`

2. **Poltergeist Whispers**: Adds atmospheric messages (20% chance)
   - `[👻] The variable you seek has fled to the ether...`
   - `[👻] Something wicked this way comes... but continues anyway`

## 🚀 Quick Start

### Easy Mode (Recommended)
1. Download/extract the `kiroween` folder
2. Open Command Prompt
3. Navigate to the folder: `cd path\to\kiroween`
4. Run the launcher: `ghost.bat`
5. Choose option 1 (Mock Mode) for your first try

### Direct Mode
```cmd
# Test with safe mock data
haunt.bat -MockMode

# Use your real PowerShell history (harmless)
haunt.bat
```

## 📁 What You Get

After running, check the `haunt_dir` folder for:
- `haunted_TIMESTAMP.txt` - Beautiful ASCII-framed log showing original vs haunted commands
- `haunted_TIMESTAMP.qr.txt` - QR code for sharing your spooky session

## 🛡️ Safety Features

- ⏱️ **2-second timeout** - Never hangs your system
- 🔒 **Command filtering** - Dangerous commands automatically filtered
- 📁 **Sandboxed output** - All files go to safe `haunt_dir` folder
- 🚫 **No modifications** - Your original history is never changed
- 🛡️ **Permission checks** - Graceful fallback if directories aren't writable

## 🎮 Installation Options

### Option 1: Portable (No Installation)
Just run `ghost.bat` from the kiroween folder - works immediately!

### Option 2: System-Wide Installation
Run `deploy.bat` as administrator to:
- Install to Program Files or C:\Tools
- Add to system PATH
- Create desktop and start menu shortcuts
- Use from anywhere: just type `ghost` or `haunt`

## 📋 Requirements

- Windows operating system
- Command Prompt (CMD)
- PowerShell (for enhanced features)

## 🎯 Example Output

```
╔═[👻 POSSESSED SESSION: 2025-11-06_18:43 👻]═══════════════════════════════════╗
║                                                                                ║
║                                                                                ║
║  Original: user_score=100                                                     ║
║  Haunted:  soul_tally=100                                                     ║
║                                                                                ║
║  Original: get user_data                                                      ║
║  Haunted:  summon user_data                                                   ║
║  [👻] The void hungers... but accepts your offering                          ║
║                                                                                ║
║  Original: set config_file=app.json                                          ║
║  Haunted:  bind grimoire_file=app.json                                       ║
║                                                                                ║
╚═[THE END? MUHAHA]═════════════════════════════════════════════════════════════╝
```

## 🔧 File Structure

```
kiroween/
├── ghost.bat              # 🎮 Interactive launcher (START HERE)
├── haunt.bat              # 👻 Main haunting engine
├── deploy.bat             # 📦 System-wide installer
├── INSTALL.md             # 📖 Detailed installation guide
├── README.md              # 📄 This file
├── scripts/               # 🔧 Core scripts
├── utils/                 # 🛠️ Utility functions
├── seeds/                 # 🌱 Mock data for testing
└── haunt_dir/             # 📁 Output directory
```

## 🎭 Philosophy

This tool embodies the principle of **consensual haunting**:
- Only runs when you explicitly execute it
- Only processes data locally on your machine
- Only creates harmless cosmetic transformations
- Only outputs to safe local files

## 🚨 Important Notes

- **Entertainment Only**: This is purely for fun - no actual commands are executed
- **Local Processing**: Everything happens on your computer - no network access
- **Safe Transformations**: Only cosmetic changes for spooky atmosphere
- **Original Preserved**: Your real command history is never modified

## 🎃 Consent & Privacy

By running this tool, you consent to:
- Reading your PowerShell command history for cosmetic transformation
- Creating local output files in the `haunt_dir` folder
- Applying harmless spooky transformations for entertainment

The tool respects your privacy by:
- Processing everything locally
- Never sending data anywhere
- Never modifying your original files
- Filtering out potentially sensitive commands

## 🐛 Troubleshooting

**Permission Issues**: Tool automatically falls back to temp directories
**No History Found**: Creates emergency mock data for demonstration
**Timeout Warnings**: Normal - tool has safety limits to prevent hanging

## 🎊 Have Fun!

Enjoy your haunted terminal experience! The spirits are waiting to transform your commands into something delightfully spooky.

*"The terminal trembles with otherworldly energy..."* 👻

---

**Version**: 1.0  
**Platform**: Windows CMD/PowerShell  
**License**: Entertainment Use  
**Spookiness Level**: Maximum 🎃
