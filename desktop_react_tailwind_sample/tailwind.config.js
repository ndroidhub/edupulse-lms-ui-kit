/** @type {import('tailwindcss').Config} */
export default {
  darkMode: 'class',
  content: ['./index.html', './src/**/*.{js,ts,jsx,tsx}'],
  theme: {
    extend: {
      colors: {
        canvas: { light: '#F5F6F8', dark: '#0B1120' },
        surface: { light: '#FFFFFF', dark: '#131C31' },
        mint: { surface: '#D8F8B8', accent: '#4ADE80', ink: '#14532D' },
        sky: { surface: '#DCEEFF', accent: '#3B82F6', ink: '#1E3A8A' },
        pink: { surface: '#F9E2F4', accent: '#EC4899', ink: '#831843' },
      },
      borderRadius: {
        bento: '24px',
      },
    },
  },
  plugins: [],
};
