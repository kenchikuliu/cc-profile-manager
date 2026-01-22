# Advanced Usage

## Profile Structure

Profiles are stored in `~/.config/cc-switch-lite/profiles/`:

```
~/.config/cc-switch-lite/profiles/
├── myapi/
│   ├── claude-env.json      # Claude Code config
│   ├── codex-config.toml    # Codex config
│   └── gemini/              # Gemini config directory
├── backup/
└── official/
```

## Multi-Tool Management

CC Profile Manager supports multiple tools simultaneously:

### Save All Configurations

```bash
# This saves Claude Code, Codex, and Gemini configs together
cc-switch save my-complete-setup
```

### Switch All at Once

```bash
cc-switch load my-complete-setup
source ~/.bashrc
```

## Manual Configuration

### Edit Profile Directly

```bash
# Edit Claude Code config
nano ~/.config/cc-switch-lite/profiles/myapi/claude-env.json

# Format:
{
  "ANTHROPIC_API_KEY": "sk-...",
  "ANTHROPIC_BASE_URL": "https://..."
}
```

### Backup and Restore

```bash
# Backup all profiles
tar -czf ~/cc-profiles-backup.tar.gz ~/.config/cc-switch-lite/profiles/

# Restore
tar -xzf ~/cc-profiles-backup.tar.gz -C ~/
```

## Environment Variables

CC Profile Manager updates `~/.bashrc` with:

```bash
# Claude Code API Configuration (Profile: myapi) - 2026-01-22
export ANTHROPIC_API_KEY="sk-..."
export ANTHROPIC_BASE_URL="https://..."
```

## Scripting

### Batch Operations

```bash
#!/bin/bash
# switch-and-test.sh

cc-api official
claude --version

cc-api backup  
claude --version

cc-api myapi
```

### Check Current Profile

```bash
# Get current API key
echo $ANTHROPIC_API_KEY

# Get current base URL
echo $ANTHROPIC_BASE_URL
```

## Custom Aliases

Add to `~/.bashrc`:

```bash
# Quick switches
alias cc-off='cc-api official'
alias cc-bak='cc-api backup'
alias cc-main='cc-api 1'

# View with pager
alias cc-list='cc-api | less'
```

## Integration with Other Tools

### Use in Scripts

```python
import os

# Get current API config
api_key = os.environ.get('ANTHROPIC_API_KEY')
base_url = os.environ.get('ANTHROPIC_BASE_URL')

print(f"Using: {base_url}")
```

### Pre-commit Hook

```bash
#!/bin/bash
# .git/hooks/pre-commit

# Switch to test API before committing
cc-api test
# Run tests...
```

## Troubleshooting

### Configuration Not Applied

```bash
# Re-apply manually
source ~/.bashrc

# Or restart your terminal
```

### Profile Missing

```bash
# Check if profile exists
ls ~/.config/cc-switch-lite/profiles/

# Recreate profile
cc-add-api myapi sk-key https://api.com
```

### Multiple Terminals

If you have multiple terminals open, configuration changes only apply to:
1. The terminal where you ran the command
2. New terminals opened after the change

Existing terminals need to run:
```bash
source ~/.bashrc
```
