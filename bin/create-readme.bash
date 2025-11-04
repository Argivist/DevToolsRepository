#!/usr/bin/env bash
# ReadMe_Maker.bash
# Interactive README generator with templates and customization options.
# Usage:
#   ./tools/create-readme.bash [OPTIONS] [ARGS...]
#
# Options:
#   -s, --no-prompt       Non-interactive mode (use defaults/provided args)
#   -h, --help            Show this help message
#   -t, --template NAME   Use a template (basic|full|minimal)
#
# Positional Args (optional):
#   [title] [description] [installation] [usage] [contributing] [license] [author] [repo]
#
# For multi-line fields (description, installation, usage, contributing)
# end input with a single line containing a single dot: .

set -euo pipefail

# Default values
DEFAULT_INSTALLATION="npm install"
DEFAULT_USAGE="npm start"
DEFAULT_CONTRIBUTING="Contributions are welcome! Please open an issue or submit a pull request."
DEFAULT_LICENSE="MIT"

# Show help
show_help() {
  cat << 'HELP'
README Generator - Interactive tool for creating comprehensive README files

USAGE:
  ./tools/create-readme.bash [OPTIONS] [ARGS...]

OPTIONS:
  -s, --no-prompt       Non-interactive mode (use defaults)
  -h, --help            Display this help message
  -t, --template NAME   Use a template: basic|full|minimal (default: full)

POSITIONAL ARGUMENTS (all optional):
  title                 Project title
  description           Project description (multi-line)
  installation          Installation instructions (multi-line)
  usage                 Usage details (multi-line)
  contributing          Contributing guidelines (multi-line)
  license               License type (e.g., MIT, Apache-2.0)
  author                Author name and email
  repo                  Repository URL

EXAMPLES:
  # Interactive mode
  ./tools/create-readme.bash

  # Non-interactive with title only
  ./tools/create-readme.bash -s "My Project"

  # Use minimal template
  ./tools/create-readme.bash -t minimal

  # Full non-interactive
  ./tools/create-readme.bash -s "MyApp" "A cool app" "npm install" "npm start"

HELP
  exit 0
}

# parse flags
NO_PROMPT=false
TEMPLATE="full"
POSITIONAL=()
for arg in "$@"; do
  case "$arg" in
    -h|--help)
      show_help
      ;;
    -s|--no-prompt|-no-prompt)
      NO_PROMPT=true
      ;;
    -t|--template)
      shift
      TEMPLATE="${1:-full}"
      ;;
    *)
      POSITIONAL+=("$arg")
      ;;
  esac
done
# restore positional params to only non-flag args
set -- "${POSITIONAL[@]}"

ROOT_DIR=$(pwd)
OUT_FILE="$ROOT_DIR/README.md"

read_multiline() {
  local prompt="$1"
  echo "$prompt (end with a single '.' on its own line):"
  local line
  local out=""
  while IFS= read -r line; do
    if [[ "$line" == "." ]]; then
      break
    fi
    out+="$line\n"
  done
  # strip trailing newline
  printf "%s" "$out"
}

ask_if_empty() {
  local varname="$1"
  local prompt="$2"
  local is_multiline="$3"
  local default="${4:-}"
  local val
  val="${!varname:-}"
  if [[ -z "$val" ]]; then
    if [[ "$NO_PROMPT" == "true" ]]; then
      # Use default value in non-interactive mode
      val="$default"
    else
      if [[ "$is_multiline" == "true" ]]; then
        if [[ -n "$default" ]]; then
          echo "(Default: $default)"
        fi
        val=$(read_multiline "$prompt")
        # Use default if user provided nothing
        if [[ -z "$val" && -n "$default" ]]; then
          val="$default"
        fi
      else
        local prompt_text="$prompt"
        if [[ -n "$default" ]]; then
          prompt_text="$prompt [$default]"
        fi
        read -r -p "$prompt_text: " val
        # Use default if user just pressed enter
        if [[ -z "$val" && -n "$default" ]]; then
          val="$default"
        fi
      fi
    fi
  fi
  # export back to caller variable name
  printf -v "$varname" "%s" "$val"
}

# Positional args -> variables
TITLE="${1:-}"
DESCRIPTION="${2:-}"
INSTALLATION="${3:-}"
USAGE="${4:-}"
CONTRIBUTING="${5:-}"
LICENSE="${6:-}"
AUTHOR="${7:-}"
REPO="${8:-}"

# Try to infer project name from directory if title is empty
if [[ -z "$TITLE" && "$NO_PROMPT" == "false" ]]; then
  DEFAULT_TITLE=$(basename "$ROOT_DIR")
else
  DEFAULT_TITLE=""
fi

echo "=== README Generator ==="
echo "Template: $TEMPLATE"
echo

ask_if_empty TITLE "Project title" false "$DEFAULT_TITLE"
ask_if_empty DESCRIPTION "Project description" true ""
ask_if_empty INSTALLATION "Installation instructions" true "$DEFAULT_INSTALLATION"
ask_if_empty USAGE "Usage details" true "$DEFAULT_USAGE"

# Only ask for these if using full template
if [[ "$TEMPLATE" == "full" ]]; then
  ask_if_empty CONTRIBUTING "Contributing guidelines" true "$DEFAULT_CONTRIBUTING"
  ask_if_empty LICENSE "License" false "$DEFAULT_LICENSE"
  ask_if_empty AUTHOR "Author (Name <email>)" false ""
  ask_if_empty REPO "Repository URL (optional)" false ""
fi

echo
echo "Will write README to: $OUT_FILE"
if [[ -f "$OUT_FILE" ]]; then
  if [[ "$NO_PROMPT" == "true" ]]; then
    echo "README.md exists — overwriting because --no-prompt was specified."
  else
    read -r -p "README.md already exists — overwrite? (y/N) " yn
    case "$yn" in
      [Yy]*) ;;
      *) echo "Aborted."; exit 1 ;;
    esac
  fi
fi

# Generate README based on template
generate_readme() {
  cat > "$OUT_FILE" <<EOF
# $TITLE

${DESCRIPTION}
EOF

  # Add badges if repo is provided
  if [[ -n "$REPO" && "$TEMPLATE" == "full" ]]; then
    # Extract GitHub username and repo name if it's a GitHub URL
    if [[ "$REPO" =~ github\.com[/:](.*) ]]; then
      GITHUB_PATH="${BASH_REMATCH[1]%.git}"
      cat >> "$OUT_FILE" <<EOF

[![Repository](https://img.shields.io/badge/repo-GitHub-blue)]($REPO)
![License](https://img.shields.io/github/license/$GITHUB_PATH)
![Last Commit](https://img.shields.io/github/last-commit/$GITHUB_PATH)

EOF
    fi
  fi

  # Table of Contents for full template
  if [[ "$TEMPLATE" == "full" ]]; then
    cat >> "$OUT_FILE" <<EOF

## Table of Contents

- [Installation](#installation)
- [Usage](#usage)
- [Contributing](#contributing)
- [License](#license)

EOF
  fi

  # Installation section
  if [[ -n "$INSTALLATION" ]]; then
    cat >> "$OUT_FILE" <<EOF

## Installation

${INSTALLATION}

EOF
  fi

  # Usage section
  if [[ -n "$USAGE" ]]; then
    cat >> "$OUT_FILE" <<EOF

## Usage

${USAGE}

EOF
  fi

  # Contributing section (full template only)
  if [[ "$TEMPLATE" == "full" && -n "$CONTRIBUTING" ]]; then
    cat >> "$OUT_FILE" <<EOF

## Contributing

${CONTRIBUTING}

EOF
  fi

  # License section (full template only)
  if [[ "$TEMPLATE" == "full" && -n "$LICENSE" ]]; then
    cat >> "$OUT_FILE" <<EOF

## License

This project is licensed under the ${LICENSE} License.

EOF
  fi

  # Repository link
  if [[ -n "$REPO" ]]; then
    printf "\n---\n\n**Repository**: %s\n" "$REPO" >> "$OUT_FILE"
  fi

  # Author attribution
  if [[ -n "$AUTHOR" ]]; then
    printf "\n_Authored by %s_\n" "$AUTHOR" >> "$OUT_FILE"
  fi

  # Footer
  if [[ "$TEMPLATE" == "full" ]]; then
    printf "\n\n---\n\n_Generated on %s_\n" "$(date +"%B %d, %Y")" >> "$OUT_FILE"
  fi
}

generate_readme

echo "✓ README.md created successfully at $OUT_FILE"
echo "  Template: $TEMPLATE"
echo "  Sections: Title, Description, Installation, Usage"
if [[ "$TEMPLATE" == "full" ]]; then
  echo "           Contributing, License, Author, Repository"
fi

exit 0
