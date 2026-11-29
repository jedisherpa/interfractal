import { useId } from "react";

const SCHEMATIC_CORES = [
  { label: "1", r: 116, z: 158 },
  { label: "2", r: 203, z: 91 },
  { label: "3", r: 292, z: 145 },
] as const;

/** A source-aware solver plan, never a simulated field or a generated AMR mesh. */
export function AmrPlan() {
  const id = useId();
  return (
    <section className="amr-plan" aria-labelledby={`${id}-heading`}>
      <style>{`
        .amr-plan {
          --amr-cyan: var(--m-cyan, #73d8dd);
          --amr-gold: var(--m-gold, #f7c77e);
          --amr-muted: var(--m-muted, #9aaebb);
          margin-top: 22px;
          padding: 20px;
          border: 1px solid var(--m-line, #26343f);
          border-radius: 10px;
          background: #0c151e;
          color: var(--m-text, #e7edf0);
          container-type: inline-size;
        }
        .amr-plan .amr-plan__heading {
          display: flex;
          align-items: center;
          justify-content: space-between;
          gap: 16px;
        }
        .amr-plan .amr-plan__heading h3 {
          margin: 3px 0 0;
          font-size: 17px;
          font-weight: 500;
          letter-spacing: -.015em;
        }
        .amr-plan .amr-plan__eyebrow {
          color: var(--amr-cyan);
          font-size: 10px;
          letter-spacing: .13em;
          text-transform: uppercase;
        }
        .amr-plan .amr-plan__planned {
          padding: 4px 9px;
          border: 1px solid #38535e;
          border-radius: 999px;
          color: var(--amr-cyan);
          font-size: 11px;
        }
        .amr-plan .amr-plan__caption {
          margin: 10px 0 6px;
          color: var(--amr-muted);
          font-size: 12px;
          line-height: 1.6;
        }
        .amr-plan .amr-plan__figure {
          display: grid;
          grid-template-columns: minmax(0, 2fr) minmax(150px, 1fr);
          align-items: center;
          gap: 16px;
          max-width: 640px;
          margin: 8px auto 16px;
        }
        .amr-plan .amr-plan__section,
        .amr-plan .amr-plan__rotation {
          display: block;
          width: 100%;
          height: auto;
          overflow: visible;
        }
        .amr-plan .amr-plan__section text,
        .amr-plan .amr-plan__rotation text {
          font-family: inherit;
          fill: var(--amr-muted);
          font-size: 13px;
        }
        .amr-plan .amr-plan__section .amr-plan__core-number {
          fill: var(--amr-gold);
          font-size: 10px;
          font-weight: 600;
        }
        .amr-plan .amr-plan__reading {
          border-left: 1px solid #26343f;
          padding-left: 16px;
        }
        .amr-plan .amr-plan__reading p {
          margin: 3px 0 0;
          color: var(--amr-muted);
          font-size: 12px;
          line-height: 1.55;
        }
        .amr-plan .amr-plan__reading strong {
          color: var(--amr-gold);
          font-weight: 500;
        }
        .amr-plan .amr-plan__contract {
          display: grid;
          grid-template-columns: minmax(0, 1.2fr) minmax(0, 1fr);
          gap: 16px;
          padding-top: 15px;
          border-top: 1px solid #26343f;
        }
        .amr-plan .amr-plan__contract h4,
        .amr-plan .amr-plan__statuses h4 {
          margin: 0 0 6px;
          color: var(--amr-muted);
          font-size: 10px;
          font-weight: 500;
          letter-spacing: .08em;
          text-transform: uppercase;
        }
        .amr-plan .amr-plan__formula {
          margin: 3px 0;
          color: var(--amr-cyan);
          font-family: var(--font-mono, monospace);
          font-size: 12px;
          line-height: 1.75;
          overflow-wrap: anywhere;
        }
        .amr-plan .amr-plan__note {
          margin: 6px 0 0;
          color: var(--amr-muted);
          font-size: 12px;
          line-height: 1.6;
        }
        .amr-plan .amr-plan__note strong {
          color: var(--m-text, #e7edf0);
          font-weight: 500;
        }
        .amr-plan .amr-plan__statuses {
          margin-top: 16px;
          padding-top: 14px;
          border-top: 1px solid #26343f;
        }
        .amr-plan .amr-plan__status-list {
          display: grid;
          grid-template-columns: repeat(3, minmax(0, 1fr));
          gap: 14px;
          margin: 0;
        }
        .amr-plan .amr-plan__status-list dt {
          margin: 0 0 3px;
          color: var(--amr-gold);
          font-size: 12px;
        }
        .amr-plan .amr-plan__status-list div:first-child dt {
          color: var(--amr-cyan);
        }
        .amr-plan .amr-plan__status-list dd {
          margin: 0;
          color: var(--amr-muted);
          font-size: 11px;
          line-height: 1.55;
        }
        @container (max-width: 460px) {
          .amr-plan .amr-plan__figure { grid-template-columns: minmax(0, 1fr); gap: 4px; }
          .amr-plan .amr-plan__reading {
            display: flex;
            align-items: center;
            gap: 12px;
            border-left: 0;
            padding-left: 0;
          }
          .amr-plan .amr-plan__rotation { width: 108px; flex-shrink: 0; }
          .amr-plan .amr-plan__contract { grid-template-columns: minmax(0, 1fr); }
          .amr-plan .amr-plan__status-list { grid-template-columns: minmax(0, 1fr); gap: 9px; }
          .amr-plan .amr-plan__status-list div { display: grid; grid-template-columns: 106px 1fr; gap: 8px; }
        }
      `}</style>

      <div className="amr-plan__heading">
        <div>
          <span className="amr-plan__eyebrow">Solver architecture</span>
          <h3 id={`${id}-heading`}>Meridional AMR plan</h3>
        </div>
        <span className="amr-plan__planned">Planned</span>
      </div>
      <p className="amr-plan__caption">
        Three cores at schematic positions. Boxes illustrate nested refinement; this is not run data
        or an actual mesh.
      </p>

      <figure className="amr-plan__figure">
        <svg
          className="amr-plan__section"
          viewBox="0 0 380 230"
          role="img"
          aria-labelledby={`${id}-section-title ${id}-section-description`}
        >
          <title id={`${id}-section-title`}>Three schematic cores in a meridional section</title>
          <desc id={`${id}-section-description`}>
            The vertical z-axis is at r equals zero. Three separated core regions lie to its right in
            the r greater than or equal to zero half-plane. Each has nested rectangular refinement
            boxes. Positions, sizes, and boxes are illustrative.
          </desc>
          <rect x="58" y="43" width="280" height="145" rx="3" fill="#111e28" />
          <path
            d="M34 25V199H355 M30 31L34 24L38 31 M348 195L355 199L348 203"
            fill="none"
            stroke="#78929f"
            strokeWidth="1.2"
          />
          <path d="M34 43V188" stroke="#73d8dd" strokeWidth="2" opacity=".6" />
          <text x="20" y="28">z</text>
          <text x="353" y="218">r</text>
          <text x="17" y="215">0</text>
          <text x="295" y="218">r ≥ 0</text>
          <text x="59" y="25">Meridional section</text>
          {SCHEMATIC_CORES.map((core) => (
            <g key={core.label}>
              <rect
                x={core.r - 39}
                y={core.z - 29}
                width="78"
                height="58"
                fill="#73d8dd"
                fillOpacity=".025"
                stroke="#73d8dd"
                strokeOpacity=".35"
                strokeDasharray="5 4"
              />
              <rect
                x={core.r - 29}
                y={core.z - 21}
                width="58"
                height="42"
                fill="#73d8dd"
                fillOpacity=".035"
                stroke="#73d8dd"
                strokeOpacity=".55"
              />
              <rect
                x={core.r - 19}
                y={core.z - 14}
                width="38"
                height="28"
                fill="none"
                stroke="#73d8dd"
                strokeOpacity=".85"
              />
              <circle
                cx={core.r}
                cy={core.z}
                r="9.5"
                fill="#f7c77e"
                fillOpacity=".15"
                stroke="#f7c77e"
                strokeWidth="1.5"
              />
              <text
                className="amr-plan__core-number"
                x={core.r}
                y={core.z + 3.5}
                textAnchor="middle"
              >
                {core.label}
              </text>
            </g>
          ))}
        </svg>
        <figcaption className="amr-plan__reading">
          <svg
            className="amr-plan__rotation"
            viewBox="0 0 180 126"
            role="img"
            aria-label="Physical three-dimensional reading: rotating off-axis cores about z produces rings. Schematic, with no trajectories."
          >
            <path d="M90 11V115" stroke="#78929f" strokeDasharray="3 4" />
            <text x="98" y="17">z</text>
            {[
              { y: 94, rx: 24, ry: 6 },
              { y: 46, rx: 42, ry: 10 },
              { y: 82, rx: 66, ry: 15 },
            ].map((ring, index) => (
              <g key={index}>
                <ellipse
                  cx="90"
                  cy={ring.y}
                  rx={ring.rx}
                  ry={ring.ry}
                  fill="none"
                  stroke="#f7c77e"
                  strokeOpacity=".16"
                  strokeWidth="10"
                />
                <ellipse
                  cx="90"
                  cy={ring.y}
                  rx={ring.rx}
                  ry={ring.ry}
                  fill="none"
                  stroke="#f7c77e"
                  strokeOpacity=".85"
                  strokeWidth="1.2"
                />
              </g>
            ))}
          </svg>
          <p>
            <strong>Physical 3D reading:</strong> rotate the section about z. Each off-axis core
            generates a ring. This is a geometry view, not an evolution.
          </p>
        </figcaption>
      </figure>

      <div className="amr-plan__contract">
        <div>
          <h4>R⁴-radial scalar convention</h4>
          <p className="amr-plan__formula">νΔ₅ = ν[∂ᵣᵣ + (3/r)∂ᵣ + ∂zz], r &gt; 0</p>
          <p className="amr-plan__formula">dV₅ = 2π²r³ dr dz</p>
          <p className="amr-plan__note">
            This formula assumes a scalar q(|y|, z), y ∈ R⁴. The actual field identity must come
            from the solver. Axis regularity and its discrete treatment at r = 0 must be specified.
          </p>
        </div>
        <div>
          <h4>Map & calibration contract</h4>
          <p className="amr-plan__note">
            The supplied <strong>odd C∞ tensor map</strong> specifies the map family. Its actual
            coefficients and Jacobians are pending.
          </p>
          <p className="amr-plan__note">
            The full 5D shell calibration uses its own slice and projection coordinates; this
            meridional view is separate.
          </p>
        </div>
      </div>

      <div className="amr-plan__statuses">
        <h4>Run status contract</h4>
        <dl className="amr-plan__status-list">
          <div>
            <dt>Planned</dt>
            <dd>No simulation result has been loaded.</dd>
          </div>
          <div>
            <dt>Merger stop</dt>
            <dd>Record the merger criterion and the stopping time.</dd>
          </div>
          <div>
            <dt>Resolution limit</dt>
            <dd>Record the failed resolution check and last resolved time.</dd>
          </div>
        </dl>
      </div>
    </section>
  );
}
