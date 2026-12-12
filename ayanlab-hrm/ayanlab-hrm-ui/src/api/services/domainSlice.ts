import { http } from "../client";
import { unwrapHrmData } from "../hrmApi";

export type ReviewItemDto = {
  id: string;
  itemType: string;
  subjectUserId?: string | null;
  payloadKey?: string | null;
  status: string;
  priority: number;
  slaDueAt?: string | null;
  refEntityId?: string | null;
};

export type OpsBookingDto = {
  id: string;
  workerId?: string;
  workerName: string;
  shiftId?: string;
  shiftName: string;
  startsAt: string;
  status: string;
  rating?: number | null;
};

export type EmployerShiftDto = {
  id: string;
  title?: string;
  startsAt: string;
  status?: string;
  capacity?: number;
  stopHiring?: boolean;
};

export type FavoriteDto = {
  id: string;
  workerId: string;
  role?: string;
  rating?: number;
  eligible: boolean;
  invited: boolean;
};

export type EmployerVerifDto = {
  id: string;
  companyName: string;
  taxId?: string;
  contactEmail?: string;
  status: string;
  submittedAt?: string;
  createdAt?: string;
};

export async function listReviewItems(status?: string): Promise<ReviewItemDto[]> {
  const res = await http.get("/admin/review-items", { params: status ? { status } : {} });
  return unwrapHrmData<ReviewItemDto[]>(res.data);
}

export async function claimReviewItem(id: string): Promise<ReviewItemDto> {
  const res = await http.post(`/admin/review-items/${id}/claim`);
  return unwrapHrmData<ReviewItemDto>(res.data);
}

export async function decideReviewItem(
  id: string,
  decision: string,
  reasonCode?: string,
  note?: string
): Promise<ReviewItemDto> {
  const res = await http.post(`/admin/review-items/${id}/decisions`, {
    decision,
    reasonCode,
    note
  });
  return unwrapHrmData<ReviewItemDto>(res.data);
}

export async function listEmployerBookings(): Promise<OpsBookingDto[]> {
  const res = await http.get("/employer/bookings");
  const rows = unwrapHrmData<OpsBookingDto[]>(res.data);
  return (rows ?? []).map((r) => ({
    ...r,
    startsAt: typeof r.startsAt === "string" ? r.startsAt : new Date(r.startsAt as unknown as string).toISOString()
  }));
}

export async function listEmployerShifts(): Promise<EmployerShiftDto[]> {
  const res = await http.get("/employer/shifts");
  return unwrapHrmData<EmployerShiftDto[]>(res.data) ?? [];
}

export async function employerCheckIn(bookingId: string) {
  const res = await http.post(`/employer/bookings/${bookingId}/check-in`);
  return unwrapHrmData(res.data);
}

export async function employerComplete(bookingId: string) {
  const res = await http.post(`/employer/bookings/${bookingId}/complete`);
  return unwrapHrmData(res.data);
}

export async function employerNoShow(bookingId: string) {
  const res = await http.post(`/employer/bookings/${bookingId}/no-show`);
  return unwrapHrmData(res.data);
}

export async function employerRate(bookingId: string, stars: number, note?: string) {
  const res = await http.post(`/employer/bookings/${bookingId}/rating`, { stars, note });
  return unwrapHrmData(res.data);
}

export async function employerCancelShift(shiftId: string, reason: string) {
  const res = await http.post(`/employer/shifts/${shiftId}/cancel`, { reason });
  return unwrapHrmData(res.data);
}

export async function listFavorites(): Promise<FavoriteDto[]> {
  const res = await http.get("/employer/favorites");
  return unwrapHrmData<FavoriteDto[]>(res.data) ?? [];
}

export async function inviteFavorite(workerId: string): Promise<FavoriteDto> {
  const res = await http.post(`/employer/favorites/${workerId}/invite`);
  return unwrapHrmData<FavoriteDto>(res.data);
}

/** Soft-remove: mark ineligible via upsert. */
export async function removeFavorite(workerId: string): Promise<FavoriteDto> {
  const res = await http.post("/employer/favorites", {
    workerId,
    role: null,
    rating: null,
    eligible: false
  });
  return unwrapHrmData<FavoriteDto>(res.data);
}

export async function listEmployerVerifications(status?: string): Promise<EmployerVerifDto[]> {
  const res = await http.get("/admin/employer-verifications", {
    params: status && status !== "all" ? { status } : {}
  });
  return unwrapHrmData<EmployerVerifDto[]>(res.data) ?? [];
}

export async function decideEmployerVerification(
  id: string,
  status: string,
  reason?: string,
  note?: string
): Promise<EmployerVerifDto> {
  const res = await http.post(`/admin/employer-verifications/${id}/decision`, {
    status,
    reason,
    note
  });
  return unwrapHrmData<EmployerVerifDto>(res.data);
}
