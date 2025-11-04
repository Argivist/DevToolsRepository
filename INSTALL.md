# Financier Tools - Installation Guide

This guide shows how to set up global commands for Financier tools so you can use them from anywhere in your project.

## Quick Setup

### For PowerShell (Windows)

1. **One-time setup per session:**
   ```powershell
   . .\tools\setup-global-commands.ps1
   ```

2. **Permanent setup (add to PowerShell profile):**
   ```powershell
   # Find your profile location
   $PROFILE
   
   # Edit your profile (creates if doesn't exist)
   notepad $PROFILE
   
   # Add this line (update path to your project):
   . C:\Users\YourName\Documents\DEV\Apps\Financier\tools\setup-global-commands.ps1
   ```

### For Bash/Zsh (Linux/Mac/Git Bash)

1. **One-time setup per session:**
   ```bash
   source ./tools/setup-global-commands.sh
   ```

2. **Permanent setup (add to shell profile):**
   ```bash
   # For Bash - edit ~/.bashrc
   nano ~/.bashrc
   
   # For Zsh - edit ~/.zshrc
   nano ~/.zshrc
   
   # Add this line (update path to your project):
   source ~/Documents/DEV/Apps/Financier/tools/setup-global-commands.sh
   ```

## Usage

Once set up, you can use these commands from **anywhere** in your project:

### Create a Component
```bash
# Navigate to where you want it
cd src/shared/components
create-component Button

# Or from project root
cd /path/to/project
cd src/features/Auth/components
create-component LoginForm
```

### Create a Screen
```bash
cd src/features/Auth/screens
create-screen Login
```

### Create a Hook
```bash
cd src/shared/hooks
create-hook useAuth
```

### Create a Feature
```bash
cd src/features
create-feature Dashboard -d "Main dashboard feature"
```

### Create a README
```bash
cd /path/to/any/subfolder
create-readme
```

## How It Works

The setup scripts:
1. Define shell functions that wrap the actual bash scripts
2. Automatically find your project root (by looking for `tools/tools` directory)
3. Execute the correct script with your current directory as context
4. Work from **any subdirectory** within your project

## Commands Available

| Command | Description | Example |
|---------|-------------|---------|
| `create-component <Name>` | Create a component in current directory | `create-component Button` |
| `create-screen <Name>` | Create a screen in current directory | `create-screen Login` |
| `create-hook <Name>` | Create a hook in current directory | `create-hook useAuth` |
| `create-feature <Name>` | Create a feature in current directory | `create-feature Dashboard` |
| `create-readme` | Generate README in current directory | `create-readme` |

## Options

Each command supports options:

```bash
create-component Button --no-index    # Don't update index.ts
create-feature Auth -d "Auth feature"  # With description
create-readme -s                       # Silent mode
```

Use `--help` with any command to see all options:
```bash
create-component --help
```

## Troubleshooting

**"Command not found"**
- Make sure you sourced/ran the setup script in your current session
- Check that bash is installed and in your PATH

**"Not in a Financier project directory"**
- The scripts look for a `tools/tools` directory to find the project root
- Make sure you're somewhere inside your Financier project

**"Script not found"**
- Ensure all scripts are in `tools/tools/` directory
- Verify scripts have execute permissions: `chmod +x tools/tools/*.bash`

## For New Projects

When using `create-react-project.sh`, the setup scripts are automatically copied to your new project. Just run the setup again in the new project.
