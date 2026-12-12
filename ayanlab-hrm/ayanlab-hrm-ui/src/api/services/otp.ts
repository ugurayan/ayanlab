import { http } from "../client";

export type OtpChannel = "email" | "sms";

export async function requestOtp(channel: OtpChannel, destination: string, purpose: string) {
  const res = await http.post("/auth/otp/request", { channel, destination, purpose });
  return res.data?.data ?? res.data;
}

export async function verifyOtp(challengeId: string, code: string, channel: OtpChannel) {
  const res = await http.post("/auth/otp/verify", { challengeId, code, channel });
  return res.data?.data ?? res.data;
}
