#!/usr/bin/env bash
# create-screen.bash
# Usage: create-screen.bash <ScreenName> [--help]
# Scaffolds a screen component in the current directory

set -euo pipefail

WORK_DIR="$(pwd)"

GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

show_usage() {
  cat <<'USAGE'
Create Screen

USAGE:
  create-screen.bash ScreenName [OPTIONS]

OPTIONS:
  -h, --help     Show this help

EXAMPLE:
  cd src/features/Auth/screens
  create-screen.bash Login
  
  cd src/layout/screens
  create-screen.bash Home

NOTE:
  Run this from the directory where you want the screen created.
  Typically: cd src/features/<Feature>/screens && create-screen.bash YourScreen

USAGE
  exit 0
}

if [[ $# -lt 1 ]]; then
  echo "Screen name required"
  show_usage
fi

SCREEN_NAME="$1"
shift || true

while [[ $# -gt 0 ]]; do
  case "$1" in
    -h|--help)
      show_usage
      ;;
    *)
      shift
      ;;
  esac
done

SCREEN_FILE="$WORK_DIR/${SCREEN_NAME}.tsx"

if [[ -f "$SCREEN_FILE" ]]; then
  echo -e "${YELLOW}Warning:${NC} $SCREEN_FILE already exists — aborting to avoid overwrite." >&2
  exit 1
fi

cat > "$SCREEN_FILE" <<EOF
import React from 'react';
import { View, Text, StyleSheet } from 'react-native';
import { useTheme } from '../../styles/context/ThemeContext';

export const ${SCREEN_NAME} = () => {
  const { theme } = useTheme();
  return (
    <View style={[styles.container, { backgroundColor: theme.background[50] }]}> 
      <Text style={[styles.title, { color: theme.text[900] }]}>{'${SCREEN_NAME} Screen'}</Text>
    </View>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
    padding: 16,
  },
  title: {
    fontSize: 22,
    fontWeight: '600',
  },
});

export default ${SCREEN_NAME};
EOF

echo -e "${GREEN}✓${NC} Created $SCREEN_FILE in $WORK_DIR"

echo -e "\n${BLUE}Next steps:${NC}"
echo "  - Register the screen with your navigator (if applicable)"
echo "  - Import: import { ${SCREEN_NAME} } from '<relative-path>'"

exit 0
#!/bin/bash
# create-screen.bash
# Usage: ./tools/tools/create-screen.bash <screen-name> [feature-name] [OPTIONS]
# Creates a new screen component with styles and types

set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# Show usage
show_usage() {
  cat << 'USAGE'
Screen Component Generator

USAGE:
  ./tools/tools/create-screen.bash <screen-name> [feature-name] [OPTIONS]

OPTIONS:
  -f, --feature NAME       Create screen in specific feature folder
  -t, --type TYPE          Screen type (default|modal|tab)
  -s, --with-styles        Create separate styles file
  -h, --help               Show this help message

EXAMPLES:
  # Create screen in current directory
  ./tools/tools/create-screen.bash Login

  # Create screen in Auth feature
  ./tools/tools/create-screen.bash Login -f Auth

  # Create modal screen with styles
  ./tools/tools/create-screen.bash Settings -t modal -s

SCREEN TYPES:
  default - Standard full-screen component
  modal   - Modal/overlay screen
  tab     - Tab navigator screen

USAGE
  exit 0
}

# Parse arguments
SCREEN_NAME=""
FEATURE_NAME=""
SCREEN_TYPE="default"
WITH_STYLES=false

while [[ $# -gt 0 ]]; do
  case $1 in
    -h|--help)
      show_usage
      ;;
    -f|--feature)
      FEATURE_NAME="$2"
      shift 2
      ;;
    -t|--type)
      SCREEN_TYPE="$2"
      shift 2
      ;;
    -s|--with-styles)
      WITH_STYLES=true
      shift
      ;;
    *)
      if [[ -z "$SCREEN_NAME" ]]; then
        SCREEN_NAME="$1"
      elif [[ -z "$FEATURE_NAME" ]]; then
        FEATURE_NAME="$1"
      fi
      shift
      ;;
  esac
done

# Validate screen name
if [[ -z "$SCREEN_NAME" ]]; then
  echo -e "${RED}Error: Screen name is required${NC}"
  echo "Usage: $0 <screen-name> [feature-name] [OPTIONS]"
  echo "Use -h or --help for more information"
  exit 1
fi

# Capitalize component name
COMPONENT_NAME="$(echo "${SCREEN_NAME:0:1}" | tr '[:lower:]' '[:upper:]')${SCREEN_NAME:1}"
SCREEN_COMPONENT="${COMPONENT_NAME}Screen"

echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo -e "${BLUE}    Creating Screen: ${GREEN}$SCREEN_COMPONENT${NC}"
echo -e "${BLUE}═══════════════════════════════════════${NC}"
echo ""

# Determine output directory
if [[ -n "$FEATURE_NAME" ]]; then
  OUTPUT_DIR="$FEATURE_NAME/screens"
  if [[ ! -d "$FEATURE_NAME" ]]; then
    echo -e "${RED}Error: Feature '$FEATURE_NAME' does not exist${NC}"
    echo "Create the feature first: ./tools/tools/create-feature.bash $FEATURE_NAME"
    exit 1
  fi
  mkdir -p "$OUTPUT_DIR"
else
  OUTPUT_DIR="."
fi

FILE_PATH="$OUTPUT_DIR/${SCREEN_COMPONENT}.tsx"

# Check if screen already exists
if [[ -f "$FILE_PATH" ]]; then
  echo -e "${RED}Error: Screen '$SCREEN_COMPONENT' already exists at $FILE_PATH${NC}"
  exit 1
fi

echo -e "${BLUE}[1/2]${NC} Creating screen component..."

# Create screen based on type
case $SCREEN_TYPE in
  modal)
    cat > "$FILE_PATH" <<'EOF'
import React from 'react';
import { View, Text, Modal, TouchableOpacity, StyleSheet } from 'react-native';
import { useTheme } from '../../../styles/context/ThemeContext';

interface SCREEN_COMPONENTProps {
  visible: boolean;
  onClose: () => void;
}

export const SCREEN_COMPONENT = ({ visible, onClose }: SCREEN_COMPONENTProps) => {
  const { theme } = useTheme();

  return (
    <Modal
      visible={visible}
      transparent
      animationType="slide"
      onRequestClose={onClose}
    >
      <View style={styles.overlay}>
        <View style={[styles.container, { backgroundColor: theme.background[50] }]}>
          <Text style={[styles.title, { color: theme.text[900] }]}>
            SCREEN_NAME Screen
          </Text>
          
          <TouchableOpacity
            style={[styles.button, { backgroundColor: theme.primary[500] }]}
            onPress={onClose}
          >
            <Text style={[styles.buttonText, { color: theme.text[50] }]}>
              Close
            </Text>
          </TouchableOpacity>
        </View>
      </View>
    </Modal>
  );
};

const styles = StyleSheet.create({
  overlay: {
    flex: 1,
    backgroundColor: 'rgba(0, 0, 0, 0.5)',
    justifyContent: 'center',
    alignItems: 'center',
  },
  container: {
    width: '80%',
    padding: 24,
    borderRadius: 12,
    alignItems: 'center',
  },
  title: {
    fontSize: 24,
    fontWeight: 'bold',
    marginBottom: 20,
  },
  button: {
    paddingHorizontal: 24,
    paddingVertical: 12,
    borderRadius: 8,
  },
  buttonText: {
    fontSize: 16,
    fontWeight: '600',
  },
});
EOF
    ;;
    
  tab)
    cat > "$FILE_PATH" <<'EOF'
import React from 'react';
import { View, Text, ScrollView, StyleSheet } from 'react-native';
import { useTheme } from '../../../styles/context/ThemeContext';

export const SCREEN_COMPONENT = () => {
  const { theme } = useTheme();

  return (
    <ScrollView
      style={[styles.container, { backgroundColor: theme.background[50] }]}
      contentContainerStyle={styles.content}
    >
      <Text style={[styles.title, { color: theme.text[900] }]}>
        SCREEN_NAME Tab
      </Text>
      
      <View style={styles.section}>
        <Text style={[styles.sectionTitle, { color: theme.text[800] }]}>
          Content
        </Text>
        <Text style={[styles.text, { color: theme.text[600] }]}>
          Add your tab content here
        </Text>
      </View>
    </ScrollView>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
  },
  content: {
    padding: 16,
  },
  title: {
    fontSize: 28,
    fontWeight: 'bold',
    marginBottom: 20,
  },
  section: {
    marginBottom: 24,
  },
  sectionTitle: {
    fontSize: 18,
    fontWeight: '600',
    marginBottom: 8,
  },
  text: {
    fontSize: 14,
    lineHeight: 20,
  },
});
EOF
    ;;
    
  *)  # default
    cat > "$FILE_PATH" <<'EOF'
import React from 'react';
import { View, Text, StyleSheet, TouchableOpacity } from 'react-native';
import { useTheme } from '../../../styles/context/ThemeContext';

export const SCREEN_COMPONENT = () => {
  const { theme } = useTheme();

  const handleAction = () => {
    // Handle action
    console.log('Action pressed');
  };

  return (
    <View style={[styles.container, { backgroundColor: theme.background[50] }]}>
      <Text style={[styles.title, { color: theme.text[900] }]}>
        SCREEN_NAME Screen
      </Text>
      
      <Text style={[styles.description, { color: theme.text[600] }]}>
        Welcome to the SCREEN_NAME screen
      </Text>

      <TouchableOpacity
        style={[styles.button, { backgroundColor: theme.primary[500] }]}
        onPress={handleAction}
      >
        <Text style={[styles.buttonText, { color: theme.text[50] }]}>
          Take Action
        </Text>
      </TouchableOpacity>
    </View>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    padding: 20,
  },
  title: {
    fontSize: 28,
    fontWeight: 'bold',
    marginBottom: 12,
  },
  description: {
    fontSize: 16,
    textAlign: 'center',
    marginBottom: 32,
  },
  button: {
    paddingHorizontal: 32,
    paddingVertical: 14,
    borderRadius: 8,
  },
  buttonText: {
    fontSize: 16,
    fontWeight: '600',
  },
});
EOF
    ;;
esac

# Replace placeholders
sed -i "s/SCREEN_COMPONENT/${SCREEN_COMPONENT}/g" "$FILE_PATH" 2>/dev/null || \
  perl -pi -e "s/SCREEN_COMPONENT/${SCREEN_COMPONENT}/g" "$FILE_PATH"
sed -i "s/SCREEN_NAME/${SCREEN_NAME}/g" "$FILE_PATH" 2>/dev/null || \
  perl -pi -e "s/SCREEN_NAME/${SCREEN_NAME}/g" "$FILE_PATH"

echo -e "${GREEN}✓${NC} Screen component created"

# Create separate styles file if requested
if [[ "$WITH_STYLES" == "true" ]]; then
  echo -e "\n${BLUE}[2/2]${NC} Creating styles file..."
  
  STYLES_PATH="$OUTPUT_DIR/${SCREEN_COMPONENT}.styles.ts"
  cat > "$STYLES_PATH" <<EOF
import { StyleSheet } from 'react-native';

export const styles = StyleSheet.create({
  container: {
    flex: 1,
    padding: 16,
  },
  title: {
    fontSize: 24,
    fontWeight: 'bold',
    marginBottom: 16,
  },
  content: {
    flex: 1,
  },
});
EOF
  echo -e "${GREEN}✓${NC} Styles file created"
fi

# Summary
echo -e "\n${GREEN}═══════════════════════════════════════${NC}"
echo -e "${GREEN}    ✓ Screen Created Successfully!${NC}"
echo -e "${GREEN}═══════════════════════════════════════${NC}"
echo -e "\nScreen: ${GREEN}$SCREEN_COMPONENT${NC}"
echo -e "Type: ${BLUE}$SCREEN_TYPE${NC}"
echo -e "Location: ${BLUE}$FILE_PATH${NC}"

if [[ -n "$FEATURE_NAME" ]]; then
  echo -e "\n${YELLOW}Usage:${NC}"
  echo -e "${BLUE}import { $SCREEN_COMPONENT } from './features/$FEATURE_NAME/screens/$SCREEN_COMPONENT';${NC}"
fi

echo ""
