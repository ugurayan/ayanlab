import React, { createContext, useContext, useState, useEffect } from "react";

interface InfoDrawerContextType {
  isExpanded: boolean;
  setIsExpanded: (expanded: boolean) => void;
  title: string;
  setTitle: (title: string) => void;
  content: string;
  setContent: (content: string) => void;
  quickTips: string[];
  setQuickTips: (tips: string[]) => void;
}

const InfoDrawerContext = createContext<InfoDrawerContextType | undefined>(undefined);

export function InfoDrawerProvider({ children }: { children: React.ReactNode }) {
  const [isExpanded, setIsExpanded] = useState(true);
  const [title, setTitle] = useState("Information Guide");
  const [content, setContent] = useState("Select any page to view detailed operational guides, validation rules, and system workflows.");
  const [quickTips, setQuickTips] = useState<string[]>([]);

  // Load persistence state from localStorage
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

  const handleSetIsExpanded = (val: boolean) => {
    setIsExpanded(val);
    try {
      window.localStorage.setItem("hrm-info-panel-expanded", String(val));
    } catch {
      // ignore
    }
  };

  return (
    <InfoDrawerContext.Provider
      value={{
        isExpanded,
        setIsExpanded: handleSetIsExpanded,
        title,
        setTitle,
        content,
        setContent,
        quickTips,
        setQuickTips,
      }}
    >
      {children}
    </InfoDrawerContext.Provider>
  );
}

export function useInfoDrawer() {
  const context = useContext(InfoDrawerContext);
  if (!context) {
    throw new Error("useInfoDrawer must be used within an InfoDrawerProvider");
  }
  return context;
}

/**
 * Custom hook to easily register page-specific operational guides
 */
export function useRegisterGuide({
  title,
  content,
  quickTips = [],
}: {
  title: string;
  content: string;
  quickTips?: string[];
}) {
  const { setTitle, setContent, setQuickTips } = useInfoDrawer();

  useEffect(() => {
    setTitle(title);
    setContent(content);
    setQuickTips(quickTips);
  }, [title, content, quickTips, setTitle, setContent, setQuickTips]);
}
