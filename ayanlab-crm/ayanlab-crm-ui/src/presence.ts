import { useEffect } from "react";
import { api } from "./api";
import type { Session } from "./types";

/** Statuses a member can choose. The value is what the backend stores; the key is the label translation. */
export const PRESENCE_STATUSES = [
  { value: "AVAILABLE", labelKey: "presence.available" },
  { value: "BUSY", labelKey: "presence.busy" },
  { value: "IN_MEETING", labelKey: "presence.inMeeting" },
  { value: "NOT_AVAILABLE", labelKey: "presence.notAvailable" },
] as const;

/** CSS class for the coloured dot. Offline members always show the grey dot. */
export function presenceDotClass(status: string | undefined, online: boolean): string {
  if (!online) return "presence-dot";
  return `presence-dot s-${(status ?? "AVAILABLE").toLowerCase().replace(/_/g, "-")}`;
}

/** Short two-note chime, built with the Web Audio API so no sound file is needed. */
export function playChatSound() {
  try {
    const Ctx = window.AudioContext ?? (window as unknown as { webkitAudioContext: typeof AudioContext }).webkitAudioContext;
    const ctx = new Ctx();
    const now = ctx.currentTime;
    [880, 1175].forEach((freq, i) => {
      const osc = ctx.createOscillator();
      const gain = ctx.createGain();
      const start = now + i * 0.14;
      osc.type = "sine";
      osc.frequency.value = freq;
      gain.gain.setValueAtTime(0.0001, start);
      gain.gain.exponentialRampToValueAtTime(0.2, start + 0.02);
      gain.gain.exponentialRampToValueAtTime(0.0001, start + 0.22);
      osc.connect(gain).connect(ctx.destination);
      osc.start(start);
      osc.stop(start + 0.25);
    });
    window.setTimeout(() => void ctx.close(), 700);
  } catch {
    // Audio can be blocked until the user has interacted with the page; the message still arrives.
  }
}

/**
 * Plays the chat sound when a new incoming message arrives, but only while the signed-in
 * member's status is Available. Any other status keeps the chat silent.
 */
export function useChatSound(session: Session | null) {
  useEffect(() => {
    if (!session) return;
    let last: number | null = null;
    const check = async () => {
      try {
        const [unread, me] = await Promise.all([
          api<{ unread: number }>("/crm/api/messages/unread-count", { method: "GET" }, session),
          api<{ status: string }>("/crm/api/presence/me", { method: "GET" }, session),
        ]);
        if (last !== null && unread.unread > last && me.status === "AVAILABLE") playChatSound();
        last = unread.unread;
      } catch {
        // Network hiccup: try again on the next tick.
      }
    };
    void check();
    const id = window.setInterval(check, 10_000);
    return () => window.clearInterval(id);
  }, [session]);
}
