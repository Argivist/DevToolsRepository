// ThemeContext.tsx
import React, { createContext, useContext, useEffect, useState, ReactNode } from 'react';
import { Appearance } from 'react-native';
import { lightColors, darkColors } from './../colors';

// Local simple ThemeMode type (colors.ts does not export ThemeMode)
type ThemeMode = 'light' | 'dark' | 'system';

interface ThemeContextProps {
  theme: typeof lightColors;
  mode: ThemeMode;
  setMode: React.Dispatch<React.SetStateAction<ThemeMode>>;
}

// Use undefined default and throw in hook for clearer errors when provider is missing.
const ThemeContext = createContext<ThemeContextProps | undefined>(undefined);

export const ThemeProvider = ({ children }: { children: ReactNode }) => {
  const [mode, setMode] = useState<ThemeMode>('system');
  const [scheme, setScheme] = useState<'light' | 'dark'>(() => Appearance.getColorScheme() ?? 'light');

  useEffect(() => {
    const sub = Appearance.addChangeListener(({ colorScheme }) => {
      setScheme(colorScheme ?? 'light');
    });
    return () => sub.remove();
  }, []);

  const theme =
    mode === 'system'
      ? scheme === 'dark'
        ? darkColors
        : lightColors
      : mode === 'dark'
      ? darkColors
      : lightColors;

  return (
    <ThemeContext.Provider value={{ theme, mode, setMode }}>{children}</ThemeContext.Provider>
  );
};

export const useTheme = (): ThemeContextProps => {
  const ctx = useContext(ThemeContext);
  if (!ctx) throw new Error('useTheme must be used within a ThemeProvider');
  return ctx;
};