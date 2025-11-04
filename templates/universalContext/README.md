# Context Provider Pattern

This folder contains the universal context provider setup for the app.

## How it works

- All context providers (such as `ThemeProvider`) are added to the `Providers` array in `UniversalProvider.tsx`.
- The `ContextProvider` component automatically wraps your app's children with each provider in the array.
- The `UniversalProvider` is the single entry point for all context providers—use it at the root of your app.

## Adding a new context provider

1. Import your new provider at the top of `UniversalProvider.tsx`.
2. Add it to the `Providers` array:

```tsx
import { MyNewProvider } from '...';

const Providers = [ThemeProvider, MyNewProvider];
```

That's it! The app will now be wrapped with all providers in the order they appear in the array.

## Usage

 Used in the [`App.tsx`](../../../App.tsx) in root

```tsx
import { UniversalProvider } from './shared/context/UniversalProvider';

export default function App() {
  return (
    <UniversalProvider>
      {/* your app components here */}
    </UniversalProvider>
  );
}
```

## Notes

- Providers are applied in the order they appear in the array (first = outermost).
- This pattern keeps your root component clean and makes it easy to add or remove providers.
