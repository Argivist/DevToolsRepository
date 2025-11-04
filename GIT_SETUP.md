# Git Setup Instructions

## Push to GitHub Repository

This package is configured to be pushed to:
- **Repository:** https://github.com/Argivist/DevToolsRepository.git
- **Branch:** `react-app-dev-tool`

## Initial Setup & Push

### 1. Initialize Git (if not already done)

```bash
cd c:\Users\hutto\Documents\DEV\Apps\Financier\tools
git init
```

### 2. Configure Remote

```bash
git remote add origin https://github.com/Argivist/DevToolsRepository.git
```

### 3. Create and Switch to Branch

```bash
git checkout -b react-app-dev-tool
```

### 4. Add All Files

```bash
git add .
```

### 5. Commit

```bash
git commit -m "Initial commit: React Native App Build tools v1.0.0"
```

### 6. Push to GitHub

```bash
git push -u origin react-app-dev-tool
```

## Subsequent Updates

After making changes:

```bash
git add .
git commit -m "Your commit message"
git push
```

## Clone Instructions (for others)

To clone this specific branch:

```bash
git clone -b react-app-dev-tool https://github.com/Argivist/DevToolsRepository.git
cd DevToolsRepository
npm link
```

## Branch Structure

This package lives on the `react-app-dev-tool` branch of the DevToolsRepository.

```
DevToolsRepository/
├── main (or master)              # Main repository branch
└── react-app-dev-tool            # This package (React Native App Build)
```

## Quick Commands Reference

| Action | Command |
|--------|---------|
| Check status | `git status` |
| View changes | `git diff` |
| Add files | `git add .` |
| Commit | `git commit -m "message"` |
| Push | `git push` |
| Pull latest | `git pull` |
| View branches | `git branch -a` |
| Switch branch | `git checkout react-app-dev-tool` |

## Repository Links

- **Repository:** https://github.com/Argivist/DevToolsRepository
- **Branch:** https://github.com/Argivist/DevToolsRepository/tree/react-app-dev-tool
- **Issues:** https://github.com/Argivist/DevToolsRepository/issues
- **Discussions:** https://github.com/Argivist/DevToolsRepository/discussions

## Notes

- This is a dedicated branch for the React Native App Build tools
- The main repository may contain other dev tools on different branches
- Always work on the `react-app-dev-tool` branch for this package
- Before pushing, ensure all tests pass and documentation is updated
