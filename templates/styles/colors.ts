// colors.ts

import { Appearance } from 'react-native';

const colorScheme = Appearance.getColorScheme();

export const lightColors = {
  text: {
    50: '#f2f2f2',
    100: '#e6e6e6',
    200: '#cccccc',
    300: '#b3b3b3',
    400: '#999999',
    500: '#808080',
    600: '#666666',
    700: '#4d4d4d',
    800: '#333333',
    900: '#1a1a1a',
    950: '#0d0d0d',
  },
  background: {
    50: '#f9fcff',
    100: '#f3f6f8',
    200: '#e6edf0',
    300: '#d9e3e8',
    400: '#ccd9df',
    500: '#c0d0d6',
    600: '#9aa6aa',
    700: '#737c80',
    800: '#4d5256',
    900: '#26292b',
    950: '#121314',
  },
  primary: {
    50: '#e6faff',
    100: '#ccefff',
    200: '#99dfff',
    300: '#66ceff',
    400: '#33beff',
    500: '#00aeff',
    600: '#008bcc',
    700: '#006899',
    800: '#004666',
    900: '#002333',
    950: '#00111a',
  },
  secondary: {
    50: '#fff5e6',
    100: '#ffeacc',
    200: '#ffd699',
    300: '#ffc266',
    400: '#ffad33',
    500: '#ff9900',
    600: '#cc7a00',
    700: '#995c00',
    800: '#663d00',
    900: '#331f00',
    950: '#1a0f00',
  },
  accent: {
    50: '#e9fff4',
    100: '#c1ffdf',
    200: '#8affc3',
    300: '#52ffa7',
    400: '#1aff8a',
    500: '#00e673',
    600: '#00b35b',
    700: '#008044',
    800: '#004d2c',
    900: '#002a19',
    950: '#00140c',
  },
};

// Dark mode just inverts the general feel
export const darkColors = {
  text: lightColors.text,
  background: {
    50: '#0d0d0d',
    100: '#1a1a1a',
    200: '#333333',
    300: '#4d4d4d',
    400: '#666666',
    500: '#808080',
    600: '#999999',
    700: '#b3b3b3',
    800: '#cccccc',
    900: '#e6e6e6',
    950: '#f2f2f2',
  },
  primary: lightColors.primary,
  secondary: lightColors.secondary,
  accent: lightColors.accent,
};

// Semantic mapping
const base = colorScheme === 'dark' ? darkColors : lightColors;

export const semantic = {
  buttonBg: base.primary[500],
  buttonText: base.text[50],
  cardBg: base.background[100],
  cardBorder: base.background[300],
  inputBg: base.background[50],
  inputBorder: base.background[300],
  success: base.accent[500],
  warning: base.secondary[400],
  error: '#FF4D4F',
  info: base.primary[400],
  divider: base.background[200],
  shadow: base.background[900],
};

export const colors = { ...base, ...semantic };

export type Shade = '50' | '100' | '200' | '300' | '400' | '500' | '600' | '700' | '800' | '900' | '950';
export type ColorCategory = keyof typeof lightColors;

export const getColorShade = (colorCategory: ColorCategory, shade: Shade): string => {
  return colors[colorCategory][shade];
};


// colors.ts

// import { Appearance } from 'react-native';

// const colorScheme = Appearance.getColorScheme();

// export const lightColors = {
//   text: {
//     50: '#f2f2f2',
//     100: '#e6e6e6',
//     200: '#cccccc',
//     300: '#b3b3b3',
//     400: '#999999',
//     500: '#808080',
//     600: '#666666',
//     700: '#4d4d4d',
//     800: '#333333',
//     900: '#1a1a1a',
//     950: '#0d0d0d',
//   },
//   background: {
//     50: '#f2f2f2',
//     100: '#e6e6e6',
//     200: '#cccccc',
//     300: '#b3b3b3',
//     400: '#999999',
//     500: '#808080',
//     600: '#666666',
//     700: '#4d4d4d',
//     800: '#333333',
//     900: '#1a1a1a',
//     950: '#0d0d0d',
//   },
//   primary: {
//     50: '#e5fffc',
//     100: '#ccfffa',
//     200: '#99fff5',
//     300: '#66fff0',
//     400: '#33ffeb',
//     500: '#00ffe6',
//     600: '#00ccb8',
//     700: '#00998a',
//     800: '#00665c',
//     900: '#00332e',
//     950: '#001a17',
//   },
//   secondary: {
//     50: '#edf7ee',
//     100: '#dcefdc',
//     200: '#b8e0b9',
//     300: '#95d097',
//     400: '#71c174',
//     500: '#4eb151',
//     600: '#3e8e41',
//     700: '#2f6a31',
//     800: '#1f4720',
//     900: '#102310',
//     950: '#081208',
//   },
//   accent: {
//     50: '#fff9e5',
//     100: '#fff2cc',
//     200: '#ffe699',
//     300: '#ffd966',
//     400: '#ffcc33',
//     500: '#ffbf00',
//     600: '#cc9900',
//     700: '#997300',
//     800: '#664d00',
//     900: '#332600',
//     950: '#1a1300',
//   },
// };

// export const darkColors = {
//   text: {
//     50: '#0d0d0d',
//     100: '#1a1a1a',
//     200: '#333333',
//     300: '#4d4d4d',
//     400: '#666666',
//     500: '#808080',
//     600: '#999999',
//     700: '#b3b3b3',
//     800: '#cccccc',
//     900: '#e6e6e6',
//     950: '#f2f2f2',
//   },
//   background: {
//     50: '#0d0d0d',
//     100: '#1a1a1a',
//     200: '#333333',
//     300: '#4d4d4d',
//     400: '#666666',
//     500: '#808080',
//     600: '#999999',
//     700: '#b3b3b3',
//     800: '#cccccc',
//     900: '#e6e6e6',
//     950: '#f2f2f2',
//   },
//   primary: {
//     50: '#001a17',
//     100: '#00332e',
//     200: '#00665c',
//     300: '#00998a',
//     400: '#00ccb8',
//     500: '#00ffe6',
//     600: '#33ffeb',
//     700: '#66fff0',
//     800: '#99fff5',
//     900: '#ccfffa',
//     950: '#e5fffc',
//   },
//   secondary: {
//     50: '#081208',
//     100: '#102310',
//     200: '#1f4720',
//     300: '#2f6a31',
//     400: '#3e8e41',
//     500: '#4eb151',
//     600: '#71c174',
//     700: '#95d097',
//     800: '#b8e0b9',
//     900: '#dcefdc',
//     950: '#edf7ee',
//   },
//   accent: {
//     50: '#1a1300',
//     100: '#332600',
//     200: '#664d00',
//     300: '#997300',
//     400: '#cc9900',
//     500: '#ffbf00',
//     600: '#ffcc33',
//     700: '#ffd966',
//     800: '#ffe699',
//     900: '#fff2cc',
//     950: '#fff9e5',
//   },
// };

// // Export theme depending on user preference
// export const colors = colorScheme === 'dark' ? darkColors : lightColors;

// export type Shade = '50' | '100' | '200' | '300' | '400' | '500' | '600' | '700' | '800' | '900' | '950';
// export type ColorCategory = 'text' | 'background' | 'primary' | 'secondary' | 'accent';

// export const getColorShade = (colorCategory: ColorCategory, shade: Shade): string => {
//   return colors[colorCategory][shade];
// };