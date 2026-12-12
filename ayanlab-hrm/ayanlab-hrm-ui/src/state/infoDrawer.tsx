import React, { createContext, useContext, useState, useEffect, useMemo, useRef } from "react";
import { useLocation } from "react-router-dom";
import { resolveScreenGuide, type ScreenGuide } from "../ui/guides/screenGuides";

interface InfoDrawerContextType {
  isExpanded: boolean;
  setIsExpanded: (expanded: boolean) => void;
  title: string;
  content: string;
  quickTips: string[];
  /** Page/section override; pass null to clear and fall back to route guide. */
  setGuideOverride: (guide: ScreenGuide | null) => void;
}

const InfoDrawerContext = createContext<InfoDrawerContextType | undefined>(undefined);

function applyGuide(
  guide: ScreenGuide,
  setTitle: (t: string) => void,
  setContent: (c: string) => void,
  setQuickTips: (t: string[]) => void
) {
  setTitle(guide.title);
  setContent(guide.content);
  setQuickTips(guide.quickTips ?? []);
}

export function InfoDrawerProvider({ children }: { children: React.ReactNode }) {
  const location = useLocation();
  const [isExpanded, setIsExpanded] = useState(true);
  const [title, setTitle] = useState("Screen Guide");
  const [content, setContent] = useState("");
  const [quickTips, setQuickTips] = useState<string[]>([]);
  const [override, setOverride] = useState<ScreenGuide | null>(null);

  useEffect(() => {
    try {
      const stored = window.localStorage.getItem("hrm-info-panel-expanded");
      if (stored !== null) {
        setIsExpanded(stored === "true");
      }
    } catch {
      // ignore
    }
  }, []);

  // Route change clears page overrides and loads the screen-specific catalog entry.
  useEffect(() => {
    setOverride(null);
  }, [location.pathname]);

  // Active guide = page/section override if present, otherwise route catalog.
  useEffect(() => {
    const guide = override ?? resolveScreenGuide(location.pathname);
    applyGuide(guide, setTitle, setContent, setQuickTips);
  }, [location.pathname, override]);

  const handleSetIsExpanded = (val: boolean) => {
    setIsExpanded(val);
    try {
      window.localStorage.setItem("hrm-info-panel-expanded", String(val));
    } catch {
      // ignore
    }
  };

  const value = useMemo(
    () => ({
      isExpanded,
      setIsExpanded: handleSetIsExpanded,
      title,
      content,
      quickTips,
      setGuideOverride: setOverride
    }),
    [isExpanded, title, content, quickTips]
  );

  return <InfoDrawerContext.Provider value={value}>{children}</InfoDrawerContext.Provider>;
}

export function useInfoDrawer() {
  const context = useContext(InfoDrawerContext);
  if (!context) {
    throw new Error("useInfoDrawer must be used within an InfoDrawerProvider");
  }
  return context;
}

/**
 * Register a page- or section-specific guide. Cleared automatically on unmount
 * (route catalog takes over again via pathname effect).
 */
export function useRegisterGuide({
  title,
  content,
  quickTips = []
}: {
  title: string;
  content: string;
  quickTips?: string[];
}) {
  const { setGuideOverride } = useInfoDrawer();
  const tipsKey = quickTips.join("\u0001");
  const tipsRef = useRef(quickTips);
  tipsRef.current = quickTips;

  useEffect(() => {
    setGuideOverride({
      title,
      content,
      quickTips: tipsRef.current
    });
    return () => setGuideOverride(null);
  }, [title, content, tipsKey, setGuideOverride]);
}
