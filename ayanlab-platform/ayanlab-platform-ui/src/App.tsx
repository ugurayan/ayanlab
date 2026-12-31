import { VerifyPage } from "./pages/VerifyPage";
import { Navigate, Route, Routes } from "react-router-dom";
import { PreferencesProvider } from "./i18n/Preferences";
import { AuthProvider } from "./auth/AuthContext";
import { AppLayout } from "./components/AppLayout";
import { RequireAuth } from "./components/RequireAuth";
import { ToastHost } from "./components/ToastHost";
import { EntityCrudPage } from "./pages/EntityCrudPage";
import { ForgotPasswordPage } from "./pages/ForgotPasswordPage";
import { HomePage } from "./pages/HomePage";
import { LoginPage } from "./pages/LoginPage";
import { OnboardingApprovalsPage } from "./pages/OnboardingApprovalsPage";
import { ProfilePage } from "./pages/ProfilePage";
import { RegisterPage } from "./pages/RegisterPage";
import { SubscriptionPage } from "./pages/SubscriptionPage";

export default function App() {
  return (
    <PreferencesProvider>
    <AuthProvider>
      <ToastHost>
        <Routes>
          <Route path="/login" element={<LoginPage />} />
          <Route path="/register" element={<RegisterPage />} />
          <Route path="/forgot-password" element={<ForgotPasswordPage />} />
          <Route
            element={
              <RequireAuth>
                <AppLayout />
              </RequireAuth>
            }
          >
            <Route path="/" element={<HomePage />} />
            <Route path="/profile" element={<ProfilePage />} />
            <Route path="/subscription" element={<SubscriptionPage />} />
            <Route path="/verify" element={<VerifyPage />} />
            <Route path="/approvals/onboarding" element={<OnboardingApprovalsPage />} />
            <Route path="/entities/:entityId" element={<EntityCrudPage />} />
          </Route>
          <Route path="*" element={<Navigate to="/" replace />} />
        </Routes>
      </ToastHost>
    </AuthProvider>
    </PreferencesProvider>
  );
}
