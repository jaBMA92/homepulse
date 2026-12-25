import { SectionReveal } from "@/components/shared/SectionReveal";
import { ArrowRight } from "lucide-react";

function HeroIllustration() {
  return (
    <div className="relative">
      <img
        src="/images/hero-home.jpg"
        alt="Ein warmes Zuhause in der Abenddämmerung"
        className="w-full h-auto rounded-3xl shadow-lg"
      />
      <svg
        viewBox="0 0 600 60"
        className="absolute bottom-4 left-0 right-0 w-full h-auto px-6"
        aria-hidden="true"
      >
        <path
          d="M0 30 Q100 30 150 30 L190 10 L230 50 L270 20 L310 40 L350 30 Q450 30 600 30"
          fill="none"
          stroke="#36B6A4"
          strokeWidth="3"
          strokeLinecap="round"
          strokeLinejoin="round"
          opacity="0.85"
        />
      </svg>
    </div>
  );
}

export function Hero() {
  return (
    <section
      id="top"
      className="relative overflow-hidden pt-28 pb-16 sm:pt-32 sm:pb-24 bg-warm-white"
    >
      <div
        aria-hidden="true"
        className="pointer-events-none absolute inset-0 bg-noise opacity-70"
      />
      <div
        aria-hidden="true"
        className="pointer-events-none absolute -top-32 -right-32 h-[420px] w-[420px] rounded-full bg-teal-soft/60 blur-3xl"
      />

      <div className="relative mx-auto grid max-w-7xl grid-cols-1 gap-14 px-5 sm:px-8 lg:grid-cols-[1.05fr_1fr] lg:gap-10 lg:items-center">
        <SectionReveal>
          <p className="mb-5 inline-flex items-center gap-2 rounded-full border border-teal/30 bg-teal-soft/70 px-3.5 py-1.5 text-xs font-medium uppercase tracking-[0.12em] text-navy">
            <span className="h-1.5 w-1.5 rounded-full bg-teal animate-pulse-soft" />
            Entwicklung · Pilotphase
          </p>

          <h1 className="text-4xl sm:text-5xl lg:text-[3.4rem] lg:leading-[1.05] font-semibold tracking-tight text-navy">
            Auch wenn Sie nicht da sind, bleibt Ihr Zuhause nicht unbeachtet.
          </h1>

          <p className="mt-6 max-w-xl text-lg leading-relaxed text-ink/85">
            HomePulse erkennt Veränderungen im Alltag anhand des Wasser- und
            Stromverbrauchs – ohne Kameras in Wohnräumen und ohne Menschen zu
            beobachten.
          </p>

          <div className="mt-9 flex flex-col gap-3 sm:flex-row sm:items-center">
            <a
              href="#kontakt"
              className="inline-flex items-center justify-center gap-2 rounded-full bg-navy px-6 py-3.5 text-sm font-medium text-warm-white shadow-sm hover:bg-navy-deep transition-colors"
            >
              Jetzt als Tester anmelden
              <ArrowRight size={16} />
            </a>
            <a
              href="#so-funktionierts"
              className="inline-flex items-center justify-center gap-2 rounded-full border border-navy/15 px-6 py-3.5 text-sm font-medium text-navy hover:bg-teal-soft/60 transition-colors"
            >
              So funktioniert HomePulse
            </a>
          </div>

          <p className="mt-6 text-sm text-ink-muted">
            Keine Kameras in Wohnräumen. Keine Videoüberwachung. Mehr
            Aufmerksamkeit für das, was sich verändert.
          </p>
        </SectionReveal>

        <SectionReveal delay={0.15}>
          <HeroIllustration />
        </SectionReveal>
      </div>
    </section>
  );
}