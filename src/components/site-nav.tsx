import { Link, useRouterState } from "@tanstack/react-router";

interface NavItem {
  label: string;
  to: "/" | "/environment" | "/math" | "/research" | "/theater" | "/visualizer" | "/dragon" | "/vault";
}

const NAV_ITEMS: readonly NavItem[] = [
  { label: "Home", to: "/" },
  { label: "Play", to: "/environment" },
  { label: "Math Lab", to: "/math" },
  { label: "Proofs", to: "/research" },
  { label: "Theater", to: "/theater" },
  { label: "Visualizer", to: "/visualizer" },
  { label: "Dragon", to: "/dragon" },
  { label: "Vault", to: "/vault" },
];

export function SiteNav() {
  const pathname = useRouterState({
    select: (state) => state.location.pathname,
  });

  const isActive = (to: NavItem["to"]) => {
    if (to === "/") {
      return pathname === "/";
    }
    return pathname === to || pathname.startsWith(`${to}/`);
  };

  return (
    <header className="sticky top-0 z-50 w-full border-b border-slate-800/80 bg-[#070a10]/90 text-[#f2eadd] backdrop-blur-md">
      <div className="mx-auto flex h-13 max-w-7xl items-center justify-between gap-3 px-3 sm:px-6">
        <Link
          to="/"
          className="group flex shrink-0 items-center gap-2 rounded-md py-1 text-sm font-semibold tracking-tight text-[#f2eadd] transition-colors hover:text-amber-300"
        >
          <span
            aria-hidden="true"
            className="relative flex h-6 w-6 items-center justify-center rounded-full border border-amber-400/40 bg-amber-400/10 transition-colors group-hover:border-cyan-300/60"
          >
            <svg viewBox="0 0 24 24" className="h-4 w-4" fill="none">
              <circle cx="9.2" cy="9.2" r="4.2" stroke="#22d3ee" strokeWidth="1.3" opacity="0.85" />
              <circle cx="14.8" cy="9.2" r="4.2" stroke="#f59e0b" strokeWidth="1.3" opacity="0.85" />
              <circle cx="14.8" cy="14.8" r="4.2" stroke="#22d3ee" strokeWidth="1.3" opacity="0.85" />
              <circle cx="9.2" cy="14.8" r="4.2" stroke="#f59e0b" strokeWidth="1.3" opacity="0.85" />
              <circle cx="12" cy="12" r="1.4" fill="#070a10" stroke="#f2eadd" strokeWidth="0.9" />
            </svg>
          </span>
          <span className="hidden text-[15px] tracking-tight sm:inline">Interfractal</span>
          <span className="text-[13px] tracking-tight sm:hidden">Interfractal</span>
        </Link>

        <nav
          aria-label="Primary navigation"
          className="flex min-w-0 flex-1 items-center justify-start overflow-x-auto py-1 [scrollbar-width:none] sm:justify-center [&::-webkit-scrollbar]:hidden"
        >
          <ul className="flex items-center gap-1 sm:gap-1.5">
            {NAV_ITEMS.map((item) => {
              const active = isActive(item.to);
              return (
                <li key={item.to} className="shrink-0">
                  <Link
                    to={item.to}
                    aria-current={active ? "page" : undefined}
                    className={
                      active
                        ? "inline-flex items-center rounded-full border border-amber-400/45 bg-amber-400/12 px-2.5 py-1 text-xs font-medium whitespace-nowrap text-amber-200 transition-colors sm:px-3"
                        : "inline-flex items-center rounded-full border border-transparent px-2.5 py-1 text-xs font-medium whitespace-nowrap text-slate-300 transition-colors hover:border-slate-700/80 hover:bg-slate-800/60 hover:text-[#f2eadd] sm:px-3"
                    }
                  >
                    {item.label}
                  </Link>
                </li>
              );
            })}
          </ul>
        </nav>

        <div className="hidden shrink-0 items-center lg:flex">
          <span className="inline-flex items-center gap-1.5 rounded-full border border-cyan-400/25 bg-cyan-400/8 px-2.5 py-0.5 font-mono text-[11px] tracking-wider text-cyan-200/90">
            <span className="h-1.5 w-1.5 rounded-full bg-cyan-300" aria-hidden="true" />
            DEC-GATE-01
          </span>
        </div>
      </div>
    </header>
  );
}
