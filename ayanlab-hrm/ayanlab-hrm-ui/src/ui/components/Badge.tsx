import React from "react";
import { cn } from "../../lib/cn";

type Tone = "gray" | "green" | "amber" | "red" | "blue" | "yellow" | "brand";

const tones: Record<Tone, string> = {
  gray: "bg-surface-container-low text-on-surface-variant ring-1 ring-line",
  green: "bg-success-container text-success-on-container ring-1 ring-success/20",
  amber: "bg-warning-container text-warning-on-container ring-1 ring-warning/20",
  red: "bg-error-container text-error-on-container ring-1 ring-error/20",
  blue: "bg-secondary-container text-secondary-on-container ring-1 ring-secondary/20",
  yellow: "bg-warning-container text-warning-on-container ring-1 ring-warning/20",
  brand: "bg-brand-soft text-brand ring-1 ring-brand-ring"
};

export function Badge({
  tone = "gray",
  className,
  ...props
}: React.HTMLAttributes<HTMLSpanElement> & { tone?: Tone }) {
  return (
    <span
      className={cn(
        "inline-flex items-center rounded-lg px-2 py-0.5 text-xs font-semibold",
        tones[tone],
        className
      )}
      {...props}
    />
  );
}
