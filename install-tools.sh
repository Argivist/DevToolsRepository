#!/usr/bin/env bash
# install-tools.sh
# Installs the React Native App Build dev tools globally so they can be called from anywhere

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing React Native App Build Tools..."
echo ""

cd "$SCRIPT_DIR"

# Make all bash scripts executable
chmod +x tools/*.bash

echo "✓ Made scripts executable"

# Install globally via npm link
npm link

echo ""
echo "═══════════════════════════════════════════"
echo "✓ React Native App Build Tools Installed!"
echo "═══════════════════════════════════════════"
echo ""
echo "Available commands:"
echo "  • create-feature <name>      - Create a feature module"
echo "  • create-component <name>    - Create a component"
echo "  • create-screen <name>       - Create a screen"
echo "  • create-hook <name>         - Create a hook"
echo "  • create-readme             - Generate README"
echo ""
echo "Usage examples:"
echo "  cd src/features && create-feature Auth"
echo "  cd src/shared/components && create-component Button"
echo ""
echo "To uninstall: cd tools && npm run uninstall-global"
echo ""
