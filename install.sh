#!/bin/bash
# CC Profile Manager Installer
# https://github.com/kenchikuliu/cc-profile-manager

set -e

VERSION="1.0.0"
INSTALL_DIR="$HOME/.local/bin"
REPO_URL="https://raw.githubusercontent.com/kenchikuliu/cc-profile-manager/main"

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  CC Profile Manager v${VERSION} - Installer"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Check prerequisites
echo "🔍 Checking prerequisites..."

if ! command -v jq &> /dev/null; then
    echo "❌ Error: jq is required but not installed."
    echo ""
    echo "Install jq:"
    echo "  Ubuntu/Debian: sudo apt-get install jq"
    echo "  macOS: brew install jq"
    echo "  Arch: sudo pacman -S jq"
    exit 1
fi

echo "✓ jq found"

# Create install directory
mkdir -p "$INSTALL_DIR"
echo "✓ Install directory: $INSTALL_DIR"

# Download and install scripts
echo ""
echo "📥 Installing commands..."

COMMANDS=(
    "cc-api"
    "cc-add-api"
    "cc-remove-api"
    "cc-show-api"
    "cc-switch"
)

for cmd in "${COMMANDS[@]}"; do
    if [[ -f "bin/$cmd" ]]; then
        # Local installation (from cloned repo)
        cp "bin/$cmd" "$INSTALL_DIR/$cmd"
    else
        # Remote installation (curl)
        curl -fsSL "${REPO_URL}/bin/${cmd}" -o "$INSTALL_DIR/$cmd"
    fi
    
    chmod +x "$INSTALL_DIR/$cmd"
    echo "  ✓ $cmd"
done

# Check if ~/.local/bin is in PATH
echo ""
echo "🔍 Checking PATH..."

if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
    echo "⚠️  Warning: $HOME/.local/bin is not in your PATH"
    echo ""
    echo "Add this to your ~/.bashrc or ~/.zshrc:"
    echo '  export PATH="$HOME/.local/bin:$PATH"'
    echo ""
    echo "Then run: source ~/.bashrc"
else
    echo "✓ PATH is configured correctly"
fi

# Success message
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ Installation complete!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "🚀 Quick start:"
echo ""
echo "  1. Add an API configuration:"
echo "     cc-add-api myapi sk-your-key https://api.example.com"
echo ""
echo "  2. View all configurations:"
echo "     cc-api"
echo ""
echo "  3. Switch configurations:"
echo "     cc-api 1         # by number"
echo "     cc-api myapi     # by name"
echo ""
echo "📖 Documentation: https://github.com/kenchikuliu/cc-profile-manager"
echo ""
