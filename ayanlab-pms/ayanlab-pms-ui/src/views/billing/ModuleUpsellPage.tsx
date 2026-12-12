import { useNavigate } from "react-router-dom";
import { Card, CardContent, CardHeader, CardTitle } from "../../ui/components/Card";
import { Button } from "../../ui/components/Button";
import { Badge } from "../../ui/components/Badge";
import { MODULES, formatMonthlyPrice, type ModuleId } from "../../config/modules";
import { useLocale } from "../../state/locale";

/**
 * Shown in place of a page whose module is either not open to the current persona (`role`)
 * or not purchased by the organization (`purchase`). Modules are sold separately (per-module pricing).
 */
export function ModuleUpsellPage({ module, reason }: { module: ModuleId; reason: "role" | "purchase" }) {
  const { t, locale } = useLocale();
  const navigate = useNavigate();
  const def = MODULES[module];

  let price: string;
  try {
    price = formatMonthlyPrice(def.monthlyCents, locale);
  } catch {
    price = formatMonthlyPrice(def.monthlyCents, "en-US");
  }

  return (
    <div className="mx-auto max-w-2xl">
      <Card>
        <CardHeader>
          <div className="flex flex-wrap items-center justify-between gap-2">
            <CardTitle>{t(`modules.${def.key}.name`)}</CardTitle>
            <Badge tone="warn">{reason === "role" ? t("modules.roleRestricted") : t("modules.notPurchased")}</Badge>
          </div>
        </CardHeader>
        <CardContent className="space-y-4">
          <p className="text-sm text-[rgb(var(--text))]">{t(`modules.${def.key}.description`)}</p>

          {reason === "purchase" ? (
            <div className="rounded-xl border border-[rgb(var(--border))] bg-[rgb(var(--surface-muted))] p-4">
              <p className="text-sm font-semibold text-[rgb(var(--text))]">
                {price}
                <span className="font-normal text-[rgb(var(--text-muted))]"> {t("modules.perMonth")}</span>
              </p>
              <p className="mt-1 text-xs text-[rgb(var(--text-muted))]">{t("modules.priceNote")}</p>
              <Button className="mt-3" onClick={() => navigate("/app/settings/subscriptions")}>
                {t("modules.addModule")}
              </Button>
            </div>
          ) : (
            <p className="text-xs text-[rgb(var(--text-muted))]">{t("modules.roleRestrictedHint")}</p>
          )}
        </CardContent>
      </Card>
    </div>
  );
}
