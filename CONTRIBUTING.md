# Contributing to @react-native-app-build

Thank you for your interest in contributing! This document provides guidelines for contributing to this project.

## Development Setup

1. **Fork and Clone**
   ```bash
   git clone -b react-app-dev-tool https://github.com/Argivist/DevToolsRepository.git
   cd DevToolsRepository
   ```

2. **Install Locally**
   ```bash
   npm link
   ```

3. **Verify Installation**
   ```bash
   create-feature --help
   ```

## Project Structure

```
tools/
├── bin/                    # Executable scripts (CLI commands)
├── lib/                    # Utility libraries
├── templates/              # Code generation templates
├── package.json            # Package manifest
└── README.md               # Documentation
```

## Making Changes

### Adding a New Generator

1. Create the script in `bin/`:
   ```bash
   cd bin
   touch create-your-feature.bash
   chmod +x create-your-feature.bash
   ```

2. Follow the existing script pattern:
   ```bash
   #!/usr/bin/env bash
   set -euo pipefail
   
   # Color codes
   GREEN='\033[0;32m'
   BLUE='\033[0;34m'
   YELLOW='\033[1;33m'
   RED='\033[0;31m'
   NC='\033[0m'
   
   # Get directories
   SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
   WORK_DIR="$(pwd)"
   
   # Help function
   show_help() {
     cat << EOF
   Usage: create-your-feature <name>
   
   Description of what it does
   EOF
   }
   
   # Main logic
   # ...
   ```

3. Add to `package.json`:
   ```json
   {
     "bin": {
       "create-your-feature": "./bin/create-your-feature.bash"
     }
   }
   ```

4. Update documentation in `README.md`

### Modifying Existing Generators

1. Edit the script in `bin/`
2. Test thoroughly
3. Update documentation if behavior changes

### Adding Templates

1. Add template files to `templates/`
2. Reference from generator scripts using `SCRIPT_DIR`
3. Document template structure

## Coding Standards

### Bash Scripts

- **Shebang**: Use `#!/usr/bin/env bash`
- **Error handling**: Always include `set -euo pipefail`
- **Variables**: 
  - Use `UPPER_CASE` for constants
  - Use `${VAR}` syntax for variable expansion
- **Functions**: Define before use
- **Comments**: Add comments for complex logic
- **Colors**: Use defined color codes for consistent output
- **Help**: Every script must have `--help` flag

**Example:**
```bash
#!/usr/bin/env bash
set -euo pipefail

# Color codes
GREEN='\033[0;32m'
NC='\033[0m'

# Constants
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORK_DIR="$(pwd)"

# Show help
show_help() {
  cat << EOF
Usage: create-something <name>
EOF
}

# Parse arguments
if [[ "$#" -eq 0 ]] || [[ "$1" == "--help" ]] || [[ "$1" == "-h" ]]; then
  show_help
  exit 0
fi

NAME="$1"

# Main logic
echo -e "${GREEN}✓ Created ${NAME}${NC}"
```

### JavaScript/Node.js Files

- Use Node.js built-in modules when possible
- Follow ES6+ standards
- Add JSDoc comments
- Handle errors gracefully

### Documentation

- Keep README.md up to date
- Add examples for new features
- Update CHANGELOG.md for all changes
- Use clear, concise language
- Include code samples

## Testing

Before submitting a PR, test all affected commands:

```bash
# Test basic functionality
cd /tmp
mkdir test-project
cd test-project

# Initialize a minimal structure
mkdir -p src/features
mkdir -p src/shared/components
mkdir -p src/shared/hooks

# Test each generator
cd src/features
create-feature TestFeature

cd TestFeature/components
create-component TestComponent

cd ../screens
create-screen TestScreen

cd ../hooks
create-hook useTestHook

# Verify generated files
cat TestComponent.tsx
cat TestScreen.tsx
cat useTestHook.ts
```

## Pull Request Process

1. **Create a Branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Make Changes**
   - Follow coding standards
   - Test thoroughly
   - Update documentation

3. **Commit**
   ```bash
   git add .
   git commit -m "feat: Add your feature description"
   ```

   Use conventional commit messages:
   - `feat:` - New feature
   - `fix:` - Bug fix
   - `docs:` - Documentation changes
   - `refactor:` - Code refactoring
   - `test:` - Test additions/changes
   - `chore:` - Maintenance tasks

4. **Push**
   ```bash
   git push origin feature/your-feature-name
   ```

5. **Create Pull Request**
   - Provide clear description
   - Reference any related issues
   - Include testing steps
   - Add screenshots if applicable

## Release Process

For maintainers:

1. **Update Version**
   ```bash
   npm version patch|minor|major
   ```

2. **Update CHANGELOG.md**
   - Add new version section
   - List all changes
   - Credit contributors

3. **Commit and Tag**
   ```bash
   git add .
   git commit -m "chore: Release v1.x.x"
   git tag v1.x.x
   git push origin main --tags
   ```

4. **Publish to npm**
   ```bash
   npm publish
   ```

## Questions?

- Open an issue on GitHub
- Tag with `question` label
- Provide as much context as possible

## Code of Conduct

- Be respectful and inclusive
- Provide constructive feedback
- Help others learn and grow
- Follow project guidelines

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

---

Thank you for contributing! 🎉
