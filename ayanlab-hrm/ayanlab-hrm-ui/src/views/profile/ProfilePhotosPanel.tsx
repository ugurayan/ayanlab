import React, { useMemo, useRef, useState } from "react";
import { ImagePlus, Trash2, X } from "lucide-react";
import { Card, CardContent, CardHeader, CardTitle } from "../../ui/components/Card";
import { Badge } from "../../ui/components/Badge";
import { Button } from "../../ui/components/Button";
import {
  loadProfilePhotos,
  photoTooltip,
  PHOTO_STATUS_META,
  saveProfilePhotos,
  type PhotoApprovalStatus,
  type ProfilePhoto,
} from "./profilePhotos";

const FILTERS: Array<{ id: PhotoApprovalStatus | "all"; label: string }> = [
  { id: "all", label: "All" },
  { id: "waiting_approval", label: "Waiting Approval" },
  { id: "approved", label: "Approved" },
  { id: "rejected", label: "Rejected" },
  { id: "more_info_needed", label: "More Info Needed" },
];

export function ProfilePhotosPanel() {
  const inputRef = useRef<HTMLInputElement>(null);
  const [photos, setPhotos] = useState<ProfilePhoto[]>(() => loadProfilePhotos());
  const [filter, setFilter] = useState<PhotoApprovalStatus | "all">("all");
  const [preview, setPreview] = useState<ProfilePhoto | null>(null);

  const visible = useMemo(
    () => (filter === "all" ? photos : photos.filter((p) => p.status === filter)),
    [photos, filter]
  );

  const counts = useMemo(() => {
    const base: Record<PhotoApprovalStatus | "all", number> = {
      all: photos.length,
      waiting_approval: 0,
      approved: 0,
      rejected: 0,
      more_info_needed: 0,
    };
    for (const p of photos) base[p.status] += 1;
    return base;
  }, [photos]);

  const persist = (next: ProfilePhoto[]) => {
    setPhotos(next);
    saveProfilePhotos(next);
  };

  const onPickFiles = (files: FileList | null) => {
    if (!files?.length) return;
    const added: ProfilePhoto[] = [];
    Array.from(files).forEach((file) => {
      if (!file.type.startsWith("image/")) return;
      added.push({
        id: `local_${Date.now()}_${Math.random().toString(36).slice(2, 8)}`,
        url: URL.createObjectURL(file),
        status: "waiting_approval",
        statusNote: "Submitted for review. An admin will check this photo soon.",
        createdAt: new Date().toISOString(),
      });
    });
    if (!added.length) return;
    persist([...photos, ...added]);
  };

  const removePhoto = (id: string) => {
    const target = photos.find((p) => p.id === id);
    if (target && !target.isMock && target.url.startsWith("blob:")) {
      URL.revokeObjectURL(target.url);
    }
    persist(photos.filter((p) => p.id !== id));
    if (preview?.id === id) setPreview(null);
  };

  return (
    <>
      <Card>
        <CardHeader className="flex flex-row items-start justify-between gap-3 space-y-0">
          <div>
            <CardTitle>My photos</CardTitle>
            <p className="mt-1 text-sm text-slate-500">
              After you add a photo it enters review. Hover a photo to see why it is in that
              status (Waiting Approval, Approved, Rejected, More Info Needed).
            </p>
          </div>
          <Button type="button" size="sm" onClick={() => inputRef.current?.click()}>
            <ImagePlus size={16} />
            Add photo
          </Button>
          <input
            ref={inputRef}
            type="file"
            accept="image/*"
            multiple
            className="hidden"
            onChange={(e) => {
              onPickFiles(e.target.files);
              e.target.value = "";
            }}
          />
        </CardHeader>
        <CardContent className="space-y-4">
          <div className="flex flex-wrap gap-2">
            {FILTERS.map((f) => {
              const active = filter === f.id;
              return (
                <button
                  key={f.id}
                  type="button"
                  onClick={() => setFilter(f.id)}
                  className={`rounded-full border px-3 py-1 text-xs font-semibold transition ${
                    active
                      ? "border-action bg-action text-white"
                      : "border-slate-200 bg-canvas text-slate-600 hover:bg-slate-50"
                  }`}
                >
                  {f.label} ({counts[f.id]})
                </button>
              );
            })}
          </div>

          {visible.length === 0 ? (
            <div className="rounded-2xl border border-dashed border-slate-200 px-4 py-10 text-center text-sm text-slate-500">
              {photos.length === 0
                ? "No photos yet. Add photos from your device to start the approval process."
                : "No photos in this status."}
            </div>
          ) : (
            <div className="grid grid-cols-2 gap-3 sm:grid-cols-3 md:grid-cols-4">
              {visible.map((photo) => {
                const meta = PHOTO_STATUS_META[photo.status];
                const tip = photoTooltip(photo);
                return (
                  <div
                    key={photo.id}
                    className="group relative overflow-hidden rounded-2xl border border-slate-200 bg-slate-50"
                    title={tip}
                  >
                    <button
                      type="button"
                      className="block w-full aspect-square overflow-hidden text-left"
                      onClick={() => setPreview(photo)}
                      title={tip}
                    >
                      <img
                        src={photo.url}
                        alt=""
                        className="h-full w-full object-cover transition group-hover:scale-[1.02]"
                      />
                    </button>
                    <div className="absolute inset-x-2 bottom-2 flex items-center justify-between gap-1">
                      <Badge
                        tone={meta.tone}
                        className="max-w-[85%] truncate shadow-sm"
                        title={tip}
                      >
                        {meta.label}
                      </Badge>
                      <button
                        type="button"
                        className="rounded-full bg-black/55 p-1.5 text-white opacity-0 transition group-hover:opacity-100"
                        title="Delete photo"
                        onClick={() => removePhoto(photo.id)}
                      >
                        <Trash2 size={14} />
                      </button>
                    </div>
                  </div>
                );
              })}
            </div>
          )}
        </CardContent>
      </Card>

      {preview && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/70 p-4"
          onClick={() => setPreview(null)}
        >
          <div
            className="relative w-full max-w-lg overflow-hidden rounded-2xl bg-canvas shadow-xl"
            onClick={(e) => e.stopPropagation()}
          >
            <button
              type="button"
              className="absolute right-3 top-3 z-10 rounded-full bg-black/50 p-1.5 text-white"
              onClick={() => setPreview(null)}
              aria-label="Close"
            >
              <X size={16} />
            </button>
            <img src={preview.url} alt="" className="max-h-[60vh] w-full object-contain bg-slate-950" />
            <div className="space-y-2 p-4">
              <div className="flex items-center justify-between gap-3">
                <Badge tone={PHOTO_STATUS_META[preview.status].tone} title={photoTooltip(preview)}>
                  {PHOTO_STATUS_META[preview.status].label}
                </Badge>
                <Button
                  type="button"
                  size="sm"
                  variant="danger"
                  onClick={() => removePhoto(preview.id)}
                >
                  <Trash2 size={14} />
                  Delete
                </Button>
              </div>
              <p className="text-sm text-slate-600" title={photoTooltip(preview)}>
                {photoTooltip(preview)}
              </p>
            </div>
          </div>
        </div>
      )}
    </>
  );
}
