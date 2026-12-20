import type { ReactNode } from "react";

const COLORS = ["#0f766e", "#3b5b8c", "#6d4c9a", "#9a4f2c", "#2f7046", "#7d5a12", "#4a6572", "#953f5a"];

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
