#!/bin/bash
# create-react-project.sh
# Usage: ./tools/create-react-project.sh <project-name> [OPTIONS]
# Automates creation of a new React Native (Expo) project with recommended structure and templates

set -e

# Script constants
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_DIR="$SCRIPT_DIR/template files"
DEFAULT_DESCRIPTION="Creates a new React Native (Expo) project with a recommended folder structure and essential packages."

# Color output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Usage information
show_usage() {
  cat << 'USAGE'
React Native (Expo) Project Generator

USAGE:
  ./tools/create-react-project.sh <project-name> [OPTIONS]

OPTIONS:
  -d, --description TEXT   Project description
  -s, --silent             Skip interactive prompts
  -h, --help               Show this help message
  --skip-readme            Skip README generation
  --skip-templates         Skip copying template files
  --skip-install           Skip npm package installation

EXAMPLE:
  ./tools/create-react-project.sh MyApp
  ./tools/create-react-project.sh MyApp -d "My awesome app" -s

USAGE
  exit 0
}

# Parse arguments
SKIP_README=false
SKIP_TEMPLATES=false
SKIP_INSTALL=false
SILENT_MODE=false
PROJECT_NAME=""
DESCRIPTION=""

while [[ $# -gt 0 ]]; do
  case $1 in
    -h|--help)
      show_usage
      ;;
    -d|--description)
      DESCRIPTION="$2"
      shift 2
      ;;
    -s|--silent)
      SILENT_MODE=true
      shift
      ;;
    --skip-readme)
      SKIP_README=true
      shift
      ;;
    --skip-templates)
      SKIP_TEMPLATES=true
      shift
      ;;
    --skip-install)
      SKIP_INSTALL=true
      shift
      ;;
    *)
      if [[ -z "$PROJECT_NAME" ]]; then
        PROJECT_NAME="$1"
      fi
      shift
      ;;
  esac
done

# Validate project name
if [ -z "$PROJECT_NAME" ]; then 
  echo "Error: Project name is required"
  echo "Usage: $0 <project-name> [OPTIONS]"
  echo "Use -h or --help for more information"
  exit 1
fi

# Get description if not provided
if [[ -z "$DESCRIPTION" && "$SILENT_MODE" == "false" ]]; then
  read -p "Enter project description (or leave blank for default): " user_description
  DESCRIPTION=${user_description:-$DEFAULT_DESCRIPTION}
else
  DESCRIPTION=${DESCRIPTION:-$DEFAULT_DESCRIPTION}
fi

echo -e "${BLUE}═══════════════════════════════════════════════${NC}"
echo -e "${BLUE}    React Native Project Setup${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════${NC}"
echo -e "Project: ${GREEN}$PROJECT_NAME${NC}"
echo -e "Description: $DESCRIPTION"
echo ""

# Check if create-expo-app is available
echo -e "${BLUE}[1/6]${NC} Checking prerequisites..."
if ! command -v create-expo-app >/dev/null 2>&1; then
  echo -e "${YELLOW}create-expo-app not found; installing globally...${NC}"
  npm install -g create-expo-app
else
  echo -e "${GREEN}✓${NC} create-expo-app is available"
fi

# Create new Expo project
echo -e "\n${BLUE}[2/6]${NC} Creating Expo project: $PROJECT_NAME..."
npx create-expo-app "$PROJECT_NAME" --template blank-typescript

# Navigate into project
cd "$PROJECT_NAME"
PROJECT_DIR=$(pwd)

echo -e "${GREEN}✓${NC} Expo project created successfully"



# Create recommended folder structure
echo -e "\n${BLUE}[3/6]${NC} Creating folder structure..."

# Root directories
mkdir -p tools/
mkdir -p archive/
mkdir -p Doc/
mkdir -p tests/
mkdir -p assets/

# Source directories
mkdir -p src/features/
mkdir -p src/layout/
mkdir -p src/shared/{components,context,hooks,types,utils}
mkdir -p src/styles/context/__tests__

echo -e "${GREEN}✓${NC} Folder structure created"

# Install additional recommended packages
if [[ "$SKIP_INSTALL" == "false" ]]; then
  echo -e "\n${BLUE}[4/6]${NC} Installing recommended packages..."
  
  # Core dependencies
  npm install --save \
    @expo/vector-icons \
    @react-native-async-storage/async-storage \
    expo-system-ui \
    react-native-safe-area-context \
    react-native-svg
  
  # Dev dependencies
  npm install --save-dev \
    @types/jest \
    jest \
    ts-jest \
    react-test-renderer
  
  echo -e "${GREEN}✓${NC} Packages installed"
else
  echo -e "${YELLOW}[4/6] Skipping package installation${NC}"
fi

# Copy template files
if [[ "$SKIP_TEMPLATES" == "false" && -d "$TEMPLATE_DIR" ]]; then
  echo -e "\n${BLUE}[5/6]${NC} Copying template files..."
  
  # Copy App.tsx (root)
  if [ -f "$TEMPLATE_DIR/rootApp/App.tsx" ]; then
    cp "$TEMPLATE_DIR/rootApp/App.tsx" "$PROJECT_DIR/App.tsx"
    echo -e "${GREEN}  ✓${NC} Root App.tsx"
  fi
  
  # Copy layout App.tsx
  if [ -f "$TEMPLATE_DIR/layout/App.tsx" ]; then
    cp "$TEMPLATE_DIR/layout/App.tsx" "$PROJECT_DIR/src/layout/App.tsx"
    echo -e "${GREEN}  ✓${NC} Layout App.tsx"
  fi
  
  # Copy colors.ts
  if [ -f "$TEMPLATE_DIR/styles/colors.ts" ]; then
    cp "$TEMPLATE_DIR/styles/colors.ts" "$PROJECT_DIR/src/styles/colors.ts"
    echo -e "${GREEN}  ✓${NC} colors.ts"
  fi
  
  # Copy ThemeContext
  if [ -f "$TEMPLATE_DIR/styles/context/ThemeContext.tsx" ]; then
    cp "$TEMPLATE_DIR/styles/context/ThemeContext.tsx" "$PROJECT_DIR/src/styles/context/ThemeContext.tsx"
    echo -e "${GREEN}  ✓${NC} ThemeContext.tsx"
  fi
  
  # Copy UniversalProvider
  if [ -f "$TEMPLATE_DIR/universalContext/UniversalProvider.tsx" ]; then
    cp "$TEMPLATE_DIR/universalContext/UniversalProvider.tsx" "$PROJECT_DIR/src/shared/context/UniversalProvider.tsx"
    echo -e "${GREEN}  ✓${NC} UniversalProvider.tsx"
  fi
  
  # Copy UniversalProvider README
  if [ -f "$TEMPLATE_DIR/universalContext/README.md" ]; then
    cp "$TEMPLATE_DIR/universalContext/README.md" "$PROJECT_DIR/src/shared/context/README.md"
    echo -e "${GREEN}  ✓${NC} Context README.md"
  fi
  
  echo -e "${GREEN}✓${NC} Template files copied"
else
  echo -e "${YELLOW}[5/6] Skipping template files${NC}"
fi

# Copy utility tools
if [ -d "$SCRIPT_DIR" ]; then
  echo -e "\n${BLUE}Copying utility scripts...${NC}"
  
  # Create tools/tools directory
  mkdir -p "$PROJECT_DIR/tools/tools"
  
  # Copy package.json for global install capability
  if [ -f "$SCRIPT_DIR/package.json" ]; then
    cp "$SCRIPT_DIR/package.json" "$PROJECT_DIR/tools/package.json"
    echo -e "${GREEN}  ✓${NC} package.json"
  fi
  
  # Copy install scripts
  if [ -f "$SCRIPT_DIR/install-tools.sh" ]; then
    cp "$SCRIPT_DIR/install-tools.sh" "$PROJECT_DIR/tools/install-tools.sh"
    chmod +x "$PROJECT_DIR/tools/install-tools.sh"
    echo -e "${GREEN}  ✓${NC} install-tools.sh"
  fi
  
  if [ -f "$SCRIPT_DIR/Install-Tools.ps1" ]; then
    cp "$SCRIPT_DIR/Install-Tools.ps1" "$PROJECT_DIR/tools/Install-Tools.ps1"
    echo -e "${GREEN}  ✓${NC} Install-Tools.ps1"
  fi
  
  # Copy create-readme script (now in tools/tools)
  if [ -f "$SCRIPT_DIR/tools/create-readme.bash" ]; then
    cp "$SCRIPT_DIR/tools/create-readme.bash" "$PROJECT_DIR/tools/tools/create-readme.bash"
    chmod +x "$PROJECT_DIR/tools/tools/create-readme.bash"
    echo -e "${GREEN}  ✓${NC} create-readme.bash"
  fi
  
  # Copy create-feature script
  if [ -f "$SCRIPT_DIR/tools/create-feature.bash" ]; then
    cp "$SCRIPT_DIR/tools/create-feature.bash" "$PROJECT_DIR/tools/tools/create-feature.bash"
    chmod +x "$PROJECT_DIR/tools/tools/create-feature.bash"
    echo -e "${GREEN}  ✓${NC} create-feature.bash"
  fi
  
  # Copy create-component script
  if [ -f "$SCRIPT_DIR/tools/create-component.bash" ]; then
    cp "$SCRIPT_DIR/tools/create-component.bash" "$PROJECT_DIR/tools/tools/create-component.bash"
    chmod +x "$PROJECT_DIR/tools/tools/create-component.bash"
    echo -e "${GREEN}  ✓${NC} create-component.bash"
  fi
  
  # Copy create-screen script
  if [ -f "$SCRIPT_DIR/tools/create-screen.bash" ]; then
    cp "$SCRIPT_DIR/tools/create-screen.bash" "$PROJECT_DIR/tools/tools/create-screen.bash"
    chmod +x "$PROJECT_DIR/tools/tools/create-screen.bash"
    echo -e "${GREEN}  ✓${NC} create-screen.bash"
  fi
  
  # Copy create-hook script
  if [ -f "$SCRIPT_DIR/tools/create-hook.bash" ]; then
    cp "$SCRIPT_DIR/tools/create-hook.bash" "$PROJECT_DIR/tools/tools/create-hook.bash"
    chmod +x "$PROJECT_DIR/tools/tools/create-hook.bash"
    echo -e "${GREEN}  ✓${NC} create-hook.bash"
  fi
  
  # Copy add-detail-comment script
  if [ -f "$SCRIPT_DIR/add-detail-comment.js" ]; then
    cp "$SCRIPT_DIR/add-detail-comment.js" "$PROJECT_DIR/tools/add-detail-comment.js"
    echo -e "${GREEN}  ✓${NC} add-detail-comment.js"
  fi
fi







# Update package.json with custom scripts
echo -e "\n${BLUE}Updating package.json scripts...${NC}"
if command -v node >/dev/null 2>&1; then
  node -e "
    const fs = require('fs');
    const pkg = JSON.parse(fs.readFileSync('package.json', 'utf8'));
    pkg.scripts = {
      ...pkg.scripts,
      'add-detail-comment': 'node tools/add-detail-comment.js'
    };
    fs.writeFileSync('package.json', JSON.stringify(pkg, null, 2) + '\n');
  "
  echo -e "${GREEN}  ✓${NC} Custom scripts added"
fi

# Create placeholder files
echo -e "\n${BLUE}Creating placeholder files...${NC}"
touch "$PROJECT_DIR/index.ts"
echo -e "${GREEN}  ✓${NC} index.ts"

# Generate or copy README
if [[ "$SKIP_README" == "false" ]]; then
  echo -e "\n${BLUE}[6/6]${NC} Generating README..."
  
  if [ -f "$PROJECT_DIR/tools/tools/create-readme.bash" ]; then
    if [[ "$SILENT_MODE" == "true" ]]; then
      "$PROJECT_DIR/tools/tools/create-readme.bash" -s "$PROJECT_NAME" "$DESCRIPTION"
    else
      "$PROJECT_DIR/tools/tools/create-readme.bash" "$PROJECT_NAME" "$DESCRIPTION"
    fi
    echo -e "${GREEN}✓${NC} README.md generated"
  else
    # Fallback: create basic README
    cat > "$PROJECT_DIR/README.md" <<EOF
# $PROJECT_NAME

$DESCRIPTION

## Installation

\`\`\`bash
npm install
\`\`\`

## Usage

\`\`\`bash
npm start
\`\`\`

## Project Structure

\`\`\`
$PROJECT_NAME/
├── src/
│   ├── features/      # Feature modules
│   ├── layout/        # Layout components
│   ├── shared/        # Shared resources
│   │   ├── components/
│   │   ├── context/
│   │   ├── hooks/
│   │   ├── types/
│   │   └── utils/
│   └── styles/        # Theme and styling
├── tests/             # Test files
├── tools/             # Development tools
└── Doc/               # Documentation

\`\`\`

## License

MIT

---

_Generated on $(date +"%B %d, %Y")_
EOF
    echo -e "${GREEN}✓${NC} Basic README.md created"
  fi
else
  echo -e "${YELLOW}[6/6] Skipping README generation${NC}"
fi

# Create a .gitignore if it doesn't exist
if [ ! -f "$PROJECT_DIR/.gitignore" ]; then
  cat > "$PROJECT_DIR/.gitignore" <<'GITIGNORE'
# Expo
.expo/
dist/
web-build/

# Dependencies
node_modules/

# Build outputs
*.log
*.tgz

# Environment
.env
.env.local

# IDE
.vscode/
.idea/
*.swp
*.swo

# OS
.DS_Store
Thumbs.db

# Tests
coverage/

# Archive
archive/
GITIGNORE
  echo -e "${GREEN}✓${NC} .gitignore created"
fi

# Summary
echo -e "\n${GREEN}═══════════════════════════════════════════════${NC}"
echo -e "${GREEN}    ✓ Project Setup Complete!${NC}"
echo -e "${GREEN}═══════════════════════════════════════════════${NC}"
echo -e "\nProject: ${GREEN}$PROJECT_NAME${NC}"
echo -e "Location: ${BLUE}$PROJECT_DIR${NC}"
echo -e "\n${YELLOW}Next steps:${NC}"
echo -e "  1. cd $PROJECT_NAME"
echo -e "  2. npm start"
echo -e "\n${YELLOW}Available tools:${NC}"
echo -e "  • ${BLUE}npm run add-detail-comment <file> <detail>${NC} - Add detail comments"
echo -e "\n${YELLOW}Install dev tools globally (recommended):${NC}"
echo -e "  ${BLUE}cd tools && ./install-tools.sh${NC}  (Mac/Linux/WSL)"
echo -e "  ${BLUE}cd tools && .\\Install-Tools.ps1${NC} (Windows PowerShell)"
echo -e "\n${YELLOW}After global install, use anywhere:${NC}"
echo -e "  • ${BLUE}create-feature <name>${NC} - Create new feature module"
echo -e "  • ${BLUE}create-component <name>${NC} - Create new component"
echo -e "  • ${BLUE}create-screen <name>${NC} - Create new screen"
echo -e "  • ${BLUE}create-hook <name>${NC} - Create new hook"
echo -e "  • ${BLUE}create-readme${NC} - Generate README"
echo -e "\n${YELLOW}Project structure:${NC}"
echo -e "  • ${BLUE}src/features/${NC} - Feature modules (Auth, Dashboard, etc.)"
echo -e "  • ${BLUE}src/layout/${NC} - Layout components (App.tsx)"
echo -e "  • ${BLUE}src/shared/${NC} - Shared resources (components, hooks, utils)"
echo -e "  • ${BLUE}src/styles/${NC} - Theme system with light/dark mode support"
echo ""
