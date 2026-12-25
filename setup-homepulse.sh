#!/usr/bin/env bash
set -e

echo "📁 Створюю структуру папок..."
mkdir -p app/impressum app/datenschutz
mkdir -p components/navigation components/hero components/problem components/solution
mkdir -p components/how-it-works components/meter-cards components/dashboard-demo
mkdir -p components/notifications components/privacy components/audience
mkdir -p components/faq components/waitlist components/final-cta components/footer
mkdir -p components/shared
mkdir -p lib public

echo "📝 Створюю package.json..."
cat > package.json << 'EOF'
{
  "name": "homepulse",
  "version": "1.0.0",
  "private": true,
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "start": "next start",
    "lint": "next lint"
  },
  "dependencies": {
    "next": "14.2.5",
    "react": "18.3.1",
    "react-dom": "18.3.1",
    "framer-motion": "^11.3.0",
    "lucide-react": "^0.400.0",
    "clsx": "^2.1.1"
  },
  "devDependencies": {
    "typescript": "^5.5.0",
    "@types/node": "^20.14.0",
    "@types/react": "^18.3.0",
    "@types/react-dom": "^18.3.0",
    "tailwindcss": "^3.4.0",
    "postcss": "^8.4.0",
    "autoprefixer": "^10.4.0",
    "eslint": "^8.57.0",
    "eslint-config-next": "14.2.5"
  }
}
EOF

echo "📝 Створюю tsconfig.json..."
cat > tsconfig.json << 'EOF'
{
  "compilerOptions": {
    "target": "ES2020",
    "lib": ["dom", "dom.iterable", "esnext"],
    "allowJs": false,
    "skipLibCheck": true,
    "strict": true,
    "noEmit": true,
    "esModuleInterop": true,
    "module": "esnext",
    "moduleResolution": "bundler",
    "resolveJsonModule": true,
    "isolatedModules": true,
    "jsx": "preserve",
    "incremental": true,
    "plugins": [{ "name": "next" }],
    "paths": { "@/*": ["./*"] }
  },
  "include": ["next-env.d.ts", "**/*.ts", "**/*.tsx", ".next/types/**/*.ts"],
  "exclude": ["node_modules"]
}
EOF

echo "📝 Створюю tailwind.config.ts..."
cat > tailwind.config.ts << 'EOF'
import type { Config } from "tailwindcss";

const config: Config = {
  content: ["./app/**/*.{ts,tsx}", "./components/**/*.{ts,tsx}"],
  theme: {
    extend: {
      colors: {
        navy: { DEFAULT: "#172B46", deep: "#101F35" },
        teal: { DEFAULT: "#36B6A4", soft: "#DDF3EF" },
        warm: { white: "#FAFAF7", beige: "#F0EDE5" },
        neutral: { grey: "#E9EDF0" },
        ink: { DEFAULT: "#25313D", muted: "#77828D" },
        amber: { DEFAULT: "#E8A64A", soft: "#FFF4DF" },
      },
      fontFamily: {
        sans: ["var(--font-inter)", "system-ui", "sans-serif"],
      },
      keyframes: {
        pulseSoft: {
          "0%, 100%": { opacity: "1", transform: "scale(1)" },
          "50%": { opacity: "0.6", transform: "scale(1.08)" },
        },
        fadeUp: {
          "0%": { opacity: "0", transform: "translateY(12px)" },
          "100%": { opacity: "1", transform: "translateY(0)" },
        },
      },
      animation: {
        "pulse-soft": "pulseSoft 2.4s ease-in-out infinite",
        "fade-up": "fadeUp 0.7s ease-out both",
      },
    },
  },
  plugins: [],
};

export default config;
EOF

echo "📝 Створюю postcss.config.js..."
cat > postcss.config.js << 'EOF'
module.exports = {
  plugins: {
    tailwindcss: {},
    autoprefixer: {},
  },
};
EOF

echo "📝 Створюю next.config.js..."
cat > next.config.js << 'EOF'
/** @type {import('next').NextConfig} */
const nextConfig = {
  reactStrictMode: true,
};
module.exports = nextConfig;
EOF

echo "📝 Створюю app/globals.css..."
cat > app/globals.css << 'EOF'
@tailwind base;
@tailwind components;
@tailwind utilities;

:root { --font-inter: "Inter", system-ui, sans-serif; }

html { scroll-behavior: smooth; scroll-padding-top: 5rem; }

body {
  background-color: #fafaf7;
  color: #25313d;
  font-feature-settings: "cv02", "cv03", "cv04", "cv11";
  -webkit-font-smoothing: antialiased;
}

@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.001ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.001ms !important;
    scroll-behavior: auto !important;
  }
}

:focus-visible {
  outline: 2px solid #36b6a4;
  outline-offset: 2px;
  border-radius: 4px;
}

.bg-noise {
  background-image: radial-gradient(circle at 1px 1px, rgba(23, 43, 70, 0.04) 1px, transparent 0);
  background-size: 24px 24px;
}
EOF

echo "📝 Створюю app/layout.tsx..."
cat > app/layout.tsx << 'EOF'
import type { Metadata } from "next";
import { Inter } from "next/font/google";
import "./globals.css";

const inter = Inter({ subsets: ["latin"], variable: "--font-inter", display: "swap" });

export const metadata: Metadata = {
  title: "HomePulse – Mehr Sicherheit und ein gutes Gefühl für Angehörige",
  description: "HomePulse analysiert Veränderungen beim Wasser- und Stromverbrauch, damit Angehörige den Alltag ihrer Eltern besser im Blick behalten können – ohne Kameras in Wohnräumen.",
  keywords: ["Alltag älterer Menschen","Angehörige unterstützen","Eltern leben allein","Sicherheit im eigenen Zuhause","Selbstständig im Alter","Smart Home für Senioren","Verbrauchsanalyse im Haushalt","Wasserzähler überwachen","Stromverbrauch analysieren"],
  openGraph: {
    title: "HomePulse – Feel the pulse of the home.",
    description: "Sicherheit ohne Überwachung.",
    type: "website",
    locale: "de_DE",
    siteName: "HomePulse",
  },
  robots: { index: true, follow: true },
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="de" className={inter.variable}>
      <body className="font-sans bg-warm-white text-ink">{children}</body>
    </html>
  );
}
EOF

echo "📝 Створюю public/favicon.svg..."
cat > public/favicon.svg << 'EOF'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64">
  <rect width="64" height="64" rx="14" fill="#172B46"/>
  <path d="M18 34 L28 34 L32 22 L36 42 L40 30 L46 30" stroke="#36B6A4" stroke-width="4" fill="none" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M32 14 L46 26 L46 46 L18 46 L18 26 Z" stroke="#FAFAF7" stroke-width="2.5" fill="none" stroke-linejoin="round"/>
</svg>
EOF

echo "📝 Створюю lib/constants.ts..."
cat > lib/constants.ts << 'EOF'
export const NAV_LINKS = [
  { href: "#so-funktionierts", label: "So funktioniert's" },
  { href: "#vorteile", label: "Vorteile" },
  { href: "#datenschutz", label: "Datenschutz" },
  { href: "#faq", label: "FAQ" },
  { href: "#kontakt", label: "Kontakt" },
] as const;

export const FAQ_ITEMS = [
  { q: "Überwacht HomePulse Menschen?", a: "Nein. Die HomePulse-Kameras sind ausschließlich auf die Zähleranzeigen gerichtet. Das System zeichnet keine Personen auf und beobachtet keine Wohnräume." },
  { q: "Was passiert, wenn sich der Verbrauch längere Zeit nicht verändert?", a: "HomePulse kann einen ungewöhnlich langen Zeitraum ohne erkennbare Verbrauchsänderungen identifizieren und ausgewählte Angehörige informieren. Das bedeutet nicht automatisch, dass ein Problem vorliegt." },
  { q: "Kann HomePulse einen Notruf ersetzen?", a: "Nein. HomePulse ist ein Informationssystem und erkennt Notfälle nicht zuverlässig. Es ersetzt weder Notrufknöpfe noch persönlichen Kontakt, medizinische Geräte oder Rettungsdienste." },
  { q: "Welche Zähler werden unterstützt?", a: "Der Fokus liegt zunächst auf geeigneten Wasser- und Stromzählern. Die Kompatibilität muss im Einzelfall geprüft werden." },
  { q: "Muss meine Mutter oder mein Vater etwas tragen?", a: "Nein. Das Konzept benötigt keine tragbaren Geräte." },
  { q: "Wie erhalte ich Benachrichtigungen?", a: "Die erste Version ist für Telegram geplant. Weitere Benachrichtigungswege können später ergänzt werden." },
  { q: "Werden Fotos gespeichert?", a: "Die vorgesehene Architektur minimiert die Speicherdauer von Bildern und verwendet Zähleraufnahmen ausschließlich zur automatisierten Auswertung. Die konkrete Speicherfrist wird erst nach technischer Verifizierung veröffentlicht." },
  { q: "Funktioniert HomePulse ohne Internet?", a: "Die geplante Version benötigt eine Internetverbindung, um Zählerstände zu übertragen und Benachrichtigungen zuzustellen. Offline-Funktionen könnten später geprüft werden." },
  { q: "Kann ich mehrere Angehörige verbinden?", a: "Der geplante Dienst soll ausgewählte Familienmitglieder unterstützen. Die konkreten Kontogrenzen hängen von der umgesetzten Version ab." },
  { q: "Wann ist HomePulse verfügbar?", a: "Das Produkt befindet sich in Entwicklung. Interessierte Personen können sich für den Pilotversuch registrieren." },
] as const;
EOF

echo "📝 Створюю lib/validation.ts..."
cat > lib/validation.ts << 'EOF'
export type WaitlistForm = {
  firstName: string;
  email: string;
  role: "angehoeriger" | "senior" | "pflegeorganisation" | "sonstiges" | "";
  message: string;
  consent: boolean;
};

export const initialForm: WaitlistForm = {
  firstName: "",
  email: "",
  role: "",
  message: "",
  consent: false,
};

export type FormErrors = Partial<Record<keyof WaitlistForm, string>>;

export function validateForm(form: WaitlistForm): FormErrors {
  const errors: FormErrors = {};
  if (!form.firstName.trim()) errors.firstName = "Bitte geben Sie Ihren Vornamen ein.";
  if (!form.email.trim()) errors.email = "Bitte geben Sie Ihre E-Mail-Adresse ein.";
  else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(form.email.trim())) errors.email = "Bitte geben Sie eine gültige E-Mail-Adresse ein.";
  if (!form.role) errors.role = "Bitte wählen Sie eine Option aus.";
  if (!form.consent) errors.consent = "Bitte bestätigen Sie die Datenschutzhinweise, um fortzufahren.";
  return errors;
}
EOF

echo "📝 Створюю components/shared/Logo.tsx..."
cat > components/shared/Logo.tsx << 'EOF'
import Link from "next/link";
import clsx from "clsx";

export function Logo({ className, variant = "default" }: { className?: string; variant?: "default" | "monochrome"; }) {
  const stroke = variant === "monochrome" ? "currentColor" : "#36B6A4";
  const houseStroke = variant === "monochrome" ? "currentColor" : "#172B46";
  const textColor = variant === "monochrome" ? "currentColor" : "text-navy";

  return (
    <Link href="#top" aria-label="HomePulse Startseite" className={clsx("inline-flex items-center gap-2.5", className)}>
      <span className="relative inline-flex h-9 w-9 items-center justify-center">
        <svg viewBox="0 0 40 40" className="h-9 w-9" aria-hidden="true">
          <path d="M20 6 L32 16 L32 33 L8 33 L8 16 Z" fill="none" stroke={houseStroke} strokeWidth="2.2" strokeLinejoin="round"/>
          <path d="M12 22 L17 22 L19 16 L21 28 L23 20 L26 22 L28 22" fill="none" stroke={stroke} strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="origin-center animate-pulse-soft"/>
        </svg>
      </span>
      <span className="flex flex-col leading-none">
        <span className={clsx("text-[1.15rem] font-semibold tracking-tight", textColor)}>
          Home<span className={variant === "monochrome" ? "" : "text-teal"}>Pulse</span>
        </span>
      </span>
    </Link>
  );
}
EOF

echo "📝 Створюю components/shared/SectionReveal.tsx..."
cat > components/shared/SectionReveal.tsx << 'EOF'
"use client";
import { motion } from "framer-motion";
import { ReactNode } from "react";

export function SectionReveal({ children, delay = 0, className }: { children: ReactNode; delay?: number; className?: string; }) {
  return (
    <motion.div
      initial={{ opacity: 0, y: 18 }}
      whileInView={{ opacity: 1, y: 0 }}
      viewport={{ once: true, margin: "-80px" }}
      transition={{ duration: 0.7, delay, ease: [0.22, 1, 0.36, 1] }}
      className={className}
    >
      {children}
    </motion.div>
  );
}
EOF

echo "📝 Створюю components/shared/PulseGraph.tsx..."
cat > components/shared/PulseGraph.tsx << 'EOF'
"use client";

export function PulseGraph({ variant = "water", className = "" }: { variant?: "water" | "electricity"; className?: string; }) {
  const points = variant === "water"
    ? "0,60 20,55 40,50 60,58 80,45 100,52 120,40 140,48 160,38 180,42 200,30 220,36 240,28 260,32 280,24 300,30"
    : "0,55 20,40 40,48 60,32 80,44 100,26 120,38 140,30 160,42 180,22 200,34 220,20 240,28 260,18 280,26 300,20";
  const stroke = variant === "water" ? "#36B6A4" : "#E8A64A";
  const fillFrom = variant === "water" ? "#DDF3EF" : "#FFF4DF";

  return (
    <svg viewBox="0 0 300 80" className={`w-full ${className}`} role="img" aria-label={variant === "water" ? "Illustrativer Wasserverbrauch über 24 Stunden" : "Illustrativer Stromverbrauch über 24 Stunden"}>
      <defs>
        <linearGradient id={`fill-${variant}`} x1="0" y1="0" x2="0" y2="1">
          <stop offset="0%" stopColor={fillFrom} stopOpacity="0.9"/>
          <stop offset="100%" stopColor={fillFrom} stopOpacity="0"/>
        </linearGradient>
      </defs>
      <polyline points={`${points} 300,80 0,80`} fill={`url(#fill-${variant})`} stroke="none"/>
      <polyline points={points} fill="none" stroke={stroke} strokeWidth="2.5" strokeLinejoin="round" strokeLinecap="round"/>
    </svg>
  );
}
EOF

echo "📝 Створюю components/navigation/Navbar.tsx..."
cat > components/navigation/Navbar.tsx << 'EOF'
"use client";
import { useEffect, useState } from "react";
import { Menu, X } from "lucide-react";
import { Logo } from "@/components/shared/Logo";
import { NAV_LINKS } from "@/lib/constants";
import clsx from "clsx";

export function Navbar() {
  const [scrolled, setScrolled] = useState(false);
  const [open, setOpen] = useState(false);

  useEffect(() => {
    const onScroll = () => setScrolled(window.scrollY > 12);
    onScroll();
    window.addEventListener("scroll", onScroll, { passive: true });
    return () => window.removeEventListener("scroll", onScroll);
  }, []);

  useEffect(() => {
    document.body.style.overflow = open ? "hidden" : "";
    return () => { document.body.style.overflow = ""; };
  }, [open]);

  return (
    <header className={clsx("fixed inset-x-0 top-0 z-50 transition-all duration-300", scrolled ? "bg-warm-white/85 backdrop-blur-md border-b border-neutral-grey/60 shadow-[0_1px_20px_rgba(23,43,70,0.05)]" : "bg-transparent")}>
      <nav className="mx-auto flex max-w-7xl items-center justify-between px-5 py-3.5 sm:px-8" aria-label="Hauptnavigation">
        <Logo />
        <ul className="hidden lg:flex items-center gap-8">
          {NAV_LINKS.map((l) => (
            <li key={l.href}>
              <a href={l.href} className="text-[0.95rem] text-ink/80 hover:text-navy transition-colors">{l.label}</a>
            </li>
          ))}
        </ul>
        <div className="hidden lg:block">
          <a href="#kontakt" className="inline-flex items-center rounded-full bg-navy px-5 py-2.5 text-sm font-medium text-warm-white hover:bg-navy-deep transition-colors shadow-sm">Als Tester anmelden</a>
        </div>
        <button type="button" className="lg:hidden inline-flex h-10 w-10 items-center justify-center rounded-full text-navy hover:bg-teal-soft transition-colors" aria-label={open ? "Menü schließen" : "Menü öffnen"} aria-expanded={open} aria-controls="mobile-menu" onClick={() => setOpen((v) => !v)}>
          {open ? <X size={22} /> : <Menu size={22} />}
        </button>
      </nav>
      <div id="mobile-menu" className={clsx("lg:hidden overflow-hidden transition-[max-height,opacity] duration-300", open ? "max-h-[520px] opacity-100" : "max-h-0 opacity-0")}>
        <div className="bg-warm-white border-t border-neutral-grey/60 px-5 pb-6 pt-2">
          <ul className="flex flex-col">
            {NAV_LINKS.map((l) => (
              <li key={l.href}>
                <a href={l.href} onClick={() => setOpen(false)} className="block py-3 text-[1.05rem] text-ink hover:text-navy">{l.label}</a>
              </li>
            ))}
          </ul>
          <a href="#kontakt" onClick={() => setOpen(false)} className="mt-3 block rounded-full bg-navy px-5 py-3 text-center text-sm font-medium text-warm-white hover:bg-navy-deep">Als Tester anmelden</a>
        </div>
      </div>
    </header>
  );
}
EOF

echo "📝 Створюю components/hero/Hero.tsx..."
cat > components/hero/Hero.tsx << 'EOF'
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
EOF

echo "📝 Створюю components/problem/Problem.tsx..."
cat > components/problem/Problem.tsx << 'EOF'
import { SectionReveal } from "@/components/shared/SectionReveal";
import { MapPin, HelpCircle, EyeOff } from "lucide-react";

const cards = [
  { icon: MapPin, title: "Entfernung", text: "Sie wohnen in einer anderen Stadt oder einem anderen Land und können nicht jederzeit vorbeischauen." },
  { icon: HelpCircle, title: "Unsicherheit", text: "Sie wissen nicht immer, ob sich der Alltag Ihrer Angehörigen wie gewohnt entwickelt." },
  { icon: EyeOff, title: "Privatsphäre", text: "Ihre Eltern möchten selbstständig leben und nicht durch Kameras beobachtet werden." },
];

export function Problem() {
  return (
    <section className="bg-warm-white py-20 sm:py-28">
      <div className="mx-auto max-w-7xl px-5 sm:px-8">
        <SectionReveal>
          <div className="max-w-3xl">
            <h2 className="text-3xl sm:text-4xl lg:text-[2.6rem] lg:leading-[1.15] font-semibold tracking-tight text-navy">
              Man möchte für seine Eltern da sein. Auch aus der Ferne.
            </h2>
            <p className="mt-6 text-lg leading-relaxed text-ink/85">
              Wenn Eltern oder Angehörige allein leben, möchte man wissen, ob im Alltag alles seinen gewohnten Gang geht. Doch tägliche Besuche sind nicht immer möglich. Ständige Anrufe können belastend sein. Und klassische Überwachung fühlt sich für viele Menschen nicht richtig an.
            </p>
          </div>
        </SectionReveal>
        <div className="mt-14 grid gap-6 md:grid-cols-3">
          {cards.map((c, i) => {
            const Icon = c.icon;
            return (
              <SectionReveal key={c.title} delay={0.1 * i}>
                <div className="h-full rounded-2xl border border-neutral-grey/70 bg-warm-beige/60 p-7 transition-all hover:border-teal/40 hover:bg-teal-soft/30">
                  <div className="mb-5 inline-flex h-11 w-11 items-center justify-center rounded-xl bg-navy text-warm-white">
                    <Icon size={20}/>
                  </div>
                  <h3 className="text-lg font-semibold text-navy">{c.title}</h3>
                  <p className="mt-3 text-ink/80 leading-relaxed">{c.text}</p>
                </div>
              </SectionReveal>
            );
          })}
        </div>
      </div>
    </section>
  );
}
EOF

echo "📝 Створюю components/solution/Solution.tsx..."
cat > components/solution/Solution.tsx << 'EOF'
import { SectionReveal } from "@/components/shared/SectionReveal";
import { Droplets, Zap, Cpu, Bell } from "lucide-react";

function FlowDiagram() {
  return (
    <svg viewBox="0 0 900 260" className="w-full h-auto" role="img" aria-label="Ablaufdiagramm: Wasserzähler und Stromzähler senden Daten an HomePulse, das eine Aktivitätsanalyse durchführt und Benachrichtigungen an Angehörige sendet.">
      <defs>
        <marker id="arrow" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse">
          <path d="M0 0 L10 5 L0 10 Z" fill="#36B6A4"/>
        </marker>
      </defs>
      {/* Water meter */}
      <g transform="translate(20 40)">
        <rect x="0" y="0" width="150" height="70" rx="14" fill="#DDF3EF" stroke="#36B6A4" strokeWidth="1.5"/>
        <circle cx="35" cy="35" r="16" fill="#FAFAF7" stroke="#36B6A4" strokeWidth="1.5"/>
        <text x="35" y="40" textAnchor="middle" fontSize="14" fill="#36B6A4" fontFamily="Inter, sans-serif">💧</text>
        <text x="100" y="32" textAnchor="middle" fontSize="13" fontWeight="600" fill="#172B46" fontFamily="Inter, sans-serif">Wasserzähler</text>
        <text x="100" y="50" textAnchor="middle" fontSize="11" fill="#
