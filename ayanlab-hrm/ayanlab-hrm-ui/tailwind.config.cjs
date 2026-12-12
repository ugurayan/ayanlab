/** @type {import('tailwindcss').Config} */
// Colors are CSS-variable driven so the whole app re-skins when
// <html data-theme="dark"> is set. Raw palettes live in src/theme/palettes.css
// (generated), semantic tokens in src/theme/tokens.css.
const v = (name) => `rgb(var(--c-${name}) / <alpha-value>)`;
const family = (name, shades) =>
  Object.fromEntries(shades.map((s) => [s, v(`${name}-${s}`)]));

const SHADES = [50, 100, 200, 300, 400, 500, 600, 700, 800, 900];
const NEUTRAL = [...SHADES, 950];
const ACCENT_FAMILIES = [
  "red", "rose", "orange", "amber", "yellow", "green", "emerald",
  "blue", "indigo", "sky", "purple", "fuchsia"
];

module.exports = {
  content: ["./index.html", "./src/**/*.{ts,tsx}"],
  theme: {
    extend: {
      colors: {
        slate: family("slate", NEUTRAL),
        gray: family("gray", NEUTRAL),
        ...Object.fromEntries(ACCENT_FAMILIES.map((f) => [f, family(f, SHADES)])),

        // Brand + app surfaces
        brand: {
          DEFAULT: v("brand"),
          hover: v("brand-hover"),
          soft: v("brand-soft"),
          ring: v("brand-ring")
        },
        action: {
          DEFAULT: v("action"),
          hover: v("action-hover")
        },
        accent: v("accent"),
        ink: {
          DEFAULT: v("ink"),
          muted: v("ink-muted"),
          subtle: v("ink-subtle")
        },
        line: v("line"),
        surface: v("surface"),
        canvas: v("canvas"),
        overlay: v("overlay"),

        // Stitch semantic palette (theme-aware)
        primary: {
          DEFAULT: v("primary"),
          container: v("primary-container"),
          fixed: v("primary-fixed"),
          inverse: v("primary-inverse")
        },
        secondary: {
          DEFAULT: v("secondary"),
          container: v("secondary-container"),
          "on-container": v("secondary-on-container")
        },
        tertiary: {
          DEFAULT: v("tertiary"),
          container: v("tertiary-container"),
          "on-container": v("tertiary-on-container")
        },
        success: {
          DEFAULT: v("success"),
          container: v("success-container"),
          "on-container": v("success-on-container")
        },
        warning: {
          DEFAULT: v("warning"),
          container: v("warning-container"),
          "on-container": v("warning-on-container")
        },
        error: {
          DEFAULT: v("error"),
          container: v("error-container"),
          "on-container": v("error-on-container")
        },
        "on-primary": v("on-primary"),
        "on-success": v("on-success"),
        "on-warning": v("on-warning"),
        "on-error": v("on-error"),
        "surface-bright": v("surface-bright"),
        "surface-dim": v("surface-dim"),
        "surface-container-lowest": v("surface-container-lowest"),
        "surface-container-low": v("surface-container-low"),
        "surface-container": v("surface-container"),
        "surface-container-high": v("surface-container-high"),
        "surface-container-highest": v("surface-container-highest"),
        "on-surface-variant": v("on-surface-variant"),
        outline: v("outline"),
        "outline-variant": v("outline-variant"),
        "inverse-surface": v("inverse-surface"),
        "inverse-on-surface": v("inverse-on-surface")
      },
      fontFamily: {
        display: ['"Red Hat Text"', "ui-sans-serif", "system-ui", "sans-serif"],
        headline: ['"Red Hat Text"', "ui-sans-serif", "system-ui", "sans-serif"],
        title: ['"Instrument Sans"', "ui-sans-serif", "system-ui", "sans-serif"],
        body: ['"Instrument Sans"', "ui-sans-serif", "system-ui", "sans-serif"],
        label: ['"Instrument Sans"', "ui-sans-serif", "system-ui", "sans-serif"],
        mono: ['"Source Code Pro"', "ui-monospace", "monospace"],
        sans: [
          '"Instrument Sans"',
          "ui-sans-serif",
          "system-ui",
          "-apple-system",
          "Segoe UI",
          "Roboto",
          "Helvetica Neue",
          "Arial",
          "sans-serif"
        ]
      },
      fontSize: {
        "display-lg": ["36px", { lineHeight: "44px", letterSpacing: "-0.5px", fontWeight: "700" }],
        "display-lg-mobile": ["28px", { lineHeight: "34px", letterSpacing: "-0.25px", fontWeight: "700" }],
        "headline-lg": ["28px", { lineHeight: "34px", letterSpacing: "-0.25px", fontWeight: "700" }],
        "headline-md": ["22px", { lineHeight: "28px", letterSpacing: "-0.15px", fontWeight: "700" }],
        "headline-sm": ["18px", { lineHeight: "24px", letterSpacing: "0px", fontWeight: "600" }],
        "title-md": ["16px", { lineHeight: "22px", letterSpacing: "0px", fontWeight: "600" }],
        "body-lg": ["16px", { lineHeight: "24px", letterSpacing: "0px", fontWeight: "400" }],
        "body-md": ["14px", { lineHeight: "20px", letterSpacing: "0px", fontWeight: "400" }],
        "body-sm": ["12px", { lineHeight: "18px", letterSpacing: "0.1px", fontWeight: "400" }],
        "label-lg": ["14px", { lineHeight: "20px", letterSpacing: "0.1px", fontWeight: "600" }],
        "label-md": ["12px", { lineHeight: "16px", letterSpacing: "0.2px", fontWeight: "600" }],
        "label-sm": ["11px", { lineHeight: "14px", letterSpacing: "0.3px", fontWeight: "600" }],
        "mono-md": ["13px", { lineHeight: "18px", letterSpacing: "0px", fontWeight: "500" }]
      },
      spacing: {
        "gutter-xs": "4px",
        "gutter-sm": "8px",
        "gutter-md": "16px",
        "gutter-lg": "24px",
        "gutter-xl": "32px",
        section: "40px",
        "page-margin": "16px"
      },
      borderRadius: {
        sm: "6px",
        DEFAULT: "10px",
        md: "12px",
        lg: "16px",
        xl: "20px",
        "2xl": "24px",
        ui: "12px"
      },
      boxShadow: {
        card: "var(--shadow-card)",
        soft: "var(--shadow-soft)",
        panel: "var(--shadow-panel)"
      },
      transitionDuration: {
        "state-change": "150ms",
        "surface-enter": "240ms",
        "surface-exit": "160ms",
        theme: "280ms"
      },
      transitionTimingFunction: {
        "surface-enter": "cubic-bezier(0.2, 0, 0, 1)",
        "surface-exit": "cubic-bezier(0.3, 0, 1, 1)"
      },
      keyframes: {
        "page-enter": {
          "0%": { opacity: "0", transform: "translateY(6px)" },
          "100%": { opacity: "1", transform: "translateY(0)" }
        },
        "fade-in": {
          "0%": { opacity: "0" },
          "100%": { opacity: "1" }
        },
        "pop-in": {
          "0%": { opacity: "0", transform: "scale(0.97) translateY(-4px)" },
          "100%": { opacity: "1", transform: "scale(1) translateY(0)" }
        }
      },
      animation: {
        "page-enter": "page-enter 280ms cubic-bezier(0.2, 0, 0, 1) both",
        "fade-in": "fade-in 200ms ease-out both",
        "pop-in": "pop-in 180ms cubic-bezier(0.2, 0, 0, 1) both"
      }
    }
  },
  plugins: []
};
