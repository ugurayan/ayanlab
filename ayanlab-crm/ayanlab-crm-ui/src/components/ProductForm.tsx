import { useState } from "react";
import { api } from "../api";
import { useData } from "../useData";
import type { Product, ProductCategory, Session } from "../types";
import { useT } from "../i18n/locale";
import { Button, ErrorBox, Field, Modal } from "./ui";

const CURRENCIES = ["USD", "EUR", "GBP", "TRY", "NGN", "INR"] as const;
const NEW_CATEGORY = "__new__";

interface Draft {
  sku: string;
  name: string;
  brand: string;
  model: string;
  measurementUnit: string;
  categoryId: string;
  unitPrice: string;
  unitCost: string;
  currency: string;
  taxRate: string;
  description: string;
  active: boolean;
  imageAttachmentId: string | null;
}

/** Product create/edit modal: image, category, name, brand, model, SKU, unit, price, tax and details. */
export function ProductForm({ session, product, onClose, onSaved }: {
  session: Session;
  product?: Product;
  onClose: () => void;
  onSaved: (saved: Product) => void;
}) {
  const { t } = useT();
  const categories = useData<ProductCategory[]>("/crm/api/product-categories", session, []);
  const [draft, setDraft] = useState<Draft>(() => ({
    sku: product?.sku ?? "",
    name: product?.name ?? "",
    brand: product?.brand ?? "",
    model: product?.model ?? "",
    measurementUnit: product?.measurementUnit ?? "",
    categoryId: product?.categoryId ?? "",
    unitPrice: product ? String(product.unitPrice) : "",
    unitCost: product?.unitCost != null ? String(product.unitCost) : "0",
    currency: product?.currency ?? "USD",
    taxRate: product ? String(product.taxRate) : "20",
    description: product?.description ?? "",
    active: product?.active ?? true,
    imageAttachmentId: product?.imageAttachmentId ?? null,
  }));
  const [categoryChoice, setCategoryChoice] = useState<string>(product?.categoryId ?? "");
  const [newCategory, setNewCategory] = useState("");
  const [showMore, setShowMore] = useState(false);
  const [file, setFile] = useState<File | null>(null);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const set = <K extends keyof Draft>(key: K, value: Draft[K]) => setDraft((d) => ({ ...d, [key]: value }));

  async function addCategory(): Promise<string | null> {
    const name = newCategory.trim();
    if (!name) return null;
    const created = await api<ProductCategory>("/crm/api/product-categories", { method: "POST", json: { name } }, session);
    categories.reload();
    setNewCategory("");
    return created.id;
  }

  async function save() {
    setError(null);
    if (!draft.name.trim()) return setError(t("productForm.nameRequired"));
    if (!draft.sku.trim()) return setError(t("productForm.skuRequired"));
    if (draft.unitPrice === "" || Number(draft.unitPrice) < 0) return setError(t("productForm.priceRequired"));
    setSaving(true);
    try {
      let categoryId: string | null = categoryChoice && categoryChoice !== NEW_CATEGORY ? categoryChoice : null;
      if (categoryChoice === NEW_CATEGORY) categoryId = await addCategory();

      const body = {
        sku: draft.sku.trim(),
        name: draft.name.trim(),
        brand: draft.brand.trim() || null,
        model: draft.model.trim() || null,
        measurementUnit: draft.measurementUnit.trim() || null,
        categoryId,
        unitPrice: Number(draft.unitPrice),
        unitCost: Number(draft.unitCost || 0),
        currency: draft.currency,
        taxRate: Number(draft.taxRate || 0),
        description: draft.description.trim() || null,
        active: draft.active,
        imageAttachmentId: draft.imageAttachmentId,
      };
      // The image is an attachment of the product itself, so the product is saved first and the file is uploaded after.
      let saved = product
        ? await api<Product>(`/crm/api/products/${product.id}`, { method: "PUT", json: body }, session)
        : await api<Product>("/crm/api/products", { method: "POST", json: { ...body, imageAttachmentId: null } }, session);

      if (file) {
        const form = new FormData();
        form.append("file", file);
        const attachment = await api<{ id: string }>(`/crm/api/records/PRODUCT/${saved.id}/attachments`, { method: "POST", body: form }, session);
        saved = await api<Product>(`/crm/api/products/${saved.id}`, { method: "PUT", json: { ...body, imageAttachmentId: attachment.id } }, session);
      }
      onSaved(saved);
    } catch (e) {
      setError((e as Error).message);
    } finally {
      setSaving(false);
    }
  }

  return (
    <Modal
      title={product ? t("productForm.editTitle") : t("products.new")}
      onClose={onClose}
      footer={<>
        <Button variant="ghost" onClick={onClose}>{t("common.cancel")}</Button>
        <Button onClick={save} disabled={saving}>{saving ? t("common.saving") : t("common.save")}</Button>
      </>}
    >
      <ErrorBox message={error} />

      <div className="product-image-row">
        <div className="product-image-box">
          {file ? <span className="small muted">{file.name}</span> : draft.imageAttachmentId ? <span className="small muted">{t("productForm.imageSet")}</span> : <span aria-hidden="true">▢</span>}
        </div>
        <div className="product-image-actions">
          <label className="link-btn">
            {t("productForm.uploadImage")}
            <input type="file" accept="image/*" hidden onChange={(e) => setFile(e.target.files?.[0] ?? null)} />
          </label>
          {draft.imageAttachmentId && !file && (
            <button className="link-btn" onClick={() => set("imageAttachmentId", null)}>{t("productForm.removeImage")}</button>
          )}
        </div>
      </div>

      <div className="form-grid">
        <Field label={t("productForm.category")} full>
          <select value={categoryChoice} onChange={(e) => setCategoryChoice(e.target.value)}>
            <option value="">{t("productForm.selectCategory")}</option>
            {categories.data.map((c) => <option key={c.id} value={c.id}>{c.name}</option>)}
            <option value={NEW_CATEGORY}>{t("productForm.createCategory")}</option>
          </select>
        </Field>
        {categoryChoice === NEW_CATEGORY && (
          <Field label={t("productForm.newCategoryName")} full>
            <input value={newCategory} onChange={(e) => setNewCategory(e.target.value)} />
          </Field>
        )}
        <Field label={t("field.name") + " *"} full>
          <input value={draft.name} onChange={(e) => set("name", e.target.value)} />
        </Field>
        <Field label={t("productForm.brand")}>
          <input value={draft.brand} onChange={(e) => set("brand", e.target.value)} />
        </Field>
        <Field label={t("productForm.model")}>
          <input value={draft.model} onChange={(e) => set("model", e.target.value)} />
        </Field>
        <Field label={t("field.sku") + " *"}>
          <input value={draft.sku} onChange={(e) => set("sku", e.target.value)} />
        </Field>
        <Field label={t("productForm.measurementUnit")}>
          <input value={draft.measurementUnit} placeholder={t("productForm.measurementUnitHint")} onChange={(e) => set("measurementUnit", e.target.value)} />
        </Field>
        <Field label={t("productForm.unitPrice")}>
          <div className="price-row">
            <input type="number" min={0} step="0.01" value={draft.unitPrice} onChange={(e) => set("unitPrice", e.target.value)} />
            <select value={draft.currency} onChange={(e) => set("currency", e.target.value)}>
              {CURRENCIES.map((c) => <option key={c} value={c}>{c}</option>)}
            </select>
          </div>
        </Field>
        <Field label={t("productForm.unitCost")}>
          <input type="number" min={0} step="0.01" value={draft.unitCost} onChange={(e) => set("unitCost", e.target.value)} />
        </Field>
        <Field label={t("productForm.taxRate")}>
          <input type="number" min={0} max={100} step="0.01" value={draft.taxRate} onChange={(e) => set("taxRate", e.target.value)} />
        </Field>
        <Field label={t("field.description")} full>
          <textarea rows={3} value={draft.description} onChange={(e) => set("description", e.target.value)} />
        </Field>
      </div>

      {!showMore ? (
        <Button variant="ghost" onClick={() => setShowMore(true)}>{t("activityForm.showMore")}</Button>
      ) : (
        <label className="check-row">
          <input type="checkbox" checked={draft.active} onChange={(e) => set("active", e.target.checked)} />
          <span>{t("common.active")}</span>
        </label>
      )}
    </Modal>
  );
}
