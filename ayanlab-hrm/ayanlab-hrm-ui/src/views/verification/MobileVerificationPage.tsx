import React, { useState, useEffect } from "react";
import { useSearchParams, useNavigate } from "react-router-dom";
import { Card, CardContent, CardHeader, CardTitle } from "../../ui/components/Card";
import { Button } from "../../ui/components/Button";
import { Input } from "../../ui/components/Input";
import { useTranslations } from "../../state/i18n";
import { TEXTS } from "./i18n";
import { requestOtp, verifyOtp } from "../../api/services/otp";
import { CheckCircle2, XCircle, Loader2 } from "lucide-react";

export function MobileVerificationPage() {
  const [searchParams] = useSearchParams();
  const navigate = useNavigate();
  const copy = useTranslations(TEXTS);
  const [mobile, setMobile] = useState("");
  const [code, setCode] = useState("");
  const [challengeId, setChallengeId] = useState("");
  const [step, setStep] = useState<"enter-mobile" | "enter-code" | "verified" | "error">("enter-mobile");
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState("");
  const [countdown, setCountdown] = useState(0);

  useEffect(() => {
    const mobileParam = searchParams.get("mobile");
    if (mobileParam) {
      setMobile(mobileParam);
    } else {
      const saved = localStorage.getItem("user_mobile");
      if (saved) setMobile(saved);
    }
  }, [searchParams]);

  useEffect(() => {
    if (countdown > 0) {
      const timer = setTimeout(() => setCountdown(countdown - 1), 1000);
      return () => clearTimeout(timer);
    }
  }, [countdown]);

  const handleSendCode = async () => {
    if (!mobile.trim() || mobile.replace(/\D/g, "").length < 10) {
      setError(copy.mobile?.errors?.invalidMobile || "Enter a valid mobile number");
      return;
    }
    setLoading(true);
    setError("");
    try {
      const result = await requestOtp("sms", mobile.trim(), "hrm_mobile_verify");
      setChallengeId(result.challengeId || result.id || "");
      localStorage.setItem("user_mobile", mobile);
      setStep("enter-code");
      setCountdown(60);
    } catch {
      setError(copy.mobile?.errors?.sendFailed || "Failed to send code");
    } finally {
      setLoading(false);
    }
  };

  const handleVerify = async () => {
    if (!code.trim() || !challengeId) {
      setError(copy.mobile?.errors?.codeRequired || "Enter the code");
      return;
    }
    setLoading(true);
    setError("");
    try {
      const result = await verifyOtp(challengeId, code.trim(), "sms");
      if (result.valid) {
        setStep("verified");
        setTimeout(() => navigate("/app/dashboard"), 1500);
      } else {
        setError(result.message || copy.mobile?.errors?.verifyFailed || "Verification failed");
        setStep("error");
      }
    } catch {
      setError(copy.mobile?.errors?.verifyFailed || "Verification failed");
      setStep("error");
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="min-h-screen flex items-center justify-center bg-slate-50 p-4">
      <Card className="w-full max-w-md">
        <CardHeader>
          <CardTitle className="text-xl">{copy.mobile?.title || "Verify mobile"}</CardTitle>
        </CardHeader>
        <CardContent className="space-y-4">
          {step === "enter-mobile" && (
            <>
              <Input
                type="tel"
                placeholder="+1 555 123 4567"
                value={mobile}
                onChange={(e) => setMobile(e.target.value)}
                disabled={loading}
              />
              {error && <div className="text-sm text-rose-600">{error}</div>}
              <Button onClick={handleSendCode} disabled={loading || !mobile.trim()} className="w-full">
                {loading ? <Loader2 className="w-4 h-4 animate-spin" /> : "Send code"}
              </Button>
            </>
          )}
          {step === "enter-code" && (
            <>
              <Input
                type="text"
                value={code}
                onChange={(e) => setCode(e.target.value.replace(/\D/g, "").slice(0, 6))}
                maxLength={6}
                className="text-center text-2xl tracking-widest"
                disabled={loading}
              />
              {error && <div className="text-sm text-rose-600">{error}</div>}
              <Button onClick={handleVerify} disabled={loading || !code.trim()} className="w-full">
                {loading ? <Loader2 className="w-4 h-4 animate-spin" /> : "Verify"}
              </Button>
              {countdown === 0 && (
                <Button variant="ghost" onClick={handleSendCode} className="w-full text-sm">
                  Resend code
                </Button>
              )}
            </>
          )}
          {step === "verified" && (
            <div className="text-center space-y-3 py-4">
              <CheckCircle2 className="w-16 h-16 text-green-600 mx-auto" />
              <p className="font-semibold text-green-700">Mobile verified</p>
            </div>
          )}
          {step === "error" && (
            <div className="text-center space-y-3 py-4">
              <XCircle className="w-16 h-16 text-rose-600 mx-auto" />
              <p className="text-sm text-rose-700">{error}</p>
              <Button onClick={() => { setStep("enter-code"); setError(""); }} className="w-full">
                Retry
              </Button>
            </div>
          )}
        </CardContent>
      </Card>
    </div>
  );
}
