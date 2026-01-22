# Quick Start Guide

## Installation

```bash
curl -fsSL https://raw.githubusercontent.com/kenchikuliu/cc-profile-manager/main/install.sh | bash
```

## Basic Usage

### 1. Add Your First API

```bash
cc-add-api myapi sk-your-api-key https://api.example.com
```

### 2. View Configurations

```bash
cc-api
```

You'll see:
```
📌 Current Active Configuration:
  API Key: sk-your-api-key...
  Base URL: https://api.example.com
  Profile: myapi

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📋 Available Configurations:

  [1] myapi ← Current
      API Key: sk-your-api-key...
      Base URL: https://api.example.com
```

### 3. Add More APIs

```bash
# Add backup API
cc-add-api backup sk-backup-key https://backup-api.com

# Add official API
cc-add-api official sk-ant-key https://api.anthropic.com

# View updated list
cc-api
```

Now you'll see:
```
  [1] myapi ← Current
  [2] backup
  [3] official
```

### 4. Switch Between APIs

```bash
# Switch by number (fastest!)
cc-api 2              # Switch to backup

# Or by name
cc-api official       # Switch to official

# Switch back
cc-api 1              # Back to myapi
```

## Common Scenarios

### Scenario 1: Primary API Down

```bash
cc-api                # Check which APIs you have
cc-api 2              # Instantly switch to backup
```

### Scenario 2: Testing Different APIs

```bash
cc-api official       # Test with official API
# ... run your tests ...
cc-api myapi          # Switch back
```

### Scenario 3: Remove Old API

```bash
cc-remove-api old-api
```

## Tips

- Use numbers for quick switching: `cc-api 1`, `cc-api 2`, `cc-api 3`
- Use names when you remember them: `cc-api official`
- Changes apply immediately - no need to `source ~/.bashrc`
- Your configuration is automatically backed up before changes

## Next Steps

- See [ADVANCED.md](ADVANCED.md) for advanced usage
- Check [TROUBLESHOOTING.md](TROUBLESHOOTING.md) if you encounter issues
