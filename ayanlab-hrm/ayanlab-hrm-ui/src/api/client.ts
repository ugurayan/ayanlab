import axios, { type AxiosResponse, type InternalAxiosRequestConfig } from "axios";
import { clearProfileAuthz } from "../auth/profileAuthz";
import { getToken, setToken, setUser } from "../state/authStorage";

/** HRM product API (mock or ayanlab-hrm-backend). */
// Same-origin by default: nginx in the UI image proxies /hrm/api/ to the backend (deploy/vps/hrm/ui-nginx.conf).
export const apiBaseUrl = import.meta.env.VITE_API_BASE_URL ?? "/hrm/api";

/**
 * @deprecated Product UI must not call Core. Kept as alias of `http` (HRM backend)
 * for gradual migration of leftover imports.
 */
export const authApiBaseUrl = import.meta.env.VITE_API_BASE_URL ?? apiBaseUrl;

/** HRM app id from platform apps catalog. */
export const appId =
  import.meta.env.VITE_APP_ID ?? "f01ae844-85fd-48a0-90ed-8bdd7e0e48a6";

export const appKey = import.meta.env.VITE_APP_KEY ?? "hrm";

const PLATFORM_UI_URL = import.meta.env.VITE_PLATFORM_UI_URL ?? "http://localhost:3102";

/** Sends the user to the platform's subscription page, which shows the access status and the plans. */
export function redirectToSubscription(app: string) {
  const url = new URL("/subscription", PLATFORM_UI_URL);
  url.searchParams.set("appId", app);
  url.searchParams.set("returnTo", window.location.origin);
  window.location.assign(url.toString());
}

export const http = axios.create({
  baseURL: apiBaseUrl,
  timeout: 15000
});

/** @deprecated Use `http` — all identity calls go through HRM `/hrm/api/**`. */
export const authHttp = http;

function correlationId() {
  return crypto.randomUUID();
}

http.interceptors.request.use((config) => {
  const url = `${config.baseURL ?? ""}${config.url ?? ""}`;
  const anonymousIdentity =
    /\/(user\/register|login|refresh)(\?|$)/.test(url) ||
    /\/(job-role-categories|job-roles)(\?|$|\/)/.test(url);

  if (!anonymousIdentity) {
    const token = getToken();
    const refresh = typeof window !== "undefined" ? window.localStorage.getItem("refreshToken") : null;
    if (token) {
      config.headers.Authorization = `Bearer ${token}`;
      config.headers["X-Client-Token"] = token;
    }
    if (refresh) {
      config.headers["X-Client-Refresh-Token"] = refresh;
    }
    const profileId =
      typeof window !== "undefined" ? window.localStorage.getItem("profileId") : null;
    if (profileId) {
      config.headers["X-Profile-Id"] = profileId;
    }
  }

  config.headers["X-App-Id"] = appId;
  config.headers["X-Client-Type"] = "Web";
  config.headers["X-Client-Language"] =
    (typeof window !== "undefined" && window.localStorage.getItem("language")) || "en";
  if (!config.headers["X-Correlation-Id"]) {
    config.headers["X-Correlation-Id"] = correlationId();
  }
  return config;
});

/** Sent by the backend when the access token predates a role/permission change. */
const AUTHZ_STALE_HEADER = "x-authz-stale";
export const AUTH_USER_REFRESHED_EVENT = "hrm:auth-user-refreshed";

let refreshInFlight: Promise<boolean> | null = null;

/** Exchanges the refresh token for a token with current permissions and reloads the user. */
function refreshAuthorization(): Promise<boolean> {
  if (refreshInFlight) return refreshInFlight;
  refreshInFlight = (async () => {
    const refreshToken = localStorage.getItem("refreshToken");
    if (!refreshToken) return false;
    try {
      const res = await http.post(
        "/refresh",
        { refreshToken },
        { headers: { "X-App-Id": appId, "X-Client-Type": "Web", "X-Correlation-Id": correlationId() } }
      );
      const data = res.data?.data ?? res.data;
      if (!data?.accessToken) return false;
      clearProfileAuthz("hrm");
      setToken(data.accessToken);
      if (data.refreshToken) localStorage.setItem("refreshToken", data.refreshToken);
      const { apiMe } = await import("./services/auth");
      setUser(await apiMe());
      window.dispatchEvent(new Event(AUTH_USER_REFRESHED_EVENT));
      return true;
    } catch {
      return false;
    }
  })().finally(() => {
    refreshInFlight = null;
  });
  return refreshInFlight;
}

type RetriableConfig = InternalAxiosRequestConfig & { _authzRetried?: boolean };

{
  const retryIfStale = async (response: AxiosResponse | undefined): Promise<AxiosResponse | null> => {
    const config = response?.config as RetriableConfig | undefined;
    if (!response || !config || config._authzRetried || response.headers[AUTHZ_STALE_HEADER] !== "true") {
      return null;
    }
    if (!(await refreshAuthorization())) return null;
    config._authzRetried = true;
    return http.request(config);
  };
  http.interceptors.response.use(
    async (response) => (await retryIfStale(response)) ?? response,
    async (error) => {
      const retried = await retryIfStale(error?.response);
      if (retried) return retried;
      // 402: no active subscription for HRM. The subscription page takes over from here.
      if (error?.response?.status === 402) redirectToSubscription(appId);
      throw error;
    }
  );
}
