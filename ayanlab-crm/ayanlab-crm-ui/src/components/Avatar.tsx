import type { ReactNode } from "react";

const COLORS = ["#2f5bea", "#8a4fd6", "#d6457a", "#15967a", "#c77d12", "#2e86c1", "#6b7a8f", "#b5542c"];

/** Two-letter initials from a display name. */
export function initialsOf(name: string): string {
  const parts = name.trim().split(/\s+/).filter(Boolean);
  if (parts.length === 0) return "?";
  return parts.slice(0, 2).map((p) => p[0]).join("").toUpperCase();
}

/** A stable colour per person, so the same colleague always has the same avatar colour. */
export function colorFor(key: string): string {
  let hash = 0;
  for (let i = 0; i < key.length; i++) hash = (hash * 31 + key.charCodeAt(i)) | 0;
  return COLORS[Math.abs(hash) % COLORS.length];
}

/** Round initials avatar. Children are placed over the corner (for presence dots and badges). */
export function Avatar({ name, seed, size = 36, children }: { name: string; seed: string; size?: number; children?: ReactNode }) {
  return (
    <span className="avatar-initials" style={{ width: size, height: size, background: colorFor(seed), fontSize: Math.round(size * 0.38) }} aria-hidden="true">
      {initialsOf(name)}
      {children}
    </span>
  );
}
