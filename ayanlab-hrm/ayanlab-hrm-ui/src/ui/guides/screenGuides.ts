export type ScreenGuide = {
  title: string;
  content: string;
  quickTips?: string[];
};

const DEFAULT_GUIDE: ScreenGuide = {
  title: "Screen Guide",
  content:
    "This panel explains the screen you are on — rules, expected inputs, and common pitfalls.\n\nOpen a menu item to see guidance tailored to that workflow.",
  quickTips: ["Use Hide Guide in the top bar when you need more workspace."]
};

/** Exact path → guide. Longer / more specific paths win via longest-prefix match. */
const BY_PATH: Record<string, ScreenGuide> = {
  "/app/dashboard": {
    title: "HRM Operational Hub",
    content:
      "Snapshot of today’s shifts, active listings, and verification bottlenecks.\n\nCritical Bottlenecks highlights workers scheduled today who are missing mandatory documents.",
    quickTips: [
      "Vetted workers have higher shift check-in success.",
      "Geofences auto-block invalid check-ins beyond 200m."
    ]
  },
  "/app/tasks": {
    title: "Tasks Inbox",
    content:
      "Operational to-dos assigned to you or your org — approvals, follow-ups, and blockers.\n\nComplete or reassign items so staffing pipelines do not stall.",
    quickTips: ["Prioritize tasks blocking today’s shifts first."]
  },
  "/app/jobs": {
    title: "Job Listings",
    content:
      "Browse and manage staffing demand. Open a listing to review applicants, schedules, and pay.\n\nCreate a new job when you need coverage at a location.",
    quickTips: ["Clear dress code and location notes cut arrival issues."]
  },
  "/app/jobs/new": {
    title: "Staffing Demand Generator",
    content:
      "Step-by-step wizard: role → location → schedule → dress code → budget.\n\nEach step saves context for matching workers and payroll.",
    quickTips: ["Define uniform rules early — it reduces arrival complaints."]
  },
  "/app/jobs/create": {
    title: "Create Job Listing",
    content:
      "Publish a staffing request with role, pay, and site details.\n\nIncomplete listings stay draft until required fields are filled.",
    quickTips: ["Attach documents Pros need before the first shift."]
  },
  "/app/inbox": {
    title: "Messages & Inbox",
    content:
      "Conversations between employers, workers, and support.\n\nRespond quickly on shift-day threads to avoid no-shows.",
    quickTips: ["Pin threads tied to today’s shifts."]
  },
  "/app/orgs": {
    title: "Organizations",
    content:
      "Top-level company records. Brands, legal entities, and locations hang under an organization.\n\nKeep legal names accurate for invoices and tax.",
    quickTips: ["Verify org status before creating payroll entities."]
  },
  "/app/legal-entities": {
    title: "Legal Entities",
    content:
      "Tax and contracting entities used for payroll and invoicing.\n\nAttach locations and bank accounts to the correct entity.",
    quickTips: ["One location should map to one paying legal entity."]
  },
  "/app/brands": {
    title: "Brands",
    content:
      "Customer-facing brand identities under an organization.\n\nJobs and locations can inherit brand presentation.",
    quickTips: ["Use brands when the same org operates multiple storefronts."]
  },
  "/app/locations": {
    title: "Spatial & Location Assets",
    content:
      "Work zones, check-in geofences, parking notes, and manager contacts.\n\nWorkers can only clock in within ~200m of the location pin.",
    quickTips: [
      "Attach locations to the right legal entity for payroll tax.",
      "Add parking / lockbox notes to cut arrival delays."
    ]
  },
  "/app/shifts": {
    title: "Shifts",
    content:
      "Scheduled work blocks tied to jobs and locations.\n\nTrack fill rate, check-ins, and exceptions here.",
    quickTips: ["Unfilled shifts within 24h need outreach or rate boosts."]
  },
  "/app/shifts/ops": {
    title: "Shift Operations",
    content:
      "Live ops view for check-ins, replacements, and incidents during active shifts.",
    quickTips: ["Escalate no-shows within the first 15 minutes."]
  },
  "/app/applications": {
    title: "Applications",
    content:
      "Candidates who applied to your listings. Review fit, docs, and approve or decline.\n\nApproved applicants become eligible for matching.",
    quickTips: ["Block applicants missing ID or certificates before shift day."]
  },
  "/app/workers": {
    title: "Staff and Applicant Roster",
    content:
      "Employee and applicant profiles, skills, and compliance.\n\nWorkers need verified ID and certificates before active shifts.",
    quickTips: [
      "ACTIVE = cleared to work; PENDING = docs missing; BLOCKED = suspended."
    ]
  },
  "/app/workers/favorites": {
    title: "Favorite Workers",
    content:
      "Shortlist of preferred Pros for faster rehiring on recurring shifts.",
    quickTips: ["Favorites still need valid verification to check in."]
  },
  "/app/documents": {
    title: "Documents",
    content:
      "Uploaded IDs, certificates, and contracts awaiting review or already verified.",
    quickTips: ["Reject blurry IDs early — they block shift matching."]
  },
  "/app/documents/upload": {
    title: "Upload Document",
    content:
      "Submit a document for verification. Choose the correct type so reviewers see the right checklist.",
    quickTips: ["Use clear, well-lit photos of the full document."]
  },
  "/app/upload": {
    title: "File Upload",
    content: "Generic file upload into the HRM document pipeline.",
    quickTips: ["Prefer PDF or high-resolution images."]
  },
  "/app/finance": {
    title: "Payroll and Ledger Control",
    content:
      "Double-entry style ledger for shifts worked.\n\nCompleted shifts create PENDING_PAYMENT lines; after supervisor verify they settle on the next billing cycle.",
    quickTips: ["Reconcile disputed shifts before the billing cutoff."]
  },
  "/app/transactions": {
    title: "Transaction Register",
    content:
      "Payment movements — bank transfers, card charges, and adjustments linked to workers or orgs.",
    quickTips: ["Match last-4 digits when reconciling card or bank rows."]
  },
  "/app/audit/user": {
    title: "User Audit Log",
    content:
      "Who changed what on profiles, roles, and sensitive settings.\n\nUse filters when investigating access or approval issues.",
    quickTips: ["Export ranges when preparing compliance reviews."]
  },
  "/app/audit/system": {
    title: "System Audit Log",
    content:
      "Platform-level events: jobs, integrations, and automated actions.",
    quickTips: ["Correlate timestamps with X-Correlation-Id in backend logs."]
  },
  "/app/verification": {
    title: "Document Verification",
    content:
      "Review queue for IDs and certificates. Approve only when authenticity and expiry are clear.",
    quickTips: ["Never approve cropped or expired credentials."]
  },
  "/app/reviews": {
    title: "Review Queues",
    content:
      "Four-eye and quality queues — attire, skills, and admin decisions.",
    quickTips: ["Leave a short reason when rejecting so workers can fix issues."]
  },
  "/app/admin/config": {
    title: "Admin Configuration",
    content:
      "Thresholds, feature flags, and operational rules for the HRM app.",
    quickTips: ["Change rules in lower environments before production."]
  },
  "/app/admin/employer-verification": {
    title: "Employer Verification",
    content:
      "Approve employer organizations before they can post jobs or pay workers.",
    quickTips: ["Confirm legal entity and bank details before approval."]
  },
  "/app/support": {
    title: "Help Center",
    content: "Self-serve help articles and contact paths for workers and employers.",
    quickTips: ["Link workers to cancellation policy before shift disputes."]
  },
  "/app/support/cancellation-policy": {
    title: "Cancellation Policy",
    content:
      "Rules for late cancels, no-shows, and fee implications for both sides.",
    quickTips: ["Cite policy clauses when resolving disputes."]
  },
  "/app/settings": {
    title: "Account Settings",
    content:
      "Profile, security, billing instruments, and workspace preferences.\n\nPick a section on the left — this guide updates for that section.",
    quickTips: ["Bank and card data is profile-scoped and stored masked on Core."]
  },
  "/app/profile": {
    title: "My Profile",
    content:
      "Your public and private profile data, photos, and role shells (worker / employer / admin).",
    quickTips: ["Keep phone and email verified to unlock full access."]
  },
  "/app/profile/new": {
    title: "Create Profile",
    content: "Add another profile shell under your user for a different role or org context.",
    quickTips: ["Each profile has its own bank/card instruments."]
  },
  "/app/job-roles": {
    title: "Job Roles",
    content:
      "Catalog of roles used when creating jobs. Skills and certificates attach here.",
    quickTips: ["Keep role names consistent across brands."]
  },
  "/app/industries": {
    title: "Industries / Categories",
    content: "Grouping for job roles — hospitality, logistics, etc.",
    quickTips: ["Categories drive marketplace browse filters."]
  },
  "/app/skills": {
    title: "Skills Catalog",
    content: "Skills linked to roles and worker profiles for matching.",
    quickTips: ["Require assessments only where risk justifies it."]
  },
  "/app/certificates": {
    title: "Certificates Catalog",
    content: "Certificate types workers may need (food safety, forklift, etc.).",
    quickTips: ["Set expiry tracking for time-limited certs."]
  },
  "/app/document-types": {
    title: "Document Types",
    content: "Metadata for uploads — ID, contract, W-9, and so on.",
    quickTips: ["Map each upload flow to a single document type."]
  }
};

/** Settings left-nav section → guide (overrides /app/settings). */
export const SETTINGS_SECTION_GUIDES: Record<string, ScreenGuide> = {
  account: {
    title: "Account profile",
    content:
      "Update display name, contact details, and public profile fields.\n\nChanges apply to the active profile shell, not every profile under your user.",
    quickTips: ["Verify email and mobile after changing them."]
  },
  security: {
    title: "Security",
    content:
      "Password and two-step preferences for this account.\n\nUse a unique password; prefer enabling 2-step where available.",
    quickTips: ["Sign out other sessions after a password change."]
  },
  plan: {
    title: "Plan & billing",
    content:
      "Subscription plan, invoices, and payment methods for the workspace.\n\nBank accounts and cards used for payouts live in their own Settings sections.",
    quickTips: ["Downgrades take effect at the end of the billing period."]
  },
  notifications: {
    title: "Notifications",
    content:
      "Choose which events reach you on email, SMS, or in-app.\n\nShift-day alerts should stay on for ops roles.",
    quickTips: ["Quiet hours only suppress non-critical channels."]
  },
  team: {
    title: "Team & permissions",
    content:
      "Invite teammates and assign roles that unlock HRM screens.\n\nLeast privilege: finance roles do not need document content access.",
    quickTips: ["Review team access after org structure changes."]
  },
  app: {
    title: "Application settings",
    content:
      "Language, time zone, and workspace defaults for this browser/profile.",
    quickTips: ["Time zone affects shift display and cutoffs."]
  },
  bank: {
    title: "Bank accounts (US ACH)",
    content:
      "Add payout accounts with bank name, account holder, 9-digit routing number, account number, and Checking/Savings.\n\nWe store only masked routing/account plus a token — never the full numbers after save.\n\nUS rules: EFTA / Regulation E, PCI-DSS, and state privacy laws (CCPA/CPRA) apply to how payment data is secured.",
    quickTips: [
      "Routing numbers are 9 digits; blur the field to auto-suggest bank name when known.",
      "Prefer Checking for payroll deposits unless your bank requires Savings."
    ]
  },
  cards: {
    title: "Credit cards",
    content:
      "Save a card for billing: holder name, number, expiry, and CVV on entry.\n\nCVV is validated then discarded — it is never stored. Only brand, last four, expiry, and a token remain.\n\nUS rules: TILA / Regulation Z, PCI-DSS, and CCPA/CPRA govern disclosures and card-data handling.",
    quickTips: [
      "Use the numeric keypad on mobile for number, expiry, and CVV.",
      "Replace expired cards before the next billing cycle."
    ]
  },
  org: {
    title: "Organization profile",
    content:
      "Org-level verification and company profile visible to admins.\n\nKeep legal name and verification status in sync with employer approval.",
    quickTips: ["Only org admins see this section."]
  }
};

export function resolveScreenGuide(pathname: string): ScreenGuide {
  const normalized = pathname.replace(/\/+$/, "") || "/";
  if (BY_PATH[normalized]) {
    return BY_PATH[normalized];
  }
  let best: ScreenGuide | null = null;
  let bestLen = -1;
  for (const [path, guide] of Object.entries(BY_PATH)) {
    if (normalized === path || normalized.startsWith(path + "/")) {
      if (path.length > bestLen) {
        best = guide;
        bestLen = path.length;
      }
    }
  }
  return best ?? DEFAULT_GUIDE;
}
