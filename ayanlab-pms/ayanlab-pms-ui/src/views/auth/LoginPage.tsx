import { useState } from "react";
import { Link } from "react-router-dom";
import { useNavigate } from "react-router-dom";
import { useForm } from "react-hook-form";
import { z } from "zod";
import { zodResolver } from "@hookform/resolvers/zod";
import { Card, CardContent, CardHeader, CardTitle } from "../../ui/components/Card";
import { Input } from "../../ui/components/Input";
import { Button } from "../../ui/components/Button";
import { Badge } from "../../ui/components/Badge";
import { useAuth } from "../../state/auth";
import { MOCK_ONLY } from "../../env";
import { useLocale } from "../../state/locale";
import { ThemeToggle } from "../../ui/components/ThemeToggle";
import { Label } from "../../ui/components/Label";
import { Select } from "../../ui/components/Select";
import { cn } from "../../lib/cn";
import type { Locale } from "../../i18n/types";
import { LOCALE_OPTIONS, localeOptionLabel } from "../../i18n/localeMeta";
import { landingForRoles } from "../../config/personas";

const schema = z.object({
  email: z.string().email(),
  password: z.string().min(4)
});

type Form = z.infer<typeof schema>;

export function LoginPage() {
  const { login } = useAuth();
  const { locale, setLocale, t } = useLocale();
  const navigate = useNavigate();
  const [err, setErr] = useState<string | null>(null);
  const {
    register,
    handleSubmit,
    formState: { isSubmitting }
  } = useForm<Form>({
    resolver: zodResolver(schema),
    defaultValues: { email: "", password: "" }
  });

  async function doLogin(email: string, password: string) {
    setErr(null);
    const user = await login(email, password);
    navigate(landingForRoles(user.roles), { replace: true });
  }

  async function onSubmit(values: Form) {
    try {
      await doLogin(values.email, values.password);
    } catch (e) {
      setErr(e instanceof Error ? e.message : "Login failed");
    }
  }


  return (
    <div className="flex min-h-screen items-center justify-center bg-gradient-to-br from-[rgb(var(--surface-muted))] via-[rgb(var(--surface))] to-teal-50 p-6 dark:to-teal-950/40">
      <Card className="w-full max-w-lg ring-1 ring-[rgb(var(--border))]">
        <CardHeader>
          <div className="flex items-start justify-between gap-2">
            <CardTitle className="text-xl">{t("login.title")}</CardTitle>
            <div className="flex items-center gap-1">
              <ThemeToggle />
              <Select
                density="sm"
                className="max-w-[11rem]"
                value={locale}
                onChange={(e) => setLocale(e.target.value as Locale)}
                aria-label={t("common.language")}
              >
                {LOCALE_OPTIONS.map((o) => (
                  <option key={o.code} value={o.code}>
                    {localeOptionLabel(o)}
                  </option>
                ))}
              </Select>
            </div>
          </div>
        </CardHeader>
        <CardContent className="space-y-5">
          <div className="border-t border-[rgb(var(--border))] pt-4">
            <p className="mb-3 text-xs font-semibold uppercase tracking-wide text-[rgb(var(--text-muted))]">
              {t("login.manual")}
            </p>
            <form className="space-y-4" onSubmit={handleSubmit(onSubmit)}>
              <div>
                <Label htmlFor="login-email">{t("login.email")}</Label>
                <Input id="login-email" type="email" autoComplete="username" {...register("email")} />
              </div>
              <div>
                <Label htmlFor="login-password">{t("login.password")}</Label>
                <Input id="login-password" type="password" autoComplete="current-password" {...register("password")} />
              </div>
              {err && <p className="text-sm text-rose-600">{err}</p>}
              <Button type="submit" className="w-full" variant="secondary" isLoading={isSubmitting}>
                {t("login.signIn")}
              </Button>
            </form>
          </div>
          <p className="text-center text-[11px] text-[rgb(var(--text-muted))]">
            <Link to="/signup" className="font-medium text-teal-800 hover:underline dark:text-teal-300">
              {t("login.signUp")}
            </Link>
            {" · "}
            <Link to="/legal/privacy" className="font-medium text-teal-800 hover:underline dark:text-teal-300">
              {t("nav.privacy")}
            </Link>
            {" · "}
            <Link to="/legal/terms" className="font-medium text-teal-800 hover:underline dark:text-teal-300">
              {t("nav.terms")}
            </Link>
          </p>
        </CardContent>
      </Card>
    </div>
  );
}