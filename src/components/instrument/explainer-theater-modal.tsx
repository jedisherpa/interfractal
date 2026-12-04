import { useEffect, useState } from "react";
import { Download, Film, X } from "lucide-react";

export interface ExplainerVideoItem {
  readonly id: string;
  readonly label: string;
  readonly duration: string;
  readonly src: string;
  readonly summary: string;
}

export const INTERFRACTAL_VIDEOS: readonly ExplainerVideoItem[] = [
  {
    id: "live-instrument-doc",
    label: "Live 3D Instrument Doc",
    duration: "3:48",
    src: "/compass-views/interfractal-live-instrument-documentary.mp4",
    summary:
      "5-Act close-up documentary captured directly from the live 3D Interfractal instrument: Hollow Center (⋀⁴ = ∅), Too Loose → Too Tight → inside-out reversal, W4 128³ NS half-radius daughter shell, 144-seed +9.409° witness return, and the universal 4aW spectral floor.",
  },
  {
    id: "constitution-math",
    label: "Constitution × Math",
    duration: "9:37",
    src: "/compass-views/metacanon-constitution-math-explainer.mp4",
    summary:
      "Starts with a plain-English introduction to what the Metacanon Constitution (3rd Ed.) is — Sphere, Perspective Lenses, Advice Process, 4-Pointed Support & Sweat Lodge, Ratchet, and Article VI AI boundaries — then drives the live Interfractal visuals across all 8 mathematical chapters.",
  },
  {
    id: "dragon-1111",
    label: "11:11 Dragon · Yoga Nidra",
    duration: "11:11",
    src: "/compass-views/dragon-1111-yoga-nidra.mp4",
    summary:
      "Full 11-movement (11 × 61s) Bhagavad Gita × Yoga Nidra narration locked to the deterministic algorithmic 3D Hopf Dragon choreography.",
  },
  {
    id: "compass-intro",
    label: "CDISS × Hopf Compass Intro",
    duration: "4:34",
    src: "/compass-views/cdiss-hopf-compass-explainer.mp4",
    summary:
      "Playful first-principles introduction to the multi-dimensional spinning top & compass: CDISS divergence, 12 icosahedral skills, and Hopf fibers.",
  },
];

export function ExplainerTheaterButton({
  onBeforeOpen,
}: {
  onBeforeOpen?: () => void;
}) {
  const [open, setOpen] = useState(false);
  const [activeId, setActiveId] = useState<string>(INTERFRACTAL_VIDEOS[0]!.id);

  useEffect(() => {
    if (!open) return;
    const onKey = (e: KeyboardEvent) => {
      if (e.key === "Escape") setOpen(false);
    };
    window.addEventListener("keydown", onKey);
    return () => window.removeEventListener("keydown", onKey);
  }, [open]);

  const active =
    INTERFRACTAL_VIDEOS.find((v) => v.id === activeId) ?? INTERFRACTAL_VIDEOS[0]!;

  return (
    <>
      <button
        type="button"
        onClick={() => {
          onBeforeOpen?.();
          setOpen(true);
        }}
        title="Watch the Constitution × Math Explainer Video (and 11:11 Dragon / Compass videos)"
        style={{
          borderColor: "rgba(242, 198, 109, 0.72)",
          background: "rgba(38, 30, 12, 0.92)",
          color: "#f7d88b",
        }}
        className="math-secondary"
      >
        <Film size={14} />
        <span>Constitution × Math Video</span>
      </button>

      {open ? (
        <div
          role="dialog"
          aria-modal="true"
          aria-label="Interfractal Explainer Video Theater"
          onClick={() => setOpen(false)}
          style={{
            position: "fixed",
            inset: 0,
            zIndex: 9999,
            background: "rgba(4, 9, 15, 0.84)",
            backdropFilter: "blur(8px)",
            display: "flex",
            alignItems: "center",
            justifyContent: "center",
            padding: "20px",
          }}
        >
          <div
            onClick={(e) => e.stopPropagation()}
            style={{
              width: "min(980px, 100%)",
              maxHeight: "92vh",
              overflowY: "auto",
              background: "#09111c",
              border: "1px solid #263a54",
              borderRadius: "14px",
              boxShadow: "0 24px 70px rgba(0,0,0,0.65)",
              padding: "18px 20px 20px",
              color: "#eef4fa",
              display: "flex",
              flexDirection: "column",
              gap: "14px",
            }}
          >
            {/* Header */}
            <div
              style={{
                display: "flex",
                alignItems: "center",
                justifyContent: "space-between",
                gap: "12px",
                flexWrap: "wrap",
              }}
            >
              <div style={{ display: "flex", alignItems: "center", gap: "10px" }}>
                <Film size={18} color="#f2c66d" />
                <div>
                  <div
                    style={{
                      fontFamily: "monospace",
                      fontSize: "0.7rem",
                      letterSpacing: "0.14em",
                      textTransform: "uppercase",
                      color: "#70dce8",
                    }}
                  >
                    Interfractal Video Theater
                  </div>
                  <div style={{ fontSize: "1.05rem", fontWeight: 600 }}>
                    {active.label} ({active.duration})
                  </div>
                </div>
              </div>
              <button
                type="button"
                onClick={() => setOpen(false)}
                aria-label="Close video theater"
                style={{
                  display: "inline-flex",
                  alignItems: "center",
                  gap: "6px",
                  padding: "6px 12px",
                  borderRadius: "8px",
                  border: "1px solid #2a3f5c",
                  background: "#0e1929",
                  color: "#cbd5e1",
                  fontSize: "0.8rem",
                  cursor: "pointer",
                }}
              >
                <X size={14} />
                <span>Close</span>
              </button>
            </div>

            {/* Video Selector Tabs */}
            <div style={{ display: "flex", gap: "8px", flexWrap: "wrap" }}>
              {INTERFRACTAL_VIDEOS.map((vid) => {
                const isSelected = vid.id === active.id;
                return (
                  <button
                    key={vid.id}
                    type="button"
                    aria-pressed={isSelected}
                    onClick={() => setActiveId(vid.id)}
                    style={{
                      padding: "7px 12px",
                      borderRadius: "8px",
                      border: isSelected
                        ? "1px solid rgba(94, 234, 212, 0.75)"
                        : "1px solid #22344d",
                      background: isSelected ? "#0d2624" : "#0c1524",
                      color: isSelected ? "#99f6e4" : "#9cb1c7",
                      fontFamily: "monospace",
                      fontSize: "0.76rem",
                      cursor: "pointer",
                    }}
                  >
                    {vid.label} · {vid.duration}
                  </button>
                );
              })}
            </div>

            {/* Native HTML5 HD Video Player */}
            <div
              style={{
                width: "100%",
                aspectRatio: "16 / 9",
                background: "#03070c",
                borderRadius: "10px",
                overflow: "hidden",
                border: "1px solid #1e2f47",
              }}
            >
              <video
                key={active.src}
                src={active.src}
                controls
                autoPlay
                playsInline
                preload="metadata"
                style={{ width: "100%", height: "100%", display: "block" }}
              />
            </div>

            {/* Summary & Direct Link */}
            <div
              style={{
                display: "flex",
                alignItems: "center",
                justifyContent: "space-between",
                gap: "16px",
                flexWrap: "wrap",
                fontSize: "0.82rem",
                lineHeight: 1.5,
                color: "#a7bcd1",
              }}
            >
              <p style={{ margin: 0, flex: "1 1 480px" }}>{active.summary}</p>
              <a
                href={active.src}
                download
                style={{
                  display: "inline-flex",
                  alignItems: "center",
                  gap: "6px",
                  padding: "7px 12px",
                  borderRadius: "8px",
                  border: "1px solid rgba(242, 198, 109, 0.45)",
                  background: "#1a160c",
                  color: "#f7d88b",
                  fontFamily: "monospace",
                  fontSize: "0.74rem",
                  textDecoration: "none",
                  whiteSpace: "nowrap",
                }}
              >
                <Download size={13} />
                <span>Download MP4</span>
              </a>
            </div>
          </div>
        </div>
      ) : null}
    </>
  );
}
