#!/usr/bin/env bash
# create-hook.bash
# Usage: create-hook.bash useThing [--help]
# Scaffolds a reusable React hook (TypeScript) in current directory

set -euo pipefail

WORK_DIR="$(pwd)"

GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

show_usage() {
  cat <<'USAGE'
Create Hook

USAGE:
  create-hook.bash useThing [OPTIONS]

OPTIONS:
  -h, --help     Show this help

EXAMPLE:
  cd src/shared/hooks
  create-hook.bash useAuth
  
  cd src/features/Auth/hooks
  create-hook.bash useLogin

NOTE:
  Run this from the directory where you want the hook created.

USAGE
  exit 0
}

if [[ $# -lt 1 ]]; then
  echo "Hook name required"
  show_usage
fi

HOOK_NAME="$1"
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

HOOK_FILE="$WORK_DIR/${HOOK_NAME}.ts"

if [[ -f "$HOOK_FILE" ]]; then
  echo -e "${YELLOW}Warning:${NC} $HOOK_FILE already exists — aborting." >&2
  exit 1
fi

cat > "$HOOK_FILE" <<EOF
import { useState, useEffect } from 'react';

export const ${HOOK_NAME} = () => {
  const [state, setState] = useState<any>(null);

  useEffect(() => {
    // TODO: add logic
  }, []);

  return { state, setState };
};

export default ${HOOK_NAME};
EOF

echo -e "${GREEN}✓${NC} Created $HOOK_FILE in $WORK_DIR"
echo -e "\n${BLUE}Next steps:${NC}"
echo "  - Add implementation and types"
echo "  - Import: import { ${HOOK_NAME} } from '<relative-path>'"

exit 0
