# Quick Reference - @react-native-app-build

## Installation

```bash
npm install -g @react-native-app-build
# or
npm link  # for local development
```

## Commands

| Command | Description | Usage |
|---------|-------------|-------|
| `create-react-project` | Scaffold complete RN project | `create-react-project MyApp` |
| `create-feature` | Generate feature module | `cd src/features; create-feature Auth` |
| `create-component` | Create component | `cd src/shared/components; create-component Button` |
| `create-screen` | Create screen | `cd src/features/Auth/screens; create-screen Login` |
| `create-hook` | Create custom hook | `cd src/shared/hooks; create-hook useFetch` |
| `create-readme` | Generate README | `create-readme` |
| `add-detail-comment` | Add JSDoc comment | `add-detail-comment file.js "Description"` |

## Common Workflows

### Starting a New Project
```bash
create-react-project MyApp
cd MyApp
npm install
npx expo start
```

### Adding a Feature
```bash
cd src/features
create-feature UserProfile
cd UserProfile/components
create-component ProfileCard
cd ../screens
create-screen ProfileDetails
cd ../hooks
create-hook useUserData
```

### Adding Shared Components
```bash
cd src/shared/components
create-component CustomButton
create-component LoadingSpinner
```

## File Structure Reference

```
project/
├── src/
│   ├── features/          # Feature modules
│   │   └── FeatureName/
│   │       ├── components/
│   │       ├── context/
│   │       ├── hooks/
│   │       ├── screens/
│   │       ├── styles/
│   │       └── types/
│   ├── shared/            # Shared resources
│   │   ├── components/
│   │   ├── context/
│   │   ├── hooks/
│   │   ├── types/
│   │   └── utils/
│   └── styles/            # Global styles
└── tools/                 # Dev tools (this package)
```

## Tips

- All commands work from your **current directory**
- Components auto-include theme integration
- `index.ts` barrel exports auto-generated for components
- Use `--help` flag on any command for details
- Scripts are location-aware, no hardcoded paths

## Help

```bash
create-feature --help
create-component --help
create-screen --help
create-hook --help
create-readme --help
```

## Uninstall

```bash
npm uninstall -g @react-native-app-build
# or for local link
npm unlink
```
