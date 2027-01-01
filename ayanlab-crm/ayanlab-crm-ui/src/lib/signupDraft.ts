/**
 * Sign-up wizard draft, kept in localStorage so the wizard survives a reload and back/forward navigation.
 *
 * The password is never stored. Tokens are never stored here either: they live in the session only.
 */

export type WizardStep = "personal" | "organisation" | "review";
export const WIZARD_STEPS: WizardStep[] = ["personal", "organisation", "review"];

export interface OrgChoice {
  id: string;
  name: string;
  code: string;
}

/** Progress of the final submit. Each stage is recorded once it succeeds, so a retry does not repeat it. */
export type OrgStage = "none" | "created" | "requested";

export interface SignupDraft {
  step: WizardStep;
  /** Furthest step the user has reached. Steps up to here can be revisited. */
  furthest: WizardStep;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  orgMode: "create" | "join";
  orgName: string;
  orgDescription: string;
  orgQuery: string;
  selectedOrg: OrgChoice | null;
  joinMessage: string;
  /** Account exists on the server (register succeeded). */
  accountCreated: boolean;
  orgStage: OrgStage;
}

const KEY = "ayanlab.crm.signup.draft.v1";

/** A draft is kept at most one hour from when it was started, then it is dropped. */
export const DRAFT_MAX_AGE_MS = 60 * 60 * 1000;

interface StoredDraft {
  /** When the draft was started (not when it was last saved), so the one-hour limit is fixed. */
  startedAt: number;
  draft: SignupDraft;
}

export const EMPTY_DRAFT: SignupDraft = {
  step: "personal",
  furthest: "personal",
  firstName: "",
  lastName: "",
  email: "",
  phone: "",
  orgMode: "create",
  orgName: "",
  orgDescription: "",
  orgQuery: "",
  selectedOrg: null,
  joinMessage: "",
  accountCreated: false,
  orgStage: "none"
};

export function loadDraft(): SignupDraft {
  try {
    const raw = localStorage.getItem(KEY);
    if (!raw) return EMPTY_DRAFT;
    const stored = JSON.parse(raw) as Partial<StoredDraft>;
    const startedAt = typeof stored.startedAt === "number" ? stored.startedAt : 0;
    if (!stored.draft || Date.now() - startedAt > DRAFT_MAX_AGE_MS) {
      clearDraft();
      return EMPTY_DRAFT;
    }
    const parsed = stored.draft as Partial<SignupDraft>;
    const step = WIZARD_STEPS.includes(parsed.step as WizardStep) ? (parsed.step as WizardStep) : "personal";
    const furthest = WIZARD_STEPS.includes(parsed.furthest as WizardStep) ? (parsed.furthest as WizardStep) : step;
    return { ...EMPTY_DRAFT, ...parsed, step, furthest };
  } catch {
    return EMPTY_DRAFT;
  }
}

/** When the stored draft was started, or null when there is none. */
export function draftStartedAt(): number | null {
  try {
    const raw = localStorage.getItem(KEY);
    if (!raw) return null;
    const stored = JSON.parse(raw) as Partial<StoredDraft>;
    return typeof stored.startedAt === "number" ? stored.startedAt : null;
  } catch {
    return null;
  }
}

export function saveDraft(draft: SignupDraft) {
  const previous = draftStartedAt();
  // An expired draft is never written again: the open form would otherwise bring its old values back.
  if (previous !== null && Date.now() - previous > DRAFT_MAX_AGE_MS) return;
  const startedAt = previous ?? Date.now();
  const stored: StoredDraft = { startedAt, draft };
  localStorage.setItem(KEY, JSON.stringify(stored));
}

export function clearDraft() {
  localStorage.removeItem(KEY);
}
