/** Line icons drawn as inline SVG, so they render the same on every system font. */

const circle = (cx: number, cy: number, r: number) =>
  `M${cx - r} ${cy}a${r} ${r} 0 1 0 ${2 * r} 0a${r} ${r} 0 1 0 ${-2 * r} 0`;

const PATHS = {
  dashboard: ["M3 3h7v9H3z", "M14 3h7v5h-7z", "M14 12h7v9h-7z", "M3 16h7v5H3z"],
  feed: ["M3 5h18v14H3z", "M3 6l9 7 9-7"],
  reports: ["M3 20h18", "M7 16v-5", "M12 16V6", "M17 16v-8"],
  reminders: [circle(12, 12, 9), "M12 7v5l3 2"],
  leads: [circle(9, 8, 4), "M2 21c0-4 3-6 7-6s7 2 7 6", "M19 8v6", "M16 11h6"],
  opportunities: [circle(12, 12, 9), circle(12, 12, 5), circle(12, 12, 1)],
  quotes: ["M6 3h8l4 4v14H6z", "M14 3v4h4", "M9 12h6", "M9 16h6"],
  orders: ["M5 8h14l-1 13H6z", "M9 8V6a3 3 0 0 1 6 0v2"],
  contracts: ["M6 3h8l4 4v14H6z", "M14 3v4h4", "M9 14c1.5-2 2.5 0 4-1s1 2 3 1"],
  activities: ["M4 4h16v16H4z", "M8 12l3 3 5-6"],
  products: ["M12 3l8 4.5v9L12 21l-8-4.5v-9z", "M4 7.5l8 4.5 8-4.5", "M12 12v9"],
  companies: ["M4 21V5h10v16", "M14 9h6v12", "M4 21h16", "M7 9h1", "M10 9h1", "M7 13h1", "M10 13h1", "M7 17h1", "M10 17h1"],
  contacts: [circle(12, 8, 4), "M4 21c0-4 4-6 8-6s8 2 8 6"],
  tickets: ["M3 8V6h18v2a2 2 0 0 0 0 8v2H3v-2a2 2 0 0 0 0-8z", "M15 6v12"],
  forms: ["M9 3h6v3H9z", "M6 5H5v16h14V5h-1", "M9 12h6", "M9 16h6"],
  goals: ["M5 21V4", "M5 4h11l-2 4 2 4H5"],
  team: [circle(9, 8, 3.5), "M2 21c0-3.5 3-6 7-6s7 2.5 7 6", "M16 4.5a3.5 3.5 0 0 1 0 7", "M22 21c0-2.7-1.6-4.8-4-5.6"],
  notes: ["M4 4h16v12l-6 4H4z", "M14 20v-6h6", "M8 9h8", "M8 13h5"],
  messages: ["M3 13l3-8h12l3 8v7H3z", "M3 13h5l1 2h6l1-2h5"],
  control: ["M4 7h16", "M4 17h16", circle(9, 7, 2), circle(15, 17, 2)],
  settings: [circle(12, 12, 3), "M12 2v3", "M12 19v3", "M2 12h3", "M19 12h3", "M4.9 4.9l2.1 2.1", "M17 17l2.1 2.1", "M4.9 19.1L7 17", "M17 7l2.1-2.1"],
  bell: ["M6 8a6 6 0 0 1 12 0c0 7 3 8 3 8H3s3-1 3-8", "M10 20a2 2 0 0 0 4 0"],
  chat: ["M4 5h16v11H9l-5 4z"],
  menu: ["M3 6h18", "M3 12h18", "M3 18h18"],
  search: [circle(11, 11, 7), "M21 21l-5-5"],
  sun: [circle(12, 12, 4), "M12 2v2", "M12 20v2", "M2 12h2", "M20 12h2", "M4.9 4.9l1.4 1.4", "M17.7 17.7l1.4 1.4", "M4.9 19.1l1.4-1.4", "M17.7 6.3l1.4-1.4"],
  moon: ["M21 13A9 9 0 1 1 11 3a7 7 0 0 0 10 10z"],
  help: [circle(12, 12, 9), "M9.5 9a2.5 2.5 0 1 1 3.5 2.3c-.6.3-1 .9-1 1.7", "M12 17h.01"],
  fullscreen: ["M4 9V4h5", "M20 9V4h-5", "M4 15v5h5", "M20 15v5h-5"],
  exitFullscreen: ["M9 4v5H4", "M15 4v5h5", "M9 20v-5H4", "M15 20v-5h5"],
  check: ["M5 12l5 5 9-10"],
  archive: ["M3 4h18v4H3z", "M5 8v12h14V8", "M10 12h4"],
  trash: ["M4 7h16", "M9 7V4h6v3", "M6 7l1 13h10l1-13"],
  restore: ["M9 14L4 9l5-5", "M4 9h10a6 6 0 0 1 0 12h-3"],
  reply: ["M9 17l-5-5 5-5", "M4 12h11a5 5 0 0 1 5 5v1"],
  plus: ["M12 5v14", "M5 12h14"],
  edit: ["M4 20h4L19 9l-4-4L4 16z"],
  close: ["M6 6l12 12", "M18 6L6 18"],
  pin: ["M12 17v5", "M8 3h8l-1 6 3 3v2H6v-2l3-3z"],
  back: ["M15 18l-6-6 6-6"],
  send: ["M22 2L11 13", "M22 2l-7 20-4-9-9-4z"],
  label: ["M3 12V3h9l9 9-9 9z", circle(7.5, 7.5, 1)],
  clock: [circle(12, 12, 9), "M12 7v5l3 2"],
  inbox: ["M3 13l3-8h12l3 8v7H3z", "M3 13h5l1 2h6l1-2h5"],
  logout: ["M9 21H5V3h4", "M16 17l5-5-5-5", "M21 12H9"],
  filter: ["M3 5h18", "M6 12h12", "M10 19h4"],
} as const;

export type IconName = keyof typeof PATHS;

/** Renders a named line icon. Decorative by default; pass a label to make it a meaningful image. */
export function Icon({ name, size = 18, label, className }: { name: IconName; size?: number; label?: string; className?: string }) {
  return (
    <svg
      className={`icon${className ? ` ${className}` : ""}`}
      width={size}
      height={size}
      viewBox="0 0 24 24"
      fill="none"
      stroke="currentColor"
      strokeWidth={1.8}
      strokeLinecap="round"
      strokeLinejoin="round"
      aria-hidden={label ? undefined : true}
      role={label ? "img" : undefined}
      aria-label={label}
    >
      {PATHS[name].map((d) => <path key={d} d={d} />)}
    </svg>
  );
}
