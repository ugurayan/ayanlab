import axios, { type InternalAxiosRequestConfig } from "axios";
import { MOCK_ONLY } from "../env";

/** PMS product API (`ayanlab-pms-backend`). */
export const pmsApiBaseUrl =
  // Same-origin by default: nginx in the UI image proxies /pms/api/ to the backend (deploy/vps/pms/ui-nginx.conf).
  import.meta.env.VITE_PMS_API_BASE_URL ?? "/pms/api";

/** PMS backend API (`/pms/api/**`), proxied in dev via Vite. Identity goes through `/pms/api/auth/**`. */
export const authApiBaseUrl = import.meta.env.VITE_AUTH_API_BASE_URL ?? "";

export const appId =
  import.meta.env.VITE_APP_ID ?? "ad94b2d2-5022-4818-a785-55807ab139ba";

export const appKey = import.meta.env.VITE_APP_KEY ?? "ipms";

function correlationId() {
  return `${Date.now()}-${Math.random().toString(36).slice(2, 10)}`;
}

function attachHeaders(config: InternalAxiosRequestConfig) {
  const token =
    typeof window !== "undefined" ? localStorage.getItem("pms.access_token") : null;
  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  config.headers["X-App-Id"] = appId;
  config.headers["X-App-Key"] = appKey;
  config.headers["X-Client-Type"] = "Web";
  config.headers["X-Correlation-Id"] = correlationId();
  return config;
}

export const http = axios.create({
  baseURL: pmsApiBaseUrl,
  timeout: 20000
});

export const authHttp = axios.create({
  baseURL: authApiBaseUrl,
  timeout: 20000
});

http.interceptors.request.use(attachHeaders);
authHttp.interceptors.request.use(attachHeaders);

export function createPmsClient() {
  if (MOCK_ONLY) {
    throw new Error("PMS HTTP client disabled while VITE_MOCK_ONLY=true");
  }
  return http;
}