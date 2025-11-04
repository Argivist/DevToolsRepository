#!/bin/bash
# create-feature.bash
# Usage: create-feature.bash <feature-name> [OPTIONS]
# Creates a new feature module in the current directory with complete folder structure and template files

set -e

# Script constants
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_DIR="$SCRIPT_DIR/../template files/feature"
WORK_DIR="$(pwd)"

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# Show usage
show_usage() {
  cat << 'USAGE'
Feature Module Generator

USAGE:
  create-feature.bash <feature-name> [OPTIONS]

OPTIONS:
  -d, --description TEXT   Feature description
  -s, --skip-templates     Skip copying template files
  -h, --help               Show this help message

EXAMPLE:
  cd src/features
  create-feature.bash Auth
  create-feature.bash Dashboard -d "Main dashboard feature"

NOTE:
  Run this from the directory where you want the feature created.
  Typically: cd src/features && create-feature.bash YourFeature

CREATES:
  feature-name/
  ├── components/         # Feature-specific components
  ├── context/            # Feature context providers
  ├── hooks/              # Feature-specific hooks
  ├── screens/            # Feature screens
  ├── styles/             # Feature styles
  ├── types/              # TypeScript types/interfaces
  ├── FeatureName.tsx     # Main feature component
  └── Readme.md           # Feature documentation

USAGE
  exit 0
}

# Parse arguments
SKIP_TEMPLATES=false
FEATURE_NAME=""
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
    -s|--skip-templates)
      SKIP_TEMPLATES=true
      shift
      ;;
    *)
      if [[ -z "$FEATURE_NAME" ]]; then
        FEATURE_NAME="$1"
      fi
      shift
      ;;
  esac
done

# Validate feature name
if [[ -z "$FEATURE_NAME" ]]; then
  echo -e "${RED}Error: Feature name is required${NC}"
  echo "Usage: $0 <feature-name> [OPTIONS]"
  echo "Use -h or --help for more information"
  exit 1
fi

# Capitalize first letter for component name
COMPONENT_NAME="$(echo "${FEATURE_NAME:0:1}" | tr '[:lower:]' '[:upper:]')${FEATURE_NAME:1}"

echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo -e "${BLUE}    Creating Feature: ${GREEN}$FEATURE_NAME${NC}"
echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo ""

# Check if feature already exists
if [[ -d "$WORK_DIR/$FEATURE_NAME" ]]; then
  echo -e "${RED}Error: Feature '$FEATURE_NAME' already exists in $WORK_DIR${NC}"
  exit 1
fi

# Create feature directory structure
echo -e "${BLUE}[1/3]${NC} Creating folder structure..."
mkdir -p "$WORK_DIR/$FEATURE_NAME"/{components,context,hooks,screens,styles,types}
echo -e "${GREEN}✓${NC} Folders created"

# Create main feature component
echo -e "\n${BLUE}[2/3]${NC} Creating feature files..."

cat > "$WORK_DIR/$FEATURE_NAME/${COMPONENT_NAME}.tsx" <<'EOF'
import React from 'react';
import { View, Text, StyleSheet } from 'react-native';
import { useTheme } from '../../styles/context/ThemeContext';

export const COMPONENT_NAME = () => {
  const { theme } = useTheme();

  return (
    <View style={[styles.container, { backgroundColor: theme.background[50] }]}>
      <Text style={[styles.title, { color: theme.text[900] }]}>
        FEATURE_NAME Feature
      </Text>
    </View>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    padding: 16,
  },
  title: {
    fontSize: 24,
    fontWeight: 'bold',
  },
});
EOF

# Replace placeholders
sed -i "s/COMPONENT_NAME/${COMPONENT_NAME}/g" "$WORK_DIR/$FEATURE_NAME/${COMPONENT_NAME}.tsx" 2>/dev/null || \
  perl -pi -e "s/COMPONENT_NAME/${COMPONENT_NAME}/g" "$WORK_DIR/$FEATURE_NAME/${COMPONENT_NAME}.tsx"
sed -i "s/FEATURE_NAME/${FEATURE_NAME}/g" "$WORK_DIR/$FEATURE_NAME/${COMPONENT_NAME}.tsx" 2>/dev/null || \
  perl -pi -e "s/FEATURE_NAME/${FEATURE_NAME}/g" "$WORK_DIR/$FEATURE_NAME/${COMPONENT_NAME}.tsx"

echo -e "${GREEN}  ✓${NC} ${COMPONENT_NAME}.tsx"

# Create index file for easy imports
cat > "$WORK_DIR/$FEATURE_NAME/index.ts" <<EOF
export { ${COMPONENT_NAME} } from './${COMPONENT_NAME}';
export * from './types';
EOF
echo -e "${GREEN}  ✓${NC} index.ts"

# Create types file
cat > "$WORK_DIR/$FEATURE_NAME/types/index.ts" <<EOF
// ${COMPONENT_NAME} Feature Types

export interface ${COMPONENT_NAME}Props {
  // Add props here
}

export interface ${COMPONENT_NAME}State {
  // Add state here
}
EOF
echo -e "${GREEN}  ✓${NC} types/index.ts"

# Create README
cat > "$WORK_DIR/$FEATURE_NAME/Readme.md" <<EOF
# ${COMPONENT_NAME} Feature

${DESCRIPTION:-"This feature module contains all ${FEATURE_NAME}-related functionality."}

## Structure

- **components/** - Reusable components specific to this feature
- **context/** - Feature-specific context providers
- **hooks/** - Custom hooks for this feature
- **screens/** - Screen components for this feature
- **styles/** - Feature-specific styles
- **types/** - TypeScript types and interfaces

## Usage

\`\`\`tsx
import { ${COMPONENT_NAME} } from './features/${FEATURE_NAME}';

function App() {
  return <${COMPONENT_NAME} />;
}
\`\`\`

## Components

### ${COMPONENT_NAME}
Main feature component.

## Development

Add new components in the \`components/\` directory.
Add custom hooks in the \`hooks/\` directory.
Define types in the \`types/\` directory.

---

_Created on $(date +"%B %d, %Y")_
EOF
echo -e "${GREEN}  ✓${NC} Readme.md"

# Create placeholder README files in subdirectories
echo -e "\n${BLUE}[3/3]${NC} Creating placeholder files..."

cat > "$WORK_DIR/$FEATURE_NAME/components/README.md" <<EOF
# ${COMPONENT_NAME} Components

Place feature-specific reusable components here.

## Guidelines

- Components should be specific to the ${FEATURE_NAME} feature
- Use shared components from \`src/shared/components/\` for common UI elements
- Export components through an \`index.ts\` file for clean imports
EOF
echo -e "${GREEN}  ✓${NC} components/README.md"

cat > "$WORK_DIR/$FEATURE_NAME/hooks/README.md" <<EOF
# ${COMPONENT_NAME} Hooks

Place custom hooks specific to the ${FEATURE_NAME} feature here.

## Example

\`\`\`tsx
// use${COMPONENT_NAME}Data.ts
import { useState, useEffect } from 'react';

export const use${COMPONENT_NAME}Data = () => {
  const [data, setData] = useState(null);
  
  useEffect(() => {
    // Fetch data
  }, []);
  
  return { data };
};
\`\`\`
EOF
echo -e "${GREEN}  ✓${NC} hooks/README.md"

cat > "$WORK_DIR/$FEATURE_NAME/screens/README.md" <<EOF
# ${COMPONENT_NAME} Screens

Place screen components for the ${FEATURE_NAME} feature here.

## Guidelines

- Each screen should be a complete view
- Compose screens from feature components
- Handle navigation within screens
EOF
echo -e "${GREEN}  ✓${NC} screens/README.md"

cat > "$WORK_DIR/$FEATURE_NAME/context/README.md" <<EOF
# ${COMPONENT_NAME} Context

Place context providers specific to the ${FEATURE_NAME} feature here.

## Example

\`\`\`tsx
// ${COMPONENT_NAME}Context.tsx
import React, { createContext, useContext } from 'react';

interface ${COMPONENT_NAME}ContextProps {
  // Define context shape
}

const ${COMPONENT_NAME}Context = createContext<${COMPONENT_NAME}ContextProps | undefined>(undefined);

export const ${COMPONENT_NAME}Provider = ({ children }: { children: React.ReactNode }) => {
  return (
    <${COMPONENT_NAME}Context.Provider value={{}}>{children}</${COMPONENT_NAME}Context.Provider>
  );
};

export const use${COMPONENT_NAME} = () => {
  const context = useContext(${COMPONENT_NAME}Context);
  if (!context) throw new Error('use${COMPONENT_NAME} must be used within ${COMPONENT_NAME}Provider');
  return context;
};
\`\`\`
EOF
echo -e "${GREEN}  ✓${NC} context/README.md"

# Summary
echo -e "\n${GREEN}═══════════════════════════════════════${NC}"
echo -e "${GREEN}    ✓ Feature Created Successfully!${NC}"
echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo -e "\nFeature: ${GREEN}$FEATURE_NAME${NC}"
echo -e "Component: ${BLUE}${COMPONENT_NAME}${NC}"
echo -e "Location: ${BLUE}$WORK_DIR/$FEATURE_NAME${NC}"
echo -e "\n${YELLOW}Next steps:${NC}"
echo -e "  1. Add components to ${BLUE}$FEATURE_NAME/components/${NC}"
echo -e "  2. Create screens in ${BLUE}$FEATURE_NAME/screens/${NC}"
echo -e "  3. Add hooks in ${BLUE}$FEATURE_NAME/hooks/${NC}"
echo -e "  4. Import in your app: ${BLUE}import { ${COMPONENT_NAME} } from '<relative-path>/${FEATURE_NAME}'${NC}"
echo ""

