import { http } from "../client";
import { endpoints } from "../endpoints";
import { unwrapHrmData } from "../hrmApi";

export const NOTIFICATION_EVENT_TYPES = [
  "LOGIN",
  "PASSWORD_UPDATE",
  "JOB_APPLICATION_UPDATES",
  "SHIFT_REMINDER",
  "SHIFT_UPDATES",
  "SOMEONE_FOLLOWS_ME",
  "JOB_POSTING_REPLIES",
  "NEW_JOBS",
  "PAYMENTS",
  "COMPANY_UPDATES",
  "DOCUMENT_VERIFICATION",
  "SECURITY_ALERTS",
  "MENTIONS",
  "MESSAGES",
] as const;

export type NotificationEventType = (typeof NOTIFICATION_EVENT_TYPES)[number];

export type NotificationChannels = {
  sms: boolean;
  email: boolean;
  pullNotification: boolean;
  internalMessage: boolean;
};

export type ProfileNotificationPreference = NotificationChannels & {
  eventType: NotificationEventType | string;
};

export type NotificationChannelKey = keyof NotificationChannels;

export const NOTIFICATION_CHANNEL_KEYS: NotificationChannelKey[] = [
  "sms",
  "email",
  "pullNotification",
  "internalMessage",
];

const DEFAULT_CHANNELS: Record<NotificationEventType, NotificationChannels> = {
  LOGIN: { sms: true, email: true, pullNotification: true, internalMessage: true },
  PASSWORD_UPDATE: { sms: true, email: true, pullNotification: true, internalMessage: true },
  JOB_APPLICATION_UPDATES: { sms: false, email: true, pullNotification: true, internalMessage: true },
  SHIFT_REMINDER: { sms: false, email: true, pullNotification: true, internalMessage: true },
  SHIFT_UPDATES: { sms: false, email: true, pullNotification: true, internalMessage: true },
  SOMEONE_FOLLOWS_ME: { sms: false, email: true, pullNotification: true, internalMessage: true },
  JOB_POSTING_REPLIES: { sms: false, email: true, pullNotification: true, internalMessage: true },
  NEW_JOBS: { sms: false, email: true, pullNotification: true, internalMessage: true },
  PAYMENTS: { sms: true, email: true, pullNotification: false, internalMessage: true },
  COMPANY_UPDATES: { sms: false, email: true, pullNotification: true, internalMessage: true },
  DOCUMENT_VERIFICATION: { sms: true, email: true, pullNotification: false, internalMessage: true },
  SECURITY_ALERTS: { sms: true, email: true, pullNotification: true, internalMessage: true },
  MENTIONS: { sms: false, email: true, pullNotification: true, internalMessage: true },
  MESSAGES: { sms: false, email: true, pullNotification: true, internalMessage: true },
};

export function defaultPreferences(): ProfileNotificationPreference[] {
  return NOTIFICATION_EVENT_TYPES.map((eventType) => ({
    eventType,
    ...DEFAULT_CHANNELS[eventType],
  }));
}

export async function listProfileNotificationPreferences(): Promise<ProfileNotificationPreference[]> {
  const res = await http.get(endpoints.profileNotificationPreferences.list);
  const rows = unwrapHrmData<ProfileNotificationPreference[]>(res.data);
  return mergeWithDefaults(Array.isArray(rows) ? rows : []);
}

export async function saveProfileNotificationPreferences(
  preferences: ProfileNotificationPreference[]
): Promise<ProfileNotificationPreference[]> {
  const res = await http.put(endpoints.profileNotificationPreferences.save, preferences);
  const rows = unwrapHrmData<ProfileNotificationPreference[]>(res.data);
  return mergeWithDefaults(Array.isArray(rows) ? rows : preferences);
}

function mergeWithDefaults(rows: ProfileNotificationPreference[]): ProfileNotificationPreference[] {
  const byType = new Map(rows.map((r) => [String(r.eventType).toUpperCase(), r]));
  return NOTIFICATION_EVENT_TYPES.map((eventType) => {
    const hit = byType.get(eventType);
    if (!hit) return { eventType, ...DEFAULT_CHANNELS[eventType] };
    return {
      eventType,
      sms: Boolean(hit.sms),
      email: Boolean(hit.email),
      pullNotification: Boolean(hit.pullNotification),
      internalMessage: Boolean(hit.internalMessage),
    };
  });
}
