import React from "react";
import { Navigate, useLocation } from "react-router-dom";
import type { Permission } from "../types/auth";
import { useAuth } from "../state/auth";

/** Routes allowed while profile is not admin-approved. */
const UNAPPROVED_ALLOW_PREFIXES = [
  "/app/dashboard",
  "/app/settings",
  "/app/profile",
  "/app/support",
  "/verify"
];

function isAllowedWhileUnapproved(pathname: string): boolean {
  return UNAPPROVED_ALLOW_PREFIXES.some(
    (p) => pathname === p || pathname.startsWith(p + "/")
  );
}

export function ProtectedRoute({ children }: { children: React.ReactNode }) {
  const { isAuthed, user } = useAuth();
  const loc = useLocation();
  if (!isAuthed) return <Navigate to="/login" replace state={{ from: loc.pathname }} />;

  const isProfileApproved = user?.profileApproved === true;
  if (!isProfileApproved && !isAllowedWhileUnapproved(loc.pathname)) {
    return <Navigate to="/app/dashboard" replace />;
  }

  return <>{children}</>;
}

export function RequirePermission({ anyOf, children }: { anyOf: Permission[]; children: React.ReactNode }) {
  const { has } = useAuth();
  const ok = anyOf.some((p) => has(p));
  if (!ok) return <Navigate to="/forbidden" replace />;
  return <>{children}</>;
}
