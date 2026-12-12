import { authApiBaseUrl, appKey } from "../client";

export type OauthProvider = "google" | "facebook" | "github" | "linkedin";

/** Absolute platform OAuth start URL (browser navigates here). */
export function buildOauthStartUrl(
  provider: OauthProvider,
  options?: { profileType?: string; returnPath?: string }
): string {
  const origin = typeof window !== "undefined" ? window.location.origin : "";
  const returnPath = options?.returnPath ?? "/oauth/callback";
  const returnUrl = `${origin}${returnPath}`;
  const base = authApiBaseUrl || "";
  const params = new URLSearchParams({
    appKey,
    returnUrl
  });
  if (options?.profileType) {
    params.set("profileType", options.profileType);
  }
  return `${base}/core/api/oauth/${provider}/start?${params.toString()}`;
}

export function startOauth(provider: OauthProvider, options?: { profileType?: string }) {
  window.location.assign(buildOauthStartUrl(provider, options));
}
