import { Link } from "react-router-dom";
import { PROJECTS } from "../data/projects";
import ProductMark from "./ProductMark";

interface Props {
  label: string;
}

/**
 * Hero görseli: merkezde Platform, çevresinde ürünler.
 * Konumlar yüzde cinsinden; kutu boyutu değişse de orantılı kalır.
 */
export default function EcosystemDiagram({ label }: Props) {
  const hub = PROJECTS[0];
  const spokes = PROJECTS.slice(1);
  const radius = 38; // yüzde, merkezden

  return (
    <nav className="eco-diagram" aria-label={label}>
      <svg className="eco-lines" viewBox="0 0 100 100" preserveAspectRatio="none" aria-hidden="true">
        {spokes.map((_, i) => {
          const a = (-90 + (360 / spokes.length) * i) * (Math.PI / 180);
          const x = 50 + radius * Math.cos(a);
          const y = 50 + radius * Math.sin(a);
          return <line key={i} x1="50" y1="50" x2={x} y2={y} />;
        })}
      </svg>

      <div className="eco-hub" aria-hidden="true">
        <ProductMark project={hub} size={56} />
        <span>{hub.name}</span>
      </div>

      {spokes.map((p, i) => {
        const a = (-90 + (360 / spokes.length) * i) * (Math.PI / 180);
        const left = 50 + radius * Math.cos(a);
        const top = 50 + radius * Math.sin(a);
        return (
          <Link
            key={p.id}
            to={`/products/${p.id}`}
            className="eco-node"
            style={{ left: `${left}%`, top: `${top}%` }}
          >
            <ProductMark project={p} size={40} />
            <span>{p.name}</span>
          </Link>
        );
      })}
    </nav>
  );
}
