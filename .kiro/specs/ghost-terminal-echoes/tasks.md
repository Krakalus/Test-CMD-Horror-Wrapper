# Implementation Plan

- [x] 1. Set up project structure and core directories





  - Create kiroween directory structure with scripts/, utils/, seeds/, haunt_dir/ folders
  - Create placeholder files for main components
  - _Requirements: 1.4, 6.4_

- [x] 2. Implement command history reading functionality





  - [x] 2.1 Create PowerShell function to read command history


    - Write Get-CommandHistory function that reads last 30 lines from PowerShell history file
    - Handle both real history file and mock mode for testing
    - _Requirements: 1.1, 6.4_
  

  - [x] 2.2 Create mock history data for testing



    - Generate seeds/history_mock.txt with sample commands containing variables to transform
    - Include commands with user_score, get, set, run patterns for testing transformations
    - _Requirements: 6.4_

- [ ] 3. Build text transformation engine





  - [x] 3.1 Implement synonym mapping system


    - Create spook_utils.ps1 with Get-CursedSynonym function
    - Define synonym mappings for variables and commands (user_score→soul_tally, get→summon, etc.)
    - _Requirements: 2.1, 2.2, 2.3_
  
  - [x] 3.2 Implement poltergeist whisper injection


    - Write Add-PoltergeistWhisper function with 20% probability injection
    - Create atmospheric error messages like "[👻] The variable you seek has fled to the ether..."
    - _Requirements: 3.1, 3.2, 3.3_
  
  - [x] 3.3 Create main transformation orchestrator


    - Implement ConvertTo-SpookyCommand function that applies exactly 2 random distortions per session
    - Ensure transformations preserve original command functionality
    - _Requirements: 1.2, 2.4, 3.3_

- [x] 4. Implement session logging with ASCII art




  - [x] 4.1 Create ASCII art framing system


    - Write function to generate bordered logs with ghost emojis and timestamps
    - Implement the specific ASCII border format from design document
    - _Requirements: 4.1, 4.2_
  
  - [x] 4.2 Build session log generator



    - Create New-PossessedLog function that writes to haunt_dir with proper naming convention
    - Include both original and distorted commands in the log output
    - _Requirements: 4.3, 4.4_

- [x] 5. Implement QR code generation





  - [x] 5.1 Create base64 encoding for session logs


    - Write function to encode complete session log as base64 string
    - Ensure encoded data can be decoded back to original log content
    - _Requirements: 5.1, 5.4_
  
  - [x] 5.2 Generate text-based ASCII QR code




    - Implement simple ASCII QR generation from base64 encoded log data
    - Save QR output to haunt_dir with .qr.txt extension
    - _Requirements: 5.2, 5.3_

- [x] 6. Create Windows-compatible entry points





  - [x] 6.1 Build batch file wrapper for CMD compatibility


    - Create haunt.bat that calls PowerShell script with parameter forwarding
    - Ensure proper ExecutionPolicy bypass for the specific script only
    - _Requirements: 6.1, 6.2_
  


  - [ ] 6.2 Implement main PowerShell orchestration script
    - Create ghost_echo.ps1 that coordinates all components (history reading, transformations, logging, QR generation)
    - Add parameter handling for mock mode and other options
    - _Requirements: 6.3, 1.3, 1.5_

- [x] 7. Add error handling and safety measures






  - [x] 7.1 Implement graceful degradation for missing files


    - Handle missing history files, permission issues, and invalid commands
    - Ensure all operations stay within haunt_dir sandbox
    - _Requirements: 1.4, 1.5_
  
  - [x] 7.2 Add performance and timeout protection



    - Implement 2-second execution timeout and resource limits
    - Add input validation for all user parameters
    - _Requirements: 1.3_

- [ ]* 8. Create comprehensive testing suite
  - [ ]* 8.1 Write unit tests for transformation functions
    - Test each synonym mapping and whisper injection functionality
    - Validate QR generation and ASCII framing
    - _Requirements: 2.1, 2.2, 2.3, 3.1, 3.2_
  
  - [ ]* 8.2 Create integration tests for full workflow
    - Test complete haunt session from history reading to file output
    - Verify cross-shell compatibility between CMD and PowerShell
    - _Requirements: 1.1, 1.2, 6.1, 6.2_