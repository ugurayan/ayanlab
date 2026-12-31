import type { Project } from "../data/projects";

interface Props {
  project: Project;
  variant?: "wide" | "compact";
}

/**
 * Arayüz maketi: gerçek ekran görüntüsü yerine geçen, CSS ile çizilmiş bir ürün önizlemesi.
 * Üretim ekran görüntüleri hazır olduğunda bu bileşen <img> ile değiştirilebilir.
 */
export default function ProductMockup({ project, variant = "wide" }: Props) {
  const bars = [62, 40, 78, 54, 88, 46, 70];
  return (
    <div className={`mockup mockup-${variant}`} style={{ ["--accent" as string]: project.accent }} aria-hidden="true">
      <div className="mockup-bar">
        <span /><span /><span />
        <em>{project.name}</em>
      </div>
      <div className="mockup-body">
        <aside className="mockup-side">
          <i className="is-active" />
          <i />
          <i />
          <i />
        </aside>
        <div className="mockup-main">
          <div className="mockup-kpis">
            <div><b>{project.mark}1</b><span /></div>
            <div><b>{project.mark}2</b><span /></div>
            <div><b>{project.mark}3</b><span /></div>
          </div>
          <div className="mockup-chart">
            {bars.map((h, i) => (
              <span key={i} style={{ height: `${h}%` }} />
            ))}
          </div>
          <div className="mockup-rows">
            <span /><span /><span />
          </div>
        </div>
      </div>
    </div>
  );
}
