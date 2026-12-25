import { SectionReveal } from "@/components/shared/SectionReveal";
import { ArrowRight } from "lucide-react";

function HeroIllustration() {
  return (
    <svg viewBox="0 0 520 420" className="w-full h-auto" role="img" aria-label="Illustration: Ein Zuhause mit Wasser- und Stromzähler, die mit einem Smartphone verbunden sind.">
      <defs>
        <linearGradient id="heroBg" x1="0" y1="0" x2="1" y2="1">
          <stop offset="0%" stopColor="#F0EDE5"/>
          <stop offset="100%" stopColor="#DDF3EF"/>
        </linearGradient>
      </defs>
      <rect x="0" y="0" width="520" height="420" rx="32" fill="url(#heroBg)"/>
      <g transform="translate(150 40)">
        <path d="M40 100 L100 100 L100 180 L40 180 Z" fill="#FAFAF7" stroke="#172B46" strokeWidth="2.5"/>
        <path d="M20 100 L70 55 L120 100" fill="none" stroke="#172B46" strokeWidth="2.5" strokeLinejoin="round"/>
        <rect x="58" y="130" width="24" height="50" fill="#DDF3EF" stroke="#172B46" strokeWidth="2"/>
        <rect x="46" y="112" width="14" height="14" fill="#FFF4DF" stroke="#172B46" strokeWidth="1.5"/>
        <rect x="80" y="112" width="14" height="14" fill="#FFF4DF" stroke="#172B46" strokeWidth="1.5"/>
      </g>
      <path d="M40 240 L160 240 L185 200 L210 280 L235 225 L260 240 L480 240" fill="none" stroke="#36B6A4" strokeWidth="3" strokeLinecap="round" strokeLinejoin="round"/>
      <g transform="translate(50 270)">
        <rect x="0" y="0" width="120" height="82" rx="12" fill="#FAFAF7" stroke="#172B46" strokeWidth="2"/>
        <rect x="12" y="14" width="96" height="34" rx="4" fill="#DDF3EF"/>
        <text x="60" y="38" textAnchor="middle" fontSize="16" fontWeight="600" fill="#172B46" fontFamily="Inter, sans-serif">124.582</text>
        <text x="60" y="62" textAnchor="middle" fontSize="11" fill="#77828D" fontFamily="Inter, sans-serif">m³ · Wasser</text>
      </g>
      <g transform="translate(350 270)">
        <rect x="0" y="0" width="120" height="82" rx="12" fill="#FAFAF7" stroke="#172B46" strokeWidth="2"/>
        <rect x="12" y="14" width="96" height="34" rx="4" fill="#FFF4DF"/>
        <text x="60" y="38" textAnchor="middle" fontSize="16" fontWeight="600" fill="#172B46" fontFamily="Inter, sans-serif">3.842</text>
        <text x="60" y="62" textAnchor="middle" fontSize="11" fill="#77828D" fontFamily="Inter, sans-serif">kWh · Strom</text>
      </g>
      <g transform="translate(200 300)">
        <rect x="0" y="0" width="120" height="140" rx="18" fill="#172B46"/>
        <rect x="8" y="8" width="104" height="124" rx="12" fill="#FAFAF7"/>
        <rect x="46" y="14" width="28" height="5" rx="2.5" fill="#172B46"/>
        <rect x="18" y="32" width="84" height="44" rx="8" fill="#DDF3EF"/>
        <text x="60" y="52" textAnchor="middle" fontSize="9" fontWeight="600" fill="#172B46" fontFamily="Inter, sans-serif">HomePulse</text>
        <text x="60" y="66" textAnchor="middle" fontSize="7.5" fill="#172B46" fontFamily="Inter, sans-serif">Gewohntes Muster</text>
        <rect x="18" y="84" width="84" height="34" rx="8" fill="#F0EDE5"/>
        <text x="60" y="106" textAnchor="middle" fontSize="8" fill="#25313D" fontFamily="Inter, sans-serif">Letzte Änderung 09:42</text>
      </g>
    </svg>
  );
}

export function Hero() {
  return (
    <section id="top" className="relative overflow-hidden pt-28 pb-16 sm:pt-32 sm:pb-24 bg-warm-white">
      <div aria-hidden="true" className="pointer-events-none absolute inset-0 bg-noise opacity-70"/>
      <div aria-hidden="true" className="pointer-events-none absolute -top-32 -right-32 h-[420px] w-[420px] rounded-full bg-teal-soft/60 blur-3xl"/>
      <div className="relative mx-auto grid max-w-7xl grid-cols-1 gap-14 px-5 sm:px-8 lg:grid-cols-[1.05fr_1fr] lg:gap-10 lg:items-center">
        <SectionReveal>
          <p className="mb-5 inline-flex items-center gap-2 rounded-full border border-teal/30 bg-teal-soft/70 px-3.5 py-1.5 text-xs font-medium uppercase tracking-[0.12em] text-navy">
            <span className="h-1.5 w-1.5 rounded-full bg-teal animate-pulse-soft"/>
            Entwicklung · Pilotphase
          </p>
          <h1 className="text-4xl sm:text-5xl lg:text-[3.4rem] lg:leading-[1.05] font-semibold tracking-tight text-navy">
            Auch wenn Sie nicht da sind, bleibt Ihr Zuhause nicht unbeachtet.
          </h1>
          <p className="mt-6 max-w-xl text-lg leading-relaxed text-ink/85">
            HomePulse erkennt Veränderungen im Alltag anhand des Wasser- und Stromverbrauchs – ohne Kameras in Wohnräumen und ohne Menschen zu beobachten.
          </p>
          <div className="mt-9 flex flex-col gap-3 sm:flex-row sm:items-center">
            <a href="#kontakt" className="inline-flex items-center justify-center gap-2 rounded-full bg-navy px-6 py-3.5 text-sm font-medium text-warm-white shadow-sm hover:bg-navy-deep transition-colors">
              Jetzt als Tester anmelden <ArrowRight size={16}/>
            </a>
            <a href="#so-funktionierts" className="inline-flex items-center justify-center gap-2 rounded-full border border-navy/15 px-6 py-3.5 text-sm font-medium text-navy hover:bg-teal-soft/60 transition-colors">
              So funktioniert HomePulse
            </a>
          </div>
          <p className="mt-6 text-sm text-ink-muted">
            Keine Kameras in Wohnräumen. Keine Videoüberwachung. Mehr Aufmerksamkeit für das, was sich verändert.
          </p>
        </SectionReveal>
        <SectionReveal delay={0.15}>
          <HeroIllustration />
        </SectionReveal>
      </div>
    </section>
  );
}
