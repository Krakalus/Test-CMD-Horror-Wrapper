# Tech Stack & Build System

## Core Technologies
- **Primary**: Bash/Python hybrid scripts (Python 3.x when needed)
- **Philosophy**: Pure builtins only - regex, random, file IO
- **Dependencies**: Zero external deps, no pip installs
- **Platform**: Cross-platform terminal focus

## Development Standards
- **Line Limits**: 150 core lines + 50 utils maximum per script
- **Complexity Cap**: No nesting >3 deep, recursion limited to depth-5
- **Documentation**: Mandatory 3-line docstrings (What/Why/How)
- **Versioning**: Use `v0.ghost.1` format for lightweight git commits

## Common Commands
```bash
# Test a haunt script
./your_script.sh --mock-mode

# Quick sanity check (should complete in <5s)
time ./your_script.sh --dry-run

# Generate project-salted random seed
echo "KIRO_STEER.md$(date +%s)" | sha256sum
```

## Error Handling
- Log failures as haikus when possible
- Surface line numbers with violated rules
- Keep error flow light - no hard blocks
- Auto-audit for side effects at 5% mutation max

## Sandbox Rules
- Local mocks first (e.g., `./seeds.txt` for history)
- No network calls unless sandbox-proxied
- All writes contained to `./haunt_dir`
- Random seeds: project-salted for replay, nuked post-run