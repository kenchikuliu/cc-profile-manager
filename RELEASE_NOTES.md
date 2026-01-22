# 🎉 CC Profile Manager v1.0.0

> Lightning-fast API configuration manager for Claude Code, Codex, and Gemini CLI tools.

## ✨ What's New

This is the initial release of CC Profile Manager!

### 🚀 Features

- ⚡ **3-Character Switching**: Switch APIs instantly with `cc-api 2`
- 🎯 **Numbered Profiles**: Clear, indexed configuration list
- 🔄 **Auto-Apply**: Configuration changes apply immediately
- 🛠️ **Multi-Tool Support**: Manage Claude Code, Codex, and Gemini together
- 💾 **Profile Management**: Save, load, and delete configurations
- 🔒 **Safe Operations**: Automatic backup before changes
- 📋 **Beautiful Output**: Clean, intuitive interface

### 📦 What's Included

**5 Commands:**
- `cc-api` - View and switch configurations (by number or name)
- `cc-add-api` - Add new API configuration
- `cc-remove-api` - Remove configuration
- `cc-show-api` - Detailed configuration view
- `cc-switch` - Interactive switcher with menu

**Documentation:**
- Quick Start Guide
- Advanced Usage Guide
- Example Workflows
- Contributing Guidelines

## 📥 Installation

### Quick Install

```bash
curl -fsSL https://raw.githubusercontent.com/kenchikuliu/cc-profile-manager/main/install.sh | bash
```

### Manual Install

```bash
git clone https://github.com/kenchikuliu/cc-profile-manager.git
cd cc-profile-manager
chmod +x bin/*
cp bin/* ~/.local/bin/
```

## 🎯 Quick Start

```bash
# Add an API
cc-add-api myapi sk-your-key https://api.example.com

# View configurations
cc-api

# Switch by number
cc-api 2

# Or by name
cc-api myapi
```

## 📚 Documentation

- [README](README.md) - Full documentation
- [Quick Start](docs/QUICKSTART.md) - Get started in 5 minutes
- [Advanced Usage](docs/ADVANCED.md) - Power user features
- [Contributing](CONTRIBUTING.md) - Join the project

## 🐛 Known Issues

None reported yet! Please [open an issue](https://github.com/kenchikuliu/cc-profile-manager/issues) if you find bugs.

## 🙏 Acknowledgments

Built with ❤️ for the Claude Code community.

Special thanks to early testers and contributors!

## 📝 Changelog

See [CHANGELOG.md](CHANGELOG.md) for detailed changes.

---

**Full Changelog**: https://github.com/kenchikuliu/cc-profile-manager/commits/v1.0.0
