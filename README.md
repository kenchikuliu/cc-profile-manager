# CC Profile Manager

> Lightweight profile manager for Claude Code, Codex, and Gemini CLI tools. Switch API configurations in seconds.

[English](#english) | [中文](#中文)

---

## English

### 🚀 Features

- ⚡ **Lightning Fast**: Switch between API configurations in 3 characters (`cc-api 2`)
- 🎯 **Simple & Intuitive**: Numbered profiles for quick access
- 🔄 **Auto Apply**: No need to manually `source ~/.bashrc`
- 🛠️ **Multi-Tool Support**: Manage Claude Code, Codex, and Gemini configs simultaneously
- 💾 **Profile Management**: Save, load, and delete configuration profiles
- 🔒 **Safe**: Automatic backup before changes

### 📦 Installation

#### Quick Install (Recommended)

```bash
curl -fsSL https://raw.githubusercontent.com/kenchikuliu/cc-profile-manager/main/install.sh | bash
```

#### Manual Install

```bash
git clone https://github.com/kenchikuliu/cc-profile-manager.git
cd cc-profile-manager
chmod +x bin/*
cp bin/* ~/.local/bin/
```

### 🎯 Quick Start

#### 1. Add API Configurations

```bash
# Add your primary API
cc-add-api newapii sk-xxx https://api.newapii.com

# Add backup API
cc-add-api backup sk-yyy https://backup-api.com

# Add official Anthropic API
cc-add-api official sk-ant-xxx https://api.anthropic.com
```

#### 2. View All Configurations

```bash
cc-api
```

Output:
```
📌 Current Active Configuration:
  API Key: sk-xxx...
  Base URL: https://api.newapii.com
  Profile: newapii

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📋 Available Configurations:

  [1] newapii ← Current
      API Key: sk-xxx...
      Base URL: https://api.newapii.com

  [2] backup
      API Key: sk-yyy...
      Base URL: https://backup-api.com

  [3] official
      API Key: sk-ant-xxx...
      Base URL: https://api.anthropic.com
```

#### 3. Switch Configurations

```bash
# Switch by number (fastest!)
cc-api 2              # Switch to profile #2

# Or switch by name
cc-api official       # Switch to official API
```

That's it! Configuration is automatically applied.

### 📚 Command Reference

| Command | Description | Example |
|---------|-------------|---------|
| `cc-api` | View all configurations | `cc-api` |
| `cc-api <number>` | Switch by number | `cc-api 2` |
| `cc-api <name>` | Switch by name | `cc-api official` |
| `cc-add-api` | Add new configuration | `cc-add-api backup sk-xxx https://api.com` |
| `cc-remove-api` | Delete configuration | `cc-remove-api backup` |
| `cc-show-api` | Detailed view | `cc-show-api` |
| `cc-switch` | Interactive menu | `cc-switch` |

### 🎬 Usage Examples

**Scenario 1: Primary API is down, switch to backup**
```bash
cc-api 2              # One command, instant switch
```

**Scenario 2: Test with official API**
```bash
cc-api official       # Switch by name
# ... test ...
cc-api 1              # Switch back
```

**Scenario 3: Add a new API provider**
```bash
cc-add-api new-provider sk-new-key https://new-api.com
cc-api                # View updated list
cc-api 4              # Try the new provider
```

### 🔧 How It Works

CC Profile Manager manages API configurations by:
1. Storing profiles in `~/.config/cc-switch-lite/profiles/`
2. Updating environment variables in `~/.bashrc`
3. Supporting multiple tools (Claude Code, Codex, Gemini)
4. Automatically backing up before changes

### 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

### 📄 License

MIT License - see [LICENSE](LICENSE) for details

### 🐛 Issues

Found a bug? Please [open an issue](https://github.com/kenchikuliu/cc-profile-manager/issues).

---

## 中文

### 🚀 特性

- ⚡ **极速切换**: 3 个字符切换 API 配置（`cc-api 2`）
- 🎯 **简单直观**: 带编号的配置列表，一目了然
- 🔄 **自动生效**: 无需手动 `source ~/.bashrc`
- 🛠️ **多工具支持**: 同时管理 Claude Code、Codex 和 Gemini 配置
- 💾 **配置管理**: 保存、加载、删除配置文件
- 🔒 **安全可靠**: 修改前自动备份

### 📦 安装

#### 快速安装（推荐）

```bash
curl -fsSL https://raw.githubusercontent.com/kenchikuliu/cc-profile-manager/main/install.sh | bash
```

#### 手动安装

```bash
git clone https://github.com/kenchikuliu/cc-profile-manager.git
cd cc-profile-manager
chmod +x bin/*
cp bin/* ~/.local/bin/
```

### 🎯 快速入门

#### 1. 添加 API 配置

```bash
# 添加主力 API
cc-add-api newapii sk-xxx https://api.newapii.com

# 添加备用 API
cc-add-api backup sk-yyy https://backup-api.com

# 添加官方 API
cc-add-api official sk-ant-xxx https://api.anthropic.com
```

#### 2. 查看所有配置

```bash
cc-api
```

输出示例：
```
📌 当前激活的配置:
  API Key: sk-xxx...
  Base URL: https://api.newapii.com
  Profile: newapii

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📋 可用配置:

  [1] newapii ← 当前
      API Key: sk-xxx...
      Base URL: https://api.newapii.com

  [2] backup
      API Key: sk-yyy...
      Base URL: https://backup-api.com

  [3] official
      API Key: sk-ant-xxx...
      Base URL: https://api.anthropic.com
```

#### 3. 快速切换

```bash
# 用编号切换（最快！）
cc-api 2              # 切换到编号 2 的配置

# 或用名称切换
cc-api official       # 切换到 official 配置
```

就是这样！配置自动生效，无需额外操作。

### 📚 命令参考

| 命令 | 功能 | 示例 |
|------|------|------|
| `cc-api` | 查看所有配置 | `cc-api` |
| `cc-api <编号>` | 用编号切换 | `cc-api 2` |
| `cc-api <名称>` | 用名称切换 | `cc-api official` |
| `cc-add-api` | 添加新配置 | `cc-add-api backup sk-xxx https://api.com` |
| `cc-remove-api` | 删除配置 | `cc-remove-api backup` |
| `cc-show-api` | 详细查看 | `cc-show-api` |
| `cc-switch` | 交互式菜单 | `cc-switch` |

### 🎬 使用示例

**场景 1: 主力 API 挂了，切换到备用**
```bash
cc-api 2              # 一条命令，瞬间切换
```

**场景 2: 用官方 API 测试**
```bash
cc-api official       # 用名称切换
# ... 测试 ...
cc-api 1              # 切回主力
```

**场景 3: 添加新的 API 提供商**
```bash
cc-add-api new-provider sk-new-key https://new-api.com
cc-api                # 查看更新后的列表
cc-api 4              # 试用新提供商
```

### 🔧 工作原理

CC Profile Manager 通过以下方式管理 API 配置：
1. 在 `~/.config/cc-switch-lite/profiles/` 存储配置文件
2. 更新 `~/.bashrc` 中的环境变量
3. 支持多工具（Claude Code、Codex、Gemini）
4. 修改前自动备份

### 🤝 贡献

欢迎贡献！请随时提交 Pull Request。

### 📄 许可证

MIT License - 详见 [LICENSE](LICENSE)

### 🐛 问题反馈

发现 Bug？请[提交 issue](https://github.com/kenchikuliu/cc-profile-manager/issues)。

---

<div align="center">
  <sub>Built with ❤️ for the Claude Code community</sub>
</div>
