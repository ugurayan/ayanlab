import type { Project } from "../data/projects";

interface Props {
  project: Project;
  size?: number;
}

/** Ürün logosu yerine geçen monogram. Ürüne özgü aksan rengini kullanır. */
export default function ProductMark({ project, size = 40 }: Props) {
  return (
    <span
      className="product-mark"
      aria-hidden="true"
      style={{ width: size, height: size, fontSize: Math.round(size * 0.42), background: project.accent }}
    >
      {project.mark}
    </span>
  );
}
