import { Link } from "react-router-dom";
import { useTranslations } from "../../state/i18n";
import { Card, CardContent, CardHeader, CardTitle } from "../../ui/components/Card";
import { AccountSecurity } from "./AccountSecurity";
import { TEXTS } from "./i18n";

export function WorkerProfile() {
  const copy = useTranslations(TEXTS);
  return (
    <AccountSecurity title={copy.worker.title} description={copy.worker.description}>
      <Card>
        <CardHeader>
          <CardTitle>{copy.worker.navTitle}</CardTitle>
        </CardHeader>
        <CardContent className="text-sm text-slate-600">{copy.worker.navBody}</CardContent>
      </Card>
    </AccountSecurity>
  );
}

export function UserProfile() {
  const copy = useTranslations(TEXTS);
  return (
    <AccountSecurity title={copy.user.title} description={copy.user.description}>
      <Card>
        <CardHeader>
          <CardTitle>{copy.user.navTitle}</CardTitle>
        </CardHeader>
        <CardContent className="text-sm text-slate-600">{copy.user.navBody}</CardContent>
      </Card>
    </AccountSecurity>
  );
}

export function EmployerProfile() {
  const copy = useTranslations(TEXTS);
  return (
    <AccountSecurity title={copy.employer.title} description={copy.employer.description}>
      <Card>
        <CardHeader>
          <CardTitle>{copy.employer.navTitle}</CardTitle>
        </CardHeader>
        <CardContent className="text-sm text-slate-600">{copy.employer.navBody}</CardContent>
      </Card>
    </AccountSecurity>
  );
}

export function AdminProfile() {
  const copy = useTranslations(TEXTS);
  return (
    <AccountSecurity title={copy.admin.title} description={copy.admin.description}>
      <Card>
        <CardHeader>
          <CardTitle>{copy.admin.navTitle}</CardTitle>
        </CardHeader>
        <CardContent className="grid gap-2 text-sm">
          <Link className="text-slate-700 underline" to="/app/verification">
            {copy.admin.verification}
          </Link>
          <Link className="text-slate-700 underline" to="/app/job-roles">
            {copy.admin.jobRoles}
          </Link>
          <Link className="text-slate-700 underline" to="/app/industries">
            {copy.admin.industries}
          </Link>
          <Link className="text-slate-700 underline" to="/app/skills">
            {copy.admin.skills}
          </Link>
          <Link className="text-slate-700 underline" to="/app/certificates">
            {copy.admin.certificates}
          </Link>
          <Link className="text-slate-700 underline" to="/app/document-types">
            {copy.admin.documentTypes}
          </Link>
        </CardContent>
      </Card>
    </AccountSecurity>
  );
}
