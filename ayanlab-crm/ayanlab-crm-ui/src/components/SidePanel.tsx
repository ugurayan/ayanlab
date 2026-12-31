import { useEffect, type ReactNode } from "react";

interface Props {
  title: string;
  onClose: () => void;
  children: ReactNode;
}

/** Panel that slides in from the right edge. Closes on Escape or the backdrop. */
export function SidePanel({ title, onClose, children }: Props) {
  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      if (e.key === "Escape") onClose();
    };
    document.addEventListener("keydown", onKey);
    return () => document.removeEventListener("keydown", onKey);
  }, [onClose]);

  return (
    <div className="side-panel-root">
      <div className="side-panel-backdrop" onClick={onClose} aria-hidden="true" />
      <aside className="side-panel" role="dialog" aria-modal="true" aria-label={title}>
        <header className="side-panel-head">
          <strong>{title}</strong>
          <button className="icon-btn" onClick={onClose} aria-label="Close">×</button>
        </header>
        <div className="side-panel-body">{children}</div>
      </aside>
    </div>
  );
}
