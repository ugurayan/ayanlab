import { useCallback, useEffect, useState } from "react";
import { api } from "./api";
import type { Session } from "./types";

/** Loads a CRM endpoint for the signed-in session. `reload` refetches after a change. */
export function useData<T>(path: string | null, session: Session, fallback: T) {
  const [data, setData] = useState<T>(fallback);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [version, setVersion] = useState(0);

  useEffect(() => {
    if (!path) return;
    let cancelled = false;
    setLoading(true);
    setError(null);
    api<T>(path, { method: "GET" }, session)
      .then((d) => !cancelled && setData(d))
      .catch((e: Error) => !cancelled && setError(e.message))
      .finally(() => !cancelled && setLoading(false));
    return () => {
      cancelled = true;
    };
  }, [path, session, version]);

  const reload = useCallback(() => setVersion((v) => v + 1), []);
  return { data, setData, loading, error, reload, setError };
}

export function useCan(session: Session) {
  return (permission: string) => session.permissions.includes(permission);
}
