export type PhotoApprovalStatus =
  | "waiting_approval"
  | "approved"
  | "rejected"
  | "more_info_needed";

export type ProfilePhoto = {
  id: string;
  /** Object URL or remote/mock data URL for UI preview */
  url: string;
  status: PhotoApprovalStatus;
  statusNote: string;
  createdAt: string;
  /** true for seeded demo placeholders */
  isMock?: boolean;
};

export const PHOTO_STATUS_META: Record<
  PhotoApprovalStatus,
  { label: string; tip: string; tone: "yellow" | "green" | "red" | "blue" }
> = {
  waiting_approval: {
    label: "Waiting Approval",
    tip: "Your photo is waiting for admin review.",
    tone: "yellow",
  },
  approved: {
    label: "Approved",
    tip: "Approved and can be used on your profile.",
    tone: "green",
  },
  rejected: {
    label: "Rejected",
    tip: "Rejected. Please upload a clearer photo that meets guidelines.",
    tone: "red",
  },
  more_info_needed: {
    label: "More Info Needed",
    tip: "More information is needed before this photo can be approved.",
    tone: "blue",
  },
};

export function photoTooltip(photo: ProfilePhoto): string {
  const meta = PHOTO_STATUS_META[photo.status];
  const note = photo.statusNote?.trim() || meta.tip;
  return `${meta.label} — ${note}`;
}

const STORAGE_KEY = "hrm.profile.photos.v1";

function demoSeed(): ProfilePhoto[] {
  const now = Date.now();
  return [
    {
      id: "demo_waiting",
      url: "https://i.pravatar.cc/240?img=12",
      status: "waiting_approval",
      statusNote: "Submitted for review. An admin will check this photo soon.",
      createdAt: new Date(now - 86400000).toISOString(),
      isMock: true,
    },
    {
      id: "demo_approved",
      url: "https://i.pravatar.cc/240?img=32",
      status: "approved",
      statusNote: "Approved. This photo can be used on your public profile.",
      createdAt: new Date(now - 172800000).toISOString(),
      isMock: true,
    },
    {
      id: "demo_rejected",
      url: "https://i.pravatar.cc/240?img=15",
      status: "rejected",
      statusNote:
        "Rejected: Face is not clearly visible. Please upload a clearer photo.",
      createdAt: new Date(now - 259200000).toISOString(),
      isMock: true,
    },
    {
      id: "demo_more",
      url: "https://i.pravatar.cc/240?img=47",
      status: "more_info_needed",
      statusNote:
        "More info needed: Please upload a second photo showing your ID next to this portrait.",
      createdAt: new Date(now - 345600000).toISOString(),
      isMock: true,
    },
  ];
}

export function loadProfilePhotos(): ProfilePhoto[] {
  if (typeof window === "undefined") return demoSeed();
  try {
    const raw = window.localStorage.getItem(STORAGE_KEY);
    if (!raw) {
      const seed = demoSeed();
      window.localStorage.setItem(STORAGE_KEY, JSON.stringify(seed));
      return seed;
    }
    const parsed = JSON.parse(raw) as ProfilePhoto[];
    return Array.isArray(parsed) ? parsed : demoSeed();
  } catch {
    return demoSeed();
  }
}

export function saveProfilePhotos(photos: ProfilePhoto[]): void {
  if (typeof window === "undefined") return;
  window.localStorage.setItem(STORAGE_KEY, JSON.stringify(photos));
}
