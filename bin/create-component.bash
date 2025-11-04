#!/usr/bin/env bash
# create-component.bash
# Usage: create-component.bash <ComponentName> [--no-index] [--help]
# Scaffolds a reusable React Native (TypeScript) functional component in current directory

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORK_DIR="$(pwd)"

GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

show_usage() {
  cat <<'USAGE'
Create Component

USAGE:
  create-component.bash ComponentName [OPTIONS]

OPTIONS:
  --no-index      Do not create/update index.ts barrel file
  -h, --help      Show this help

EXAMPLE:
  cd src/shared/components
  create-component.bash Button
  
  cd src/features/Auth/components
  create-component.bash LoginForm

NOTE:
  Run this from the directory where you want the component created.

USAGE
  exit 0
}

NO_INDEX=false

if [[ $# -lt 1 ]]; then
  echo "Component name required"
  show_usage
fi

COMPONENT_NAME="$1"
shift || true

while [[ $# -gt 0 ]]; do
  case "$1" in
    --no-index)
      NO_INDEX=true
      shift
      ;;
    -h|--help)
      show_usage
      ;;
    *)
      shift
      ;;
  esac
done

COMP_FILE="$WORK_DIR/${COMPONENT_NAME}.tsx"
INDEX_FILE="$WORK_DIR/index.ts"

if [[ -f "$COMP_FILE" ]]; then
  echo -e "${YELLOW}Warning:${NC} $COMP_FILE already exists — aborting to avoid overwrite. Use a different name or remove the file." >&2
  exit 1
fi

cat > "$COMP_FILE" <<EOF
import React from 'react';
import { View, Text, StyleSheet } from 'react-native';
import { useTheme } from '../../styles/context/ThemeContext';

export interface ${COMPONENT_NAME}Props {
  // add props here
}

export const ${COMPONENT_NAME}: React.FC<${COMPONENT_NAME}Props> = (props) => {
  const { theme } = useTheme();
  return (
    <View style={[styles.container, { backgroundColor: theme.background[50] }]}> 
      <Text style={[styles.text, { color: theme.text[900] }]}>{'${COMPONENT_NAME}'}</Text>
    </View>
  );
};

const styles = StyleSheet.create({
  container: {
    padding: 8,
    alignItems: 'center',
    justifyContent: 'center',
  },
  text: {
    fontSize: 16,
  },
});

export default ${COMPONENT_NAME};
EOF

echo -e "${GREEN}✓${NC} Created $COMP_FILE in $WORK_DIR"

if [[ "$NO_INDEX" != "true" ]]; then
  # Append export to index barrel (create if not exists)
  if [[ ! -f "$INDEX_FILE" ]]; then
    echo "// Component barrel exports" > "$INDEX_FILE"
  fi
  # Add export line if not present
  grep -qxF "export { ${COMPONENT_NAME} } from './${COMPONENT_NAME}';" "$INDEX_FILE" 2>/dev/null || \
    echo "export { ${COMPONENT_NAME} } from './${COMPONENT_NAME}';" >> "$INDEX_FILE"
  echo -e "${GREEN}✓${NC} Updated $INDEX_FILE"
fi

echo -e "\n${BLUE}Next steps:${NC}"
echo "  - Import: import { ${COMPONENT_NAME} } from '<relative-path>'"
echo "  - Add props, styles or unit tests as needed"

exit 0
