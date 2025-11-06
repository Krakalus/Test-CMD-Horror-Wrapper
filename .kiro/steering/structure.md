# Project Structure & Organization

## Directory Layout
```
kiroween/
├── .kiro/
│   └── steering/          # AI behavior guidelines
├── haunt_dir/            # Sandbox output directory
├── scripts/              # Main haunt scripts
├── utils/                # Shared utilities (max 50 lines)
├── seeds/                # Mock data files
└── README.md            # Project overview
```

## File Naming Conventions
- Scripts: `ghost_terminal_echo.sh`, `soul_tally.py`
- Utils: `haunt_helpers.sh`, `spook_utils.py`
- Seeds: `history_seeds.txt`, `whisper_data.json`
- Versions: `v0.ghost.1`, `v0.phantom.2`

## Code Organization Rules
- **Flat Logic Only**: Avoid deep nesting, prefer early returns
- **Single Responsibility**: Each script does one spooky thing well
- **Cosmetic Mutations**: Word swaps like `user_score` → `soul_tally`
- **No Side Effects**: Never mutate execution logic or system files

## Development Flow
1. **Brainstorm** → casual horror vibes, short bursts
2. **Table Ideas** → discuss without commitment
3. **Snippet** → prototype if vibes align
4. **Mock Test** → validate via local sandbox
5. **Haiku Commit** → git light with poetic messages

## Sanity Checkpoints
- Weekly ritual: Mock an Angry Birds loop scenario
- If toy run >5s, trigger refactor alert
- Complexity ping at >3 conditionals suggests pruning
- Auto-audit flags writes outside `./haunt_dir`

## Scope Boundaries
- This structure applies ONLY to kiroween project
- Other projects require separate steering
- Bleed between projects triggers gentle redirect