// @ts-nocheck
const React = require('react');
const renderer = require('react-test-renderer');
const { ThemeProvider, useTheme } = require('../ThemeContext');

// A small consumer component that renders the current mode and a sample color value.
const Consumer = () => {
  const { mode, theme } = useTheme();
  return React.createElement(React.Fragment, null, `${mode}:${theme.text[50]}`);
};

test('ThemeProvider supplies mode and theme to consumers', () => {
  const tree = renderer.create(
    React.createElement(ThemeProvider, null, React.createElement(Consumer))
  ).toJSON();

  // toJSON for a text-only render returns a string
  const text = typeof tree === 'string' ? tree : (tree && tree.children ? tree.children.join('') : '');
  expect(text).toBeTruthy();
  expect(text).toContain('system'); // default mode is 'system'
  expect(text).toMatch(/#(?:[0-9a-fA-F]{3}){1,2}/); // includes at least one hex color
});
