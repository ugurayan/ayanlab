import React from "react";
import { Loader2 } from "lucide-react";
import { cn } from "../../lib/cn";

type Variant = "primary" | "secondary" | "ghost" | "danger";
type Size = "sm" | "md" | "lg";

const variants: Record<Variant, string> = {
  primary:
    "bg-action text-white shadow-sm hover:bg-action-hover active:bg-action-hover",
  secondary:
    "bg-canvas text-ink border border-line shadow-sm hover:bg-surface hover:border-outline-variant",
  ghost:
    "bg-transparent text-ink-muted hover:bg-brand-soft/60 hover:text-brand",
  danger: "bg-error text-on-error shadow-sm hover:bg-error/90"
};

const sizes: Record<Size, string> = {
  sm: "px-3 py-1.5 text-xs",
  md: "px-4 py-2 text-sm",
  lg: "px-6 py-3 text-base"
};

export function Button({
  variant = "primary",
  size = "md",
  className,
  isLoading,
  disabled,
  children,
  ...props
}: React.ButtonHTMLAttributes<HTMLButtonElement> & {
  variant?: Variant;
  size?: Size | string;
  isLoading?: boolean;
}) {
  const sizeClass = size && size in sizes ? sizes[size as Size] : "px-4 py-2 text-sm";
  const isDisabled = disabled || isLoading;

  return (
    <button
      disabled={isDisabled}
      aria-busy={isLoading || undefined}
      className={cn(
        "inline-flex items-center justify-center gap-2 rounded-xl font-semibold",
        "transition-[background-color,border-color,color,box-shadow,transform] duration-state-change ease-out",
        "active:scale-[0.98] motion-reduce:active:scale-100",
        "focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-brand-ring focus-visible:ring-offset-2",
        "disabled:cursor-not-allowed disabled:opacity-50 disabled:active:scale-100",
        sizeClass,
        variants[variant],
        className
      )}
      {...props}
    >
      {isLoading && <Loader2 size={14} className="animate-spin" aria-hidden />}
      {children}
    </button>
  );
}
