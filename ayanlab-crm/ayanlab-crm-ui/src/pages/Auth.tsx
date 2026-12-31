import { useState } from "react";
import type { Session } from "../types";
import { Login } from "./Login";
import { SignUp } from "./SignUp";
import { Theme } from "@astryxdesign/core/theme";
import { themes, defaultThemeSlug } from "../astryx-themes";

/** Signed-out entry: sign in or create an account. Only these screens use the Astryx theme. */
export function Auth({ onLogin }: { onLogin: (s: Session) => void }) {
  const [mode, setMode] = useState<"login" | "signup">("login");
  return (
    <Theme theme={themes[defaultThemeSlug]}>
      {mode === "login"
        ? <Login onLogin={onLogin} onCreateAccount={() => setMode("signup")} />
        : <SignUp onLogin={onLogin} onBackToLogin={() => setMode("login")} />}
    </Theme>
  );
}
