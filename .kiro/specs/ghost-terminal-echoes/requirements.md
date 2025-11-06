# Requirements Document

## Introduction

Ghost Terminal Echoes is a haunted shell wrapper that creates cosmetic distortions of command history for entertainment purposes. The system reads recent command history, applies spooky transformations to variable names and commands, and logs the possessed session with ASCII art framing. All transformations are purely visual - no actual command execution is altered.

## Glossary

- **Ghost_Terminal_System**: The main haunted shell wrapper application
- **Command_History**: The last 30 lines from the user's shell command history
- **Cosmetic_Distortion**: Visual-only text transformations that don't affect command execution
- **Possessed_Session**: A logged session containing distorted commands with spooky theming
- **Poltergeist_Whisper**: Fake error messages injected for atmospheric effect
- **Haunt_Directory**: The sandbox output directory (./haunt_dir/) for all generated files
- **QR_Log**: A text-based QR code representation of the session log

## Requirements

### Requirement 1

**User Story:** As a developer, I want to run a haunted terminal wrapper, so that I can see my recent commands transformed with spooky themes for entertainment.

#### Acceptance Criteria

1. WHEN the user invokes the haunt command, THE Ghost_Terminal_System SHALL read the last 30 lines from Command_History
2. THE Ghost_Terminal_System SHALL apply exactly 2 random Cosmetic_Distortions per session
3. THE Ghost_Terminal_System SHALL complete execution within 2 seconds
4. THE Ghost_Terminal_System SHALL write all output files only to Haunt_Directory
5. THE Ghost_Terminal_System SHALL never alter actual command execution logic

### Requirement 2

**User Story:** As a user, I want variable names to be transformed into spooky synonyms, so that my commands look cursed while remaining functionally unchanged.

#### Acceptance Criteria

1. WHEN the Ghost_Terminal_System processes Command_History, THE Ghost_Terminal_System SHALL replace variable patterns matching "word_(score|count|id|name|path)" with cursed synonyms
2. THE Ghost_Terminal_System SHALL transform "user_score" to "soul_tally" as an example mapping
3. THE Ghost_Terminal_System SHALL transform "get" to "summon", "set" to "bind", "run" to "unleash"
4. THE Ghost_Terminal_System SHALL preserve original command functionality in all transformations

### Requirement 3

**User Story:** As a user, I want fake poltergeist whispers injected as atmospheric errors, so that my terminal session feels haunted without breaking functionality.

#### Acceptance Criteria

1. THE Ghost_Terminal_System SHALL inject Poltergeist_Whispers with 20% probability per command
2. WHEN injecting whispers, THE Ghost_Terminal_System SHALL append non-blocking error messages like "[👻] The variable you seek has fled to the ether..."
3. THE Ghost_Terminal_System SHALL ensure all Poltergeist_Whispers are cosmetic and non-functional
4. THE Ghost_Terminal_System SHALL never interfere with actual command execution

### Requirement 4

**User Story:** As a user, I want my possessed session logged with ASCII art framing, so that I can review the spooky transformation results.

#### Acceptance Criteria

1. THE Ghost_Terminal_System SHALL create a Possessed_Session log in Haunt_Directory
2. THE Ghost_Terminal_System SHALL frame the log with ASCII borders containing timestamp and ghost emojis
3. THE Ghost_Terminal_System SHALL name log files using pattern "haunted_[timestamp].txt"
4. THE Ghost_Terminal_System SHALL include both original and distorted commands in the log

### Requirement 5

**User Story:** As a user, I want a QR code generated from my session log, so that I can share my haunted terminal experience with others.

#### Acceptance Criteria

1. THE Ghost_Terminal_System SHALL encode the complete Possessed_Session log as base64
2. THE Ghost_Terminal_System SHALL generate a text-based ASCII QR_Log from the encoded data
3. THE Ghost_Terminal_System SHALL save the QR_Log to Haunt_Directory with ".qr.txt" extension
4. THE Ghost_Terminal_System SHALL ensure the QR_Log is scannable and decodable to original log content

### Requirement 6

**User Story:** As a Windows user, I want the system to work with CMD and PowerShell, so that I can use it regardless of my preferred shell environment.

#### Acceptance Criteria

1. THE Ghost_Terminal_System SHALL provide a batch file wrapper for CMD compatibility
2. THE Ghost_Terminal_System SHALL use PowerShell internally for advanced text processing
3. THE Ghost_Terminal_System SHALL read PowerShell command history from the standard location
4. WHERE mock mode is enabled, THE Ghost_Terminal_System SHALL use test data from seeds directory