interface ChartPoint {
  x: number;
  y: number;
  label?: string;
}

/** Explicitly log/log: power laws are straight, measured points remain independent. */
export function ComparisonChart({
  title,
  xLabel,
  yLabel,
  points,
  prediction,
  minX,
  maxX,
  currentX,
  fixture,
}: {
  title: string;
  xLabel: string;
  yLabel: string;
  points: ChartPoint[];
  prediction: (x: number) => number;
  minX: number;
  maxX: number;
  currentX: number;
  fixture: boolean;
}) {
  const positive = points.filter(
    (p) => Number.isFinite(p.x) && Number.isFinite(p.y) && p.x > 0 && p.y > 0,
  );
  // Keep high-Re observations visible. A numeric predictor can refuse overflow;
  // excluded observations remain inspectable in the dataset table.
  const representable = positive.filter((p) => {
    try {
      const y = prediction(p.x);
      return Number.isFinite(y) && y > 0;
    } catch {
      return false;
    }
  });
  minX = Math.min(minX, ...representable.map((p) => p.x));
  maxX = Math.max(maxX, ...representable.map((p) => p.x));
  const values = [...representable.map((p) => p.y), prediction(minX), prediction(maxX)].filter(
    (x) => Number.isFinite(x) && x > 0,
  );
  const logLow = Math.log(Math.min(...values)) - Math.log(1.5),
    logHigh = Math.log(Math.max(...values)) + Math.log(1.5);
  const logMinX = Math.log(minX),
    logMaxX = Math.log(maxX);
  const xx = (x: number) => 44 + (238 * (Math.log(x) - logMinX)) / (logMaxX - logMinX);
  const yy = (y: number) => 128 - (108 * (Math.log(y) - logLow)) / (logHigh - logLow);
  const path = Array.from({ length: 61 }, (_, i) => {
    const x = Math.exp(logMinX + (logMaxX - logMinX) * (i / 60));
    return `${i === 0 ? "M" : "L"}${xx(x)},${yy(prediction(x))}`;
  }).join(" ");
  const format = (n: number) =>
    n >= 10000 || n < 0.01 ? n.toExponential(1) : Number(n.toPrecision(3)).toString();
  return (
    <figure className="math-chart">
      <figcaption>
        {title}
        <span>log / log</span>
      </figcaption>
      <svg
        viewBox="0 0 304 170"
        role="img"
        aria-label={`${title}. ${xLabel} against ${yLabel}. Gold line is the reported reference law. ${positive.length} imported positive observations.`}
      >
        {[0, 0.5, 1].map((f) => (
          <g key={f}>
            <line x1="44" x2="282" y1={20 + f * 108} y2={20 + f * 108} stroke="#293743" />
            <text x="38" y={24 + f * 108} textAnchor="end">
              {format(Math.exp(logHigh + (logLow - logHigh) * f))}
            </text>
          </g>
        ))}
        <path d={path} fill="none" stroke="#f7c77e" strokeWidth="2.5" />
        {representable.map((p, i) => (
          <circle key={i} cx={xx(p.x)} cy={yy(p.y)} r="4" fill="#73d8dd">
            <title>
              {p.label ?? "Imported point"}: {p.x}, {p.y}
            </title>
          </circle>
        ))}
        <circle
          cx={xx(Math.min(maxX, Math.max(minX, currentX)))}
          cy={yy(prediction(Math.min(maxX, Math.max(minX, currentX))))}
          r="5.5"
          fill="#f7c77e"
          stroke="#081018"
          strokeWidth="2"
        />
        <text x="44" y="146">
          {format(minX)}
        </text>
        <text x="282" y="146" textAnchor="end">
          {format(maxX)}
        </text>
        <text x="163" y="164" textAnchor="middle">
          {xLabel}
        </text>
      </svg>
      <div className="math-chart-key">
        <span className="gold-key">Reported law</span>
        <span className="cyan-key">{fixture ? "Illustrative data" : "Imported observations"}</span>
      </div>
      {points.length !== representable.length && (
        <p className="math-note">
          {points.length - representable.length} observation(s) cannot be shown on these logarithmic
          axes. All values remain in the dataset table.
        </p>
      )}
    </figure>
  );
}
