import { useEffect, useState } from "react";
import { apiBlobUrl, money } from "../api";
import { useData, useCan } from "../useData";
import type { Product, ProductCategory, Session } from "../types";
import { Badge, Button, Card, ErrorBox, PageHeader, Table, Empty } from "../components/ui";
import { ProductForm } from "../components/ProductForm";
import { useT } from "../i18n/locale";

/** Small product image. Attachments need the session token, so the image is loaded as a blob URL. */
function ProductThumb({ session, attachmentId }: { session: Session; attachmentId?: string }) {
  const [src, setSrc] = useState<string | null>(null);
  useEffect(() => {
    if (!attachmentId) return;
    let url: string | null = null;
    let cancelled = false;
    apiBlobUrl(`/crm/api/attachments/${attachmentId}/download`, session)
      .then((u) => {
        if (cancelled) URL.revokeObjectURL(u);
        else {
          url = u;
          setSrc(u);
        }
      })
      .catch(() => setSrc(null));
    return () => {
      cancelled = true;
      if (url) URL.revokeObjectURL(url);
    };
  }, [attachmentId, session]);
  return (
    <div className="product-thumb">
      {src ? <img src={src} alt="" /> : <span aria-hidden="true">▢</span>}
    </div>
  );
}

/** Product list with brand, model, SKU, price (excl. tax), tax and status. Edit opens the product form. */
export function Products({ session }: { session: Session }) {
  const { t, tOr } = useT();
  const can = useCan(session);
  const [editing, setEditing] = useState<Product | "new" | null>(null);
  const [q, setQ] = useState("");
  const [categoryId, setCategoryId] = useState("");
  const products = useData<Product[]>(`/crm/api/products${q ? `?q=${encodeURIComponent(q)}` : ""}`, session, []);
  const categories = useData<ProductCategory[]>("/crm/api/product-categories", session, []);
  const categoryName = new Map(categories.data.map((c) => [c.id, c.name]));
  const rows = products.data.filter((p) => !categoryId || p.categoryId === categoryId);

  return (
    <>
      <PageHeader title={t("products.title")} subtitle={t("products.subtitle")} actions={<>
        <input className="search" placeholder={t("products.search")} value={q} onChange={(e) => setQ(e.target.value)} />
        <select value={categoryId} onChange={(e) => setCategoryId(e.target.value)}>
          <option value="">{t("productForm.allCategories")}</option>
          {categories.data.map((c) => <option key={c.id} value={c.id}>{c.name}</option>)}
        </select>
        {can("crm:products:create") && <Button onClick={() => setEditing("new")}>{t("products.new")}</Button>}
      </>} />
      <ErrorBox message={products.error} />
      <Card>
        {products.loading ? <p className="muted">{t("common.loading")}</p> : rows.length === 0 ? <Empty text={t("products.empty")} /> : (
          <Table headers={["", t("productForm.brand"), t("productForm.model"), t("col.name"), t("col.sku"), t("productForm.category"), t("col.price"), t("col.tax"), t("col.status"), ""]}>
            {rows.map((p) => (
              <tr key={p.id}>
                <td><ProductThumb session={session} attachmentId={p.imageAttachmentId} /></td>
                <td>{p.brand || t("common.dash")}</td>
                <td>{p.model || t("common.dash")}</td>
                <td><strong>{p.name}</strong></td>
                <td>{p.sku || t("common.dash")}</td>
                <td>{p.categoryId ? categoryName.get(p.categoryId) ?? t("common.dash") : t("common.dash")}</td>
                <td>{money(p.unitPrice, p.currency)}{p.measurementUnit ? ` / ${p.measurementUnit}` : ""}</td>
                <td>{p.taxRate}%</td>
                <td>{p.active ? <Badge tone="good">{t("common.active")}</Badge> : <Badge>{tOr("common.inactive", "Inactive")}</Badge>}</td>
                <td className="right">{can("crm:products:update") && <Button variant="ghost" onClick={() => setEditing(p)}>{t("common.edit")}</Button>}</td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
      {editing && (
        <ProductForm
          session={session}
          product={editing === "new" ? undefined : editing}
          onClose={() => setEditing(null)}
          onSaved={() => {
            setEditing(null);
            products.reload();
            categories.reload();
          }}
        />
      )}
    </>
  );
}
