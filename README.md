# @react-native-app-build

> Professional CLI tools for scaffolding React Native (Expo) projects with TypeScript

[![NPM Version](https://img.shields.io/npm/v/@react-native-app-build)](https://www.npmjs.com/package/@react-native-app-build)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Node](https://img.shields.io/node/v/@react-native-app-build)](package.json)
[![GitHub](https://img.shields.io/badge/GitHub-DevToolsRepository-blue)](https://github.com/Argivist/DevToolsRepository/tree/react-app-dev-tool)

A comprehensive suite of command-line tools for rapidly scaffolding React Native applications with Expo, featuring TypeScript support, theme integration, and best-practice project structures.

## Features

✨ **Complete Project Scaffolding** - Generate entire React Native projects with all tooling included  
🎨 **Component Generators** - Create components, screens, and hooks with TypeScript templates  
📦 **Feature Modules** - Scaffold complete feature modules with organized folder structure  
🎯 **Location-Aware** - All commands work from your current directory  
🌈 **Theme Integration** - Auto-generated components include theme context support  
📝 **Interactive README Generator** - Create comprehensive READMEs with templates  
🔧 **Utility Tools** - JSDoc comment generator and more  
🖥️ **Cross-Platform** - Works on Windows (PowerShell), Mac, Linux, and WSL  

## Table of Contents

- [Installation](#installation)
- [Quick Start](#quick-start)
- [Commands](#commands)
  - [create-react-project](#create-react-project)
  - [create-feature](#create-feature)
  - [create-component](#create-component)
  - [create-screen](#create-screen)
  - [create-hook](#create-hook)
  - [create-readme](#create-readme)
  - [add-detail-comment](#add-detail-comment)
- [Project Structure](#project-structure)
- [Templates](#templates)
- [Configuration](#configuration)
- [Contributing](#contributing)
- [License](#license)

## Installation

### Global Installation (Recommended)

Install globally to use commands from anywhere:

```bash
npm install -g @react-native-app-build
```

Or using yarn:

```bash
yarn global add @react-native-app-build
```

### Local Development Installation

Clone and link for development:

```bash
git clone -b react-app-dev-tool https://github.com/Argivist/DevToolsRepository.git
cd DevToolsRepository
npm link
```

**Windows (PowerShell):**
```powershell
.\Install-Tools.ps1
```

**Mac/Linux/WSL:**
```bash
chmod +x install-tools.sh
./install-tools.sh
```

### Verify Installation

```bash
create-feature --help
create-component --help
```

## Quick Start

### Create a New Project

```bash
# Generate a complete React Native (Expo) project
create-react-project

# Follow the interactive prompts
```

### Create a Feature Module

```bash
# Navigate to your features directory
cd src/features

# Create a new feature with complete structure
create-feature Authentication

# Creates:
# Authentication/
#   ├── components/
#   ├── context/
#   ├── hooks/
#   ├── screens/
#   ├── styles/
#   ├── types/
#   └── Readme.md
```

### Create a Component

```bash
# Navigate to your components directory
cd src/shared/components

# Create a new component
create-component Button

# Creates Button.tsx with theme integration
# Updates index.ts with barrel export
```

### Create a Screen

```bash
# Navigate to screens directory
cd src/features/Dashboard/screens

# Create a new screen
create-screen DashboardHome

# Creates DashboardHome.tsx with navigation setup
```

### Create a Custom Hook

```bash
# Navigate to hooks directory
cd src/shared/hooks

# Create a new hook
create-hook useApiCall

# Creates useApiCall.ts with TypeScript template
```

### Generate a README

```bash
# In your project or feature directory
create-readme

# Choose from templates: basic, full, or minimal
# Add badges, sections, and more
```

## Commands

### create-react-project

Scaffolds a complete React Native (Expo) project with TypeScript, theme support, and all dev tools.

**Usage:**
```bash
create-react-project [project-name]
```

**Options:**
- `--help, -h` - Show help message
- `--version, -v` - Show version

**Example:**
```bash
create-react-project MyAwesomeApp
```

**Generated Structure:**
```
MyAwesomeApp/
├── App.tsx
├── package.json
├── tsconfig.json
├── src/
│   ├── features/
│   ├── shared/
│   │   ├── components/
│   │   ├── context/
│   │   ├── hooks/
│   │   └── utils/
│   └── styles/
└── tools/
    ├── bin/
    ├── lib/
    └── templates/
```

---

### create-feature

Generates a complete feature module with organized folder structure.

**Usage:**
```bash
create-feature <FeatureName>
```

**Options:**
- `--help, -h` - Show help message

**Example:**
```bash
cd src/features
create-feature UserProfile
```

**Creates:**
- `components/` - Feature-specific components
- `context/` - Context providers for feature state
- `hooks/` - Custom hooks for feature logic
- `screens/` - Screen components for navigation
- `styles/` - Feature styling
- `types/` - TypeScript type definitions
- `Readme.md` - Feature documentation

---

### create-component

Creates a TypeScript React Native component with theme integration.

**Usage:**
```bash
create-component <ComponentName>
```

**Options:**
- `--help, -h` - Show help message

**Example:**
```bash
cd src/shared/components
create-component CustomButton
```

**Generated Code:**
```typescript
import React from 'react';
import { View, Text, StyleSheet } from 'react-native';
import { useTheme } from '../../context/ThemeContext';

export const CustomButton: React.FC = () => {
  const { theme } = useTheme();
  
  return (
    <View style={[styles.container, { backgroundColor: theme.background }]}>
      <Text style={[styles.text, { color: theme.text }]}>
        CustomButton Component
      </Text>
    </View>
  );
};

const styles = StyleSheet.create({
  container: {
    padding: 16,
  },
  text: {
    fontSize: 16,
  },
});
```

**Features:**
- Automatic barrel export in `index.ts`
- Theme context integration
- TypeScript typing
- StyleSheet boilerplate

---

### create-screen

Generates screen components for React Navigation.

**Usage:**
```bash
create-screen <ScreenName>
```

**Options:**
- `--help, -h` - Show help message

**Example:**
```bash
cd src/features/Dashboard/screens
create-screen AnalyticsDashboard
```

**Generated Code:**
```typescript
import React from 'react';
import { View, Text, StyleSheet } from 'react-native';
import { useTheme } from '../../../shared/context/ThemeContext';

export const AnalyticsDashboard: React.FC = () => {
  const { theme } = useTheme();
  
  return (
    <View style={[styles.container, { backgroundColor: theme.background }]}>
      <Text style={[styles.title, { color: theme.text }]}>
        AnalyticsDashboard Screen
      </Text>
    </View>
  );
};

const styles = StyleSheet.create({
  container: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
  },
  title: {
    fontSize: 24,
    fontWeight: 'bold',
  },
});
```

---

### create-hook

Scaffolds a custom React hook with TypeScript.

**Usage:**
```bash
create-hook <hookName>
```

**Options:**
- `--help, -h` - Show help message

**Example:**
```bash
cd src/shared/hooks
create-hook useFetchData
```

**Generated Code:**
```typescript
import { useState, useEffect } from 'react';

export const useFetchData = () => {
  const [data, setData] = useState<any>(null);
  const [loading, setLoading] = useState<boolean>(true);
  const [error, setError] = useState<Error | null>(null);

  useEffect(() => {
    // Hook logic here
    setLoading(false);
  }, []);

  return {
    data,
    loading,
    error,
  };
};
```

---

### create-readme

Interactive README generator with templates and customization.

**Usage:**
```bash
create-readme [options]
```

**Options:**
- `--help, -h` - Show help message
- `--template <type>` - Template type: basic, full, or minimal
- `--title <title>` - Project title
- `--description <desc>` - Project description

**Interactive Mode:**
```bash
create-readme
# Follow prompts for:
# - Project name
# - Description
# - Template choice
# - Badge selection
# - Section inclusion
```

**Templates:**
- **basic** - Simple README with essential sections
- **full** - Comprehensive README with all sections
- **minimal** - Bare-bones README

**Features:**
- GitHub badges (build status, license, version)
- Auto-generated table of contents
- Installation instructions
- Usage examples
- Contributing guidelines
- License information

---

### add-detail-comment

Adds detailed JSDoc-style comments to code files.

**Usage:**
```bash
add-detail-comment <file.js> [comment]
```

**Example:**
```bash
add-detail-comment src/utils/helper.js "Utility function for data transformation"
```

## Project Structure

Projects generated by `create-react-project` follow this structure:

```
project-name/
├── App.tsx                 # Main application component
├── app.json                # Expo configuration
├── package.json            # Dependencies and scripts
├── tsconfig.json           # TypeScript configuration
├── assets/                 # Images, fonts, etc.
├── src/
│   ├── features/           # Feature modules
│   │   ├── Auth/
│   │   │   ├── components/
│   │   │   ├── context/
│   │   │   ├── hooks/
│   │   │   ├── screens/
│   │   │   ├── styles/
│   │   │   └── types/
│   │   └── Dashboard/
│   ├── shared/             # Shared resources
│   │   ├── components/     # Reusable components
│   │   ├── context/        # Global context providers
│   │   ├── hooks/          # Custom hooks
│   │   ├── types/          # TypeScript definitions
│   │   └── utils/          # Utility functions
│   └── styles/             # Global styles and themes
│       ├── colors.ts
│       └── context/
│           └── ThemeContext.tsx
└── tools/                  # Development tools
    ├── bin/                # Executable scripts
    ├── lib/                # Utility libraries
    └── templates/          # Code templates
```

## Templates

### Component Template

All components use this structure:

```typescript
import React from 'react';
import { View, Text, StyleSheet } from 'react-native';
import { useTheme } from '../context/ThemeContext';

export const ComponentName: React.FC = () => {
  const { theme } = useTheme();
  
  return (
    <View style={[styles.container, { backgroundColor: theme.background }]}>
      <Text style={[styles.text, { color: theme.text }]}>
        Component Content
      </Text>
    </View>
  );
};

const styles = StyleSheet.create({
  container: {
    // styles
  },
  text: {
    // styles
  },
});
```

### Hook Template

```typescript
import { useState, useEffect } from 'react';

export const useHookName = () => {
  const [state, setState] = useState<any>(null);

  useEffect(() => {
    // Effect logic
  }, []);

  return {
    state,
    setState,
  };
};
```

## Configuration

### Customize Templates

Templates are located in the `templates/` directory. You can modify them to match your team's coding standards:

```bash
cd node_modules/@react-native-app-build/templates
# or for local development
cd templates
```

Edit template files:
- `Default_Readme.md` - README template
- Additional templates as needed

### Script Behavior

All scripts use the current working directory as the base path. This means:

```bash
# Creates component in current directory
cd src/shared/components
create-component Button

# Creates feature in current directory
cd src/features
create-feature Settings
```

### Theme Integration

Generated components automatically integrate with the ThemeContext. Ensure your project has:

```typescript
// src/styles/context/ThemeContext.tsx
export const useTheme = () => {
  // Theme hook implementation
};
```

## Contributing

We welcome contributions! Please follow these steps:

### Development Setup

1. **Fork the repository**
2. **Clone your fork:**
   ```bash
   git clone -b react-app-dev-tool https://github.com/Argivist/DevToolsRepository.git
   cd DevToolsRepository
   ```
3. **Create a branch:**
   ```bash
   git checkout -b feature/amazing-feature
   ```
4. **Make your changes**
5. **Test locally:**
   ```bash
   npm link
   create-feature TestFeature
   ```
6. **Commit changes:**
   ```bash
   git commit -m "Add amazing feature"
   ```
7. **Push to GitHub:**
   ```bash
   git push origin feature/amazing-feature
   ```
8. **Open a Pull Request**

### Coding Standards

- Use Bash for scripts (compatibility with Unix/Mac/WSL)
- Include `set -euo pipefail` for error handling
- Add `--help` flag to all commands
- Use color codes for output (GREEN, BLUE, YELLOW, RED)
- Follow existing code structure and patterns
- Add comprehensive comments

### Testing

Before submitting a PR:

```bash
# Test all commands
create-react-project TestApp
cd TestApp
cd src/features
create-feature TestFeature
cd TestFeature/components
create-component TestComponent
cd ../screens
create-screen TestScreen
cd ../hooks
create-hook useTestHook
```

## Troubleshooting

### Command Not Found

If commands aren't recognized after installation:

**Mac/Linux/WSL:**
```bash
# Check if npm global bin is in PATH
npm config get prefix
# Add to PATH if needed
export PATH=$PATH:$(npm config get prefix)/bin
```

**Windows:**
```powershell
# Restart PowerShell after installation
# Or refresh environment variables
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
```

### Permission Issues (Mac/Linux)

```bash
# Make scripts executable
chmod +x bin/*.bash bin/*.sh
```

### npm link Issues

```bash
# Unlink and relink
npm unlink @react-native-app-build
npm link
```

## License

MIT © React Native App Build

See [LICENSE](LICENSE) for details.

---

## Support

- 📧 **Email:** your.email@example.com
- 🐛 **Issues:** [GitHub Issues](https://github.com/Argivist/DevToolsRepository/issues)
- 💬 **Discussions:** [GitHub Discussions](https://github.com/Argivist/DevToolsRepository/discussions)
- 🌿 **Branch:** [react-app-dev-tool](https://github.com/Argivist/DevToolsRepository/tree/react-app-dev-tool)

## Acknowledgments

Built with ❤️ for the React Native community.

Special thanks to:
- React Native team
- Expo team
- TypeScript team
- All contributors

---

**Made with 🚀 by React Native App Build**
