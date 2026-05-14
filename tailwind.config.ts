import type { Config } from "tailwindcss";

const config: Config = {
  content: [
    "./src/pages/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/components/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/app/**/*.{js,ts,jsx,tsx,mdx}",
  ],
  theme: {
    extend: {
      fontFamily: {
        sans: ["Pretendard", "system-ui", "sans-serif"],
      },
      colors: {
        brand: {
          50:  "#f0f7ff",
          100: "#ddeeff",
          200: "#b3d9ff",
          300: "#6db8ff",
          400: "#2196f3",
          500: "#0a7ade",
          600: "#005fb5",
          700: "#004a8f",
        },
      },
      animation: {
        "float-across": "floatAcross 12s linear infinite",
        "fade-in": "fadeIn 0.4s ease",
        "slide-up": "slideUp 0.3s ease",
      },
      keyframes: {
        floatAcross: {
          "0%":   { transform: "translateX(100vw)" },
          "100%": { transform: "translateX(-120%)" },
        },
        fadeIn: {
          "0%":   { opacity: "0" },
          "100%": { opacity: "1" },
        },
        slideUp: {
          "0%":   { opacity: "0", transform: "translateY(8px)" },
          "100%": { opacity: "1", transform: "translateY(0)" },
        },
      },
    },
  },
  plugins: [],
};
export default config;
