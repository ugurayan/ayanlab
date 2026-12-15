export type Department = {
  department_id: string;
  // en/de/tr are provided; other UI languages fall back to en at the call sites.
  title: { en: string; [lang: string]: string };
  issues: { en: string[]; [lang: string]: string[] };
};

export type DepartmentIssue = {
  departmentId: string;
  issue: string;
};

