import { useEffect, useState } from "react";
import { useNavigate, useSearchParams } from "react-router-dom";
import { AUTH_USER_REFRESHED_EVENT } from "../../../api/client";
import { KEYS } from "../../../data/constants/storageKeys";
import { setToken, setUser } from "../../../state/authStorage";
import type { User } from "../../../types/auth";
import { withMainRoleIds } from "../../../data/constants/mainRoles";
import { apiMe } from "../../../api/services/auth";

/**
 * Landing page after platform OAuth redirect.
 * Query: accessToken, refreshToken, userId, profileId, appId, provider
 */
export function OauthCallbackPage() {
  const [params] = useSearchParams();
  const nav = useNavigate();
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    let cancelled = false;

    async function finish() {
      const accessToken = params.get("accessToken");
      const refreshToken = params.get("refreshToken");
      const userId = params.get("userId") || undefined;
      const profileId = params.get("profileId") || undefined;

      if (!accessToken) {
        setError("Missing access token from OAuth callback.");
        return;
      }

      setToken(accessToken);
      if (refreshToken) {
        localStorage.setItem(KEYS.REFRESH_TOKEN, refreshToken);
      }
      if (userId) localStorage.setItem(KEYS.USER_ID, userId);
      if (profileId) localStorage.setItem(KEYS.PROFILE_ID, profileId);

      try {
        const me = await apiMe();
        if (cancelled) return;
        const user: User = {
          ...me,
          id: me.id || userId || "",
          profileId: me.profileId || profileId,
          roles: withMainRoleIds(me.roles || [])
        };
        setUser(user);
        if (user.email) localStorage.setItem(KEYS.EMAIL, user.email);
        if (user.displayName) localStorage.setItem(KEYS.DISPLAY_NAME, user.displayName);
        if (user.scope?.orgId) localStorage.setItem(KEYS.ORG_ID, user.scope.orgId);
        window.dispatchEvent(new Event(AUTH_USER_REFRESHED_EVENT));
        nav("/app/dashboard", { replace: true });
      } catch (e: any) {
        if (cancelled) return;
        // Tokens are stored; soft-land with minimal user so AuthProvider can hydrate.
        const fallback: User = {
          id: userId || "",
          email: "",
          displayName: "Signed in",
          roles: [],
          permissions: [],
          scope: {},
          userApproved: true,
          profileApproved: true,
          profileId
        };
        setUser(fallback);
        window.dispatchEvent(new Event(AUTH_USER_REFRESHED_EVENT));
        setError(e?.message || "Signed in, but profile load failed. Retrying…");
        nav("/app/dashboard", { replace: true });
      }
    }

    void finish();
    return () => {
      cancelled = true;
    };
  }, [params, nav]);

  return (
    <div className="min-h-screen grid place-items-center p-6">
      <div className="text-center space-y-2">
        <div className="text-lg font-semibold text-slate-900">
          {error ? "Almost there…" : "Completing sign-in…"}
        </div>
        {error && <div className="text-sm text-rose-700">{error}</div>}
      </div>
    </div>
  );
}
