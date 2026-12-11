import type { Config } from "tailwindcss";

const config: Config = {
  content: [
    "./app/**/*.{js,ts,jsx,tsx,mdx}",
    "./components/**/*.{js,ts,jsx,tsx,mdx}",
  ],
  theme: {
    extend: {
      fontFamily: {
        sans: ["Inter", "sans-serif"],
      },
      colors: {
        brand: {
          900: "#0B2536",
          800: "#0F354D",
          700: "#134E6F",
          600: "#0D9488",
          500: "#14B8A6",
        },
        ctb: {
          DEFAULT: "#B91C1C",
          light: "#FEE2E2",
          dark: "#7F1D1D",
        },
        priv: {
          DEFAULT: "#1D4ED8",
          light: "#DBEAFE",
          dark: "#1E3A8A",
        },
        saffron: {
          DEFAULT: "#D97706",
          light: "#FEF3C7",
        },
      },
    },
  },
  plugins: [],
};

export default config;
