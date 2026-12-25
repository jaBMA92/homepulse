#!/usr/bin/env bash
set -e

echo "📝 app/page.tsx"
cat > app/page.tsx << 'EOF'
import { Navbar } from "@/components/navigation/Navbar";
import { Hero } from "@/components/hero/Hero";
import { Problem } from "@/components/problem/Problem";
import { Solution } from "@/components/solution/Solution";
import { HowItWorks } from "@/components/how-it-works/HowItWorks";
import { MeterCards } from "@/components/meter-cards/MeterCards";
import { DashboardDemo } from "@/components/dashboard-demo/DashboardDemo";
import { Notifications } from "@/components/notifications/Notifications";
import { Privacy } from "@/components/privacy/Privacy";
import { Audience } from "@/components/audience/Audience";
import { FAQ } from "@/components/faq/FAQ";
import { Waitlist } from "@/components/waitlist/Waitlist";
import { FinalCTA } from "@/components/final-cta/FinalCTA";
import { Footer } from "@/components/footer/Footer";

export default function Home() {
  return (
    <>
      <Navbar />
      <main>
        <Hero />
        <Problem />
        <Solution />
        <HowItWorks />
        <MeterCards />
        <DashboardDemo />
        <Notifications />
        <Privacy />
        <Audience />
        <FAQ />
        <Waitlist />
        <FinalCTA />
      </main>
      <Footer />
    </>
  );
}
EOF

echo "📝 components/how-it-works/HowItWorks.tsx"
cat > components/how-it-works/HowItWorks.tsx << 'EOF'
import { SectionReveal } from "@/components/shared/SectionReveal";

const steps = [
  { n: "1", t: "Einfach am Zähler installiert", d: "Kleine Kameramodule werden direkt vor vorhandenen Wasser- und Stromzählern angebracht. Sie erfassen ausschließlich die Zähleranzeigen." },
  { n: "2", t: "Verbrauch intelligent analysiert", d: "HomePulse liest die Zählerstände aus und analysiert Veränderungen im zeitlichen Verlauf. Mit der Zeit entsteht ein individuelles Muster des Haushalts." },
  { n: "3", t: "Bei Auffälligkeiten informiert", d: "Wenn sich das Verbrauchsmuster ungewöhnlich verändert, erhalten ausgewählte Angehörige eine verständliche Benachrichtigung." },
];

export function HowItWorks() {
  return (
    <section id="vorteile" className="bg-warm-beige/50 py-20 sm:py-28">
      <div className="mx-auto max-w-7xl px-5 sm:px-8">
        <SectionReveal>
          <h2 className="text-3xl sm:text-4xl lg:text-[2.6rem] font-semibold tracking-tight text-navy">
            Drei Schritte. Ein besseres Gefühl.
          </h2>
        </SectionReveal>
        <div className="mt-14 grid gap-6 md:grid-cols-3">
          {steps.map((s, i) => (
            <SectionReveal key={s.n} delay={0.1 * i}>
              <div className="h-full rounded-2xl bg-warm-white p-7 shadow-sm">
                <div className="mb-5 inline-flex h-12 w-12 items-center justify-center rounded-full bg-teal text-warm-white text-xl font-semibold">
                  {s.n}
                </div>
                <h3 className="text-lg font-semibold text-navy">{s.t}</h3>
                <p className="mt-3 text-ink/80 leading-relaxed">{s.d}</p>
              </div>
            </SectionReveal>
          ))}
        </div>
      </div>
    </section>
  );
}
EOF

echo "📝 components/meter-cards/MeterCards.tsx"
cat > components/meter-cards/MeterCards.tsx << 'EOF'
import { SectionReveal } from "@/components/shared/SectionReveal";
import { PulseGraph } from "@/components/shared/PulseGraph";
import { Droplets, Zap } from "lucide-react";

export function MeterCards() {
  return (
    <section className="bg-warm-white py-20 sm:py-28">
      <div className="mx-auto max-w-7xl px-5 sm:px-8">
        <SectionReveal>
          <h2 className="text-3xl sm:text-4xl lg:text-[2.6rem] font-semibold tracking-tight text-navy">
            Der Alltag hinterlässt Spuren im Verbrauch.
          </h2>
        </SectionReveal>
        <div className="mt-14 grid gap-6 md:grid-cols-2">
          <SectionReveal>
            <div className="rounded-2xl border border-neutral-grey/70 p-7">
              <div className="mb-5 inline-flex h-11 w-11 items-center justify-center rounded-xl bg-teal-soft text-teal">
                <Droplets size={20} />
              </div>
              <h3 className="text-xl font-semibold text-navy">Wasser</h3>
              <p className="mt-3 text-ink/80">Wasserverbrauch verändert sich im Tagesverlauf. Wiederkehrende Änderungen können auf gewöhnliche Haushaltsaktivitäten hinweisen.</p>
              <div className="mt-6"><PulseGraph variant="water" /></div>
            </div>
          </SectionReveal>
          <SectionReveal delay={0.15}>
            <div className="rounded-2xl border border-neutral-grey/70 p-7">
              <div className="mb-5 inline-flex h-11 w-11 items-center justify-center rounded-xl bg-amber-soft text-amber">
                <Zap size={20} />
              </div>
              <h3 className="text-xl font-semibold text-navy">Strom</h3>
              <p className="mt-3 text-ink/80">Stromverbrauch verändert sich, wenn Geräte genutzt werden. Verbrauchsmuster ergänzen die Wasserbeobachtung.</p>
              <div className="mt-6"><PulseGraph variant="electricity" /></div>
            </div>
          </SectionReveal>
        </div>
        <SectionReveal delay={0.2}>
          <div className="mt-6 rounded-2xl border border-neutral-grey/70 bg-warm-beige/40 p-7 opacity-80">
            <h3 className="text-lg font-semibold text-navy">Gas — in Planung</h3>
            <p className="mt-2 text-ink/70 text-sm">Gasüberwachung ist für zukünftige Versionen vorgesehen.</p>
          </div>
          <p className="mt-6 text-sm text-ink-muted">
            Die tatsächliche Erkennungsgenauigkeit hängt vom Zählertyp, der Ablesbarkeit und den individuellen Verbrauchsgewohnheiten ab.
          </p>
        </SectionReveal>
      </div>
    </section>
  );
}
EOF

echo "📝 components/dashboard-demo/DashboardDemo.tsx"
cat > components/dashboard-demo/DashboardDemo.tsx << 'EOF'
"use client";
import { SectionReveal } from "@/components/shared/SectionReveal";
import { PulseGraph } from "@/components/shared/PulseGraph";

export function DashboardDemo() {
  return (
    <section className="bg-teal-soft/40 py-20 sm:py-28">
      <div className="mx-auto max-w-7xl px-5 sm:px-8">
        <SectionReveal>
          <h2 className="text-3xl sm:text-4xl lg:text-[2.6rem] font-semibold tracking-tight text-navy">
            So könnte Ihr HomePulse-Dashboard aussehen.
          </h2>
          <p className="mt-4 text-ink/80">Beispielhafte Darstellung mit fiktiven Daten.</p>
        </SectionReveal>
        <SectionReveal delay={0.15}>
          <div className="mt-10 rounded-3xl bg-warm-white p-6 sm:p-10 shadow-sm border border-neutral-grey/60">
            <div className="flex flex-wrap items-center justify-between gap-4">
              <div>
                <p className="text-xs uppercase tracking-widest text-ink-muted">Demo-Haushalt</p>
                <p className="text-lg font-semibold text-navy">Zuhause von Familie Müller</p>
              </div>
              <span className="inline-flex items-center gap-2 rounded-full bg-teal-soft px-3.5 py-1.5 text-sm text-navy">
                <span className="h-2 w-2 rounded-full bg-teal" />
                Gewohntes Verbrauchsmuster
              </span>
            </div>
            <div className="mt-8 grid gap-6 md:grid-cols-3">
              <div className="rounded-2xl bg-warm-beige/60 p-5">
                <p className="text-xs uppercase text-ink-muted">Wasser</p>
                <p className="mt-2 text-2xl font-semibold text-navy">124.582 m³</p>
              </div>
              <div className="rounded-2xl bg-warm-beige/60 p-5">
                <p className="text-xs uppercase text-ink-muted">Strom</p>
                <p className="mt-2 text-2xl font-semibold text-navy">3.842 kWh</p>
              </div>
              <div className="rounded-2xl bg-warm-beige/60 p-5">
                <p className="text-xs uppercase text-ink-muted">Letzte Änderung</p>
                <p className="mt-2 text-2xl font-semibold text-navy">09:42</p>
              </div>
            </div>
            <div className="mt-8 rounded-2xl bg-warm-beige/40 p-5">
              <p className="text-sm text-ink-muted mb-3">Aktivität (24 Stunden)</p>
              <PulseGraph variant="water" />
            </div>
          </div>
          <p className="mt-4 text-xs text-ink-muted text-center">
            Alle Werte sind illustrative Demonstration Data. Keine echten Nutzerdaten.
          </p>
        </SectionReveal>
      </div>
    </section>
  );
}
EOF

echo "📝 components/notifications/Notifications.tsx"
cat > components/notifications/Notifications.tsx << 'EOF'
import { SectionReveal } from "@/components/shared/SectionReveal";

const notes = [
  { t: "HomePulse", h: "Neue Verbrauchsänderung erkannt.", d: "Im Haushalt wurde eine Veränderung des Wasserverbrauchs registriert." },
  { t: "HomePulse – Hinweis", h: "Das gewohnte Verbrauchsmuster hat sich verändert.", d: "In den letzten Stunden wurden weniger Verbrauchsänderungen erkannt als üblich." },
  { t: "HomePulse – Technischer Hinweis", h: "Der aktuelle Zählerstand konnte vorübergehend nicht zuverlässig ausgelesen werden.", d: "" },
];

export function Notifications() {
  return (
    <section className="py-20 sm:py-28">
      <div className="mx-auto max-w-7xl px-5 sm:px-8">
        <SectionReveal>
          <h2 className="max-w-4xl text-3xl sm:text-4xl lg:text-[2.6rem] font-semibold tracking-tight text-navy">
            Sie erfahren von Veränderungen, ohne ständig nachfragen zu müssen.
          </h2>
        </SectionReveal>
        <div className="mt-12 grid gap-5 md:grid-cols-3">
          {notes.map((n, i) => (
            <SectionReveal key={i} delay={0.1 * i}>
              <div className="rounded-2xl border border-neutral-grey/70 bg-warm-white p-5 shadow-sm">
                <p className="text-xs text-ink-muted uppercase">{n.t}</p>
                <p className="mt-2 font-semibold text-navy">{n.h}</p>
                {n.d && <p className="mt-2 text-sm text-ink/80">{n.d}</p>}
              </div>
            </SectionReveal>
          ))}
        </div>
        <p className="mt-8 text-sm text-ink-muted">
          Benachrichtigungen sind informativ und stellen keine Notfallwarnungen dar.
        </p>
      </div>
    </section>
  );
}
EOF

echo "📝 components/privacy/Privacy.tsx"
cat > components/privacy/Privacy.tsx << 'EOF'
import { SectionReveal } from "@/components/shared/SectionReveal";
import { ShieldCheck } from "lucide-react";

const items = [
  { t: "Keine Kameras in Wohnräumen", d: "Die Kameras sind ausschließlich auf die Zähleranzeigen gerichtet." },
  { t: "Keine Videoüberwachung", d: "HomePulse ist kein Videoüberwachungssystem und überträgt keinen Livestream." },
  { t: "Datenminimierung", d: "Es werden nur die für die Zählerauswertung erforderlichen Informationen verarbeitet." },
  { t: "Transparenz", d: "Bewohner wissen, welche Daten verarbeitet werden und wer Benachrichtigungen erhält." },
];

export function Privacy() {
  return (
    <section id="datenschutz" className="bg-teal-soft/40 py-20 sm:py-28">
      <div className="mx-auto max-w-7xl px-5 sm:px-8">
        <SectionReveal>
          <h2 className="max-w-4xl text-3xl sm:text-4xl lg:text-[2.6rem] font-semibold tracking-tight text-navy">
            Mehr Aufmerksamkeit für den Alltag. Weniger Einblick in die Privatsphäre.
          </h2>
        </SectionReveal>
        <div className="mt-12 grid gap-6 md:grid-cols-2 lg:grid-cols-4">
          {items.map((it, i) => (
            <SectionReveal key={it.t} delay={0.08 * i}>
              <div className="h-full rounded-2xl bg-warm-white p-6 shadow-sm">
                <ShieldCheck className="mb-4 text-teal" size={24} />
                <h3 className="text-base font-semibold text-navy">{it.t}</h3>
                <p className="mt-2 text-sm text-ink/80">{it.d}</p>
              </div>
            </SectionReveal>
          ))}
        </div>
      </div>
    </section>
  );
}
EOF

echo "📝 components/audience/Audience.tsx"
cat > components/audience/Audience.tsx << 'EOF'
import { SectionReveal } from "@/components/shared/SectionReveal";

const groups = [
  { t: "Erwachsene Kinder", d: "Für alle, die ihre Eltern unterstützen möchten, auch wenn sie nicht in der Nähe wohnen." },
  { t: "Selbstständige Senior:innen", d: "Für Menschen, die selbstständig leben möchten und gleichzeitig eine zusätzliche Informationsmöglichkeit schätzen." },
  { t: "Pflegeprofis", d: "Eine mögliche zusätzliche Informationsquelle für Organisationen, die Menschen im Alltag begleiten." },
];

export function Audience() {
  return (
    <section className="py-20 sm:py-28">
      <div className="mx-auto max-w-7xl px-5 sm:px-8">
        <SectionReveal>
          <h2 className="text-3xl sm:text-4xl lg:text-[2.6rem] font-semibold tracking-tight text-navy">
            Für Menschen, die sich umeinander kümmern.
          </h2>
        </SectionReveal>
        <div className="mt-12 grid gap-6 md:grid-cols-3">
          {groups.map((g, i) => (
            <SectionReveal key={g.t} delay={0.1 * i}>
              <div className="h-full rounded-2xl border border-neutral-grey/70 bg-warm-beige/40 p-7">
                <h3 className="text-lg font-semibold text-navy">{g.t}</h3>
                <p className="mt-3 text-ink/80 leading-relaxed">{g.d}</p>
              </div>
            </SectionReveal>
          ))}
        </div>
      </div>
    </section>
  );
}
EOF

echo "📝 components/faq/FAQ.tsx"
cat > components/faq/FAQ.tsx << 'EOF'
"use client";
import { useState } from "react";
import { SectionReveal } from "@/components/shared/SectionReveal";
import { FAQ_ITEMS } from "@/lib/constants";
import { ChevronDown } from "lucide-react";

export function FAQ() {
  const [open, setOpen] = useState<number | null>(0);
  return (
    <section id="faq" className="bg-warm-beige/50 py-20 sm:py-28">
      <div className="mx-auto max-w-4xl px-5 sm:px-8">
        <SectionReveal>
          <h2 className="text-3xl sm:text-4xl lg:text-[2.6rem] font-semibold tracking-tight text-navy">
            Häufige Fragen
          </h2>
        </SectionReveal>
        <div className="mt-10 space-y-3">
          {FAQ_ITEMS.map((item, i) => {
            const isOpen = open === i;
            return (
              <SectionReveal key={item.q} delay={0.03 * i}>
                <div className="rounded-2xl bg-warm-white border border-neutral-grey/60">
                  <button
                    type="button"
                    className="flex w-full items-center justify-between gap-4 px-6 py-5 text-left"
                    aria-expanded={isOpen}
                    aria-controls={`faq-${i}`}
                    onClick={() => setOpen(isOpen ? null : i)}
                  >
                    <span className="font-medium text-navy">{item.q}</span>
                    <ChevronDown
                      size={20}
                      className={`shrink-0 text-ink-muted transition-transform ${isOpen ? "rotate-180" : ""}`}
                    />
                  </button>
                  {isOpen && (
                    <div id={`faq-${i}`} className="px-6 pb-6 text-ink/80 leading-relaxed">
                      {item.a}
                    </div>
                  )}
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

echo "📝 components/waitlist/Waitlist.tsx"
cat > components/waitlist/Waitlist.tsx << 'EOF'
"use client";
import { useState } from "react";
import { SectionReveal } from "@/components/shared/SectionReveal";
import { initialForm, validateForm, type WaitlistForm, type FormErrors } from "@/lib/validation";

export function Waitlist() {
  const [form, setForm] = useState<WaitlistForm>(initialForm);
  const [errors, setErrors] = useState<FormErrors>({});
  const [state, setState] = useState<"idle" | "loading" | "success">("idle");

  const onSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    const errs = validateForm(form);
    setErrors(errs);
    if (Object.keys(errs).length > 0) return;
    setState("loading");
    setTimeout(() => setState("success"), 800);
  };

  return (
    <section id="kontakt" className="py-20 sm:py-28">
      <div className="mx-auto max-w-3xl px-5 sm:px-8">
        <SectionReveal>
          <h2 className="text-3xl sm:text-4xl lg:text-[2.6rem] font-semibold tracking-tight text-navy">
            Werden Sie Teil der HomePulse-Entwicklung.
          </h2>
          <p className="mt-5 text-lg text-ink/85">
            Wir suchen erste Testhaushalte in Deutschland, die HomePulse gemeinsam mit uns ausprobieren und weiterentwickeln möchten.
          </p>
        </SectionReveal>

        <SectionReveal delay={0.1}>
          {state === "success" ? (
            <div className="mt-10 rounded-2xl border border-teal/40 bg-teal-soft/40 p-8 text-center">
              <p className="text-lg font-semibold text-navy">Vielen Dank für Ihr Interesse!</p>
              <p className="mt-2 text-ink/80">Dies ist eine Demonstration. In der echten Version wird Ihre Anfrage gespeichert und Sie erhalten eine Bestätigung per E-Mail.</p>
            </div>
          ) : (
            <form onSubmit={onSubmit} className="mt-10 space-y-5" noValidate>
              <div>
                <label htmlFor="firstName" className="block text-sm font-medium text-navy">Vorname</label>
                <input
                  id="firstName"
                  type="text"
                  value={form.firstName}
                  onChange={(e) => setForm({ ...form, firstName: e.target.value })}
                  aria-invalid={!!errors.firstName}
                  className="mt-1 w-full rounded-lg border border-neutral-grey bg-warm-white px-4 py-3 text-ink focus:border-teal focus:outline-none"
                />
                {errors.firstName && <p className="mt-1 text-sm text-amber">{errors.firstName}</p>}
              </div>
              <div>
                <label htmlFor="email" className="block text-sm font-medium text-navy">E-Mail-Adresse</label>
                <input
                  id="email"
                  type="email"
                  value={form.email}
                  onChange={(e) => setForm({ ...form, email: e.target.value })}
                  aria-invalid={!!errors.email}
                  className="mt-1 w-full rounded-lg border border-neutral-grey bg-warm-white px-4 py-3 text-ink focus:border-teal focus:outline-none"
                />
                {errors.email && <p className="mt-1 text-sm text-amber">{errors.email}</p>}
              </div>
              <div>
                <label htmlFor="role" className="block text-sm font-medium text-navy">Ich interessiere mich als:</label>
                <select
                  id="role"
                  value={form.role}
                  onChange={(e) => setForm({ ...form, role: e.target.value as WaitlistForm["role"] })}
                  aria-invalid={!!errors.role}
                  className="mt-1 w-full rounded-lg border border-neutral-grey bg-warm-white px-4 py-3 text-ink focus:border-teal focus:outline-none"
                >
                  <option value="">Bitte wählen…</option>
                  <option value="angehoeriger">Angehöriger</option>
                  <option value="senior">Senior / Bewohner</option>
                  <option value="pflegeorganisation">Pflegeorganisation</option>
                  <option value="sonstiges">Sonstiges</option>
                </select>
                {errors.role && <p className="mt-1 text-sm text-amber">{errors.role}</p>}
              </div>
              <div>
                <label htmlFor="message" className="block text-sm font-medium text-navy">Nachricht (optional)</label>
                <textarea
                  id="message"
                  rows={4}
                  value={form.message}
                  onChange={(e) => setForm({ ...form, message: e.target.value })}
                  className="mt-1 w-full rounded-lg border border-neutral-grey bg-warm-white px-4 py-3 text-ink focus:border-teal focus:outline-none"
                />
              </div>
              <div>
                <label className="flex items-start gap-3 text-sm text-ink/85">
                  <input
                    type="checkbox"
                    checked={form.consent}
                    onChange={(e) => setForm({ ...form, consent: e.target.checked })}
                    className="mt-1 h-4 w-4"
                  />
                  <span>Ich habe die Datenschutzhinweise gelesen und bin mit der Verarbeitung meiner Angaben zur Kontaktaufnahme einverstanden.</span>
                </label>
                {errors.consent && <p className="mt-1 text-sm text-amber">{errors.consent}</p>}
              </div>
              <button
                type="submit"
                disabled={state === "loading"}
                className="w-full rounded-full bg-navy px-6 py-4 text-sm font-medium text-warm-white hover:bg-navy-deep transition-colors disabled:opacity-60"
              >
                {state === "loading" ? "Wird gesendet…" : "Für den Pilotversuch anmelden"}
              </button>
              <p className="text-xs text-ink-muted">
                Hinweis: Das Formular befindet sich derzeit im Demonstrationsmodus. Es werden keine Daten übertragen oder gespeichert.
              </p>
            </form>
          )}
        </SectionReveal>
      </div>
    </section>
  );
}
EOF

echo "📝 components/final-cta/FinalCTA.tsx"
cat > components/final-cta/FinalCTA.tsx << 'EOF'
import { SectionReveal } from "@/components/shared/SectionReveal";

export function FinalCTA() {
  return (
    <section className="bg-navy text-warm-white py-20 sm:py-28">
      <div className="mx-auto max-w-4xl px-5 sm:px-8 text-center">
        <SectionReveal>
          <h2 className="text-3xl sm:text-4xl lg:text-[2.6rem] font-semibold tracking-tight">
            Ein gutes Gefühl beginnt mit einem kleinen Schritt.
          </h2>
          <p className="mt-6 text-lg text-warm-white/85 max-w-2xl mx-auto">
            Entdecken Sie, wie HomePulse helfen kann, Veränderungen im Alltag frühzeitig wahrzunehmen – ohne die Privatsphäre Ihrer Angehörigen zu beeinträchtigen.
          </p>
          <a href="#kontakt" className="mt-9 inline-flex items-center rounded-full bg-teal px-7 py-3.5 text-sm font-medium text-navy hover:bg-teal-soft transition-colors">
            Jetzt Interesse anmelden
          </a>
        </SectionReveal>
      </div>
    </section>
  );
}
EOF

echo "📝 components/footer/Footer.tsx"
cat > components/footer/Footer.tsx << 'EOF'
import { Logo } from "@/components/shared/Logo";
import { NAV_LINKS } from "@/lib/constants";

export function Footer() {
  return (
    <footer className="bg-warm-beige/60 border-t border-neutral-grey/60 py-12">
      <div className="mx-auto max-w-7xl px-5 sm:px-8 grid gap-8 md:grid-cols-3">
        <div>
          <Logo />
          <p className="mt-4 text-sm text-ink-muted max-w-xs">Feel the pulse of the home.</p>
        </div>
        <div>
          <p className="text-sm font-semibold text-navy mb-3">Navigation</p>
          <ul className="space-y-2">
            {NAV_LINKS.map((l) => (
              <li key={l.href}><a href={l.href} className="text-sm text-ink/80 hover:text-navy">{l.label}</a></li>
            ))}
          </ul>
        </div>
        <div>
          <p className="text-sm font-semibold text-navy mb-3">Rechtliches</p>
          <ul className="space-y-2">
            <li><a href="/impressum" className="text-sm text-ink/80 hover:text-navy">Impressum</a></li>
            <li><a href="/datenschutz" className="text-sm text-ink/80 hover:text-navy">Datenschutz</a></li>
            <li><span className="text-sm text-ink/60">[Kontakt-Platzhalter]</span></li>
          </ul>
        </div>
      </div>
      <div className="mx-auto max-w-7xl px-5 sm:px-8 mt-10 pt-6 border-t border-neutral-grey/60">
        <p className="text-xs text-ink-muted">
          HomePulse liefert Informationen über Veränderungen des Haushaltsverbrauchs. Der Dienst ist kein Notrufsystem und kann keine Aussage über den Gesundheitszustand oder die Sicherheit einer Person garantieren.
        </p>
        <p className="mt-3 text-xs text-ink-muted">© {new Date().getFullYear()} HomePulse · Platzhalter</p>
      </div>
    </footer>
  );
}
EOF

echo "📝 app/impressum/page.tsx"
cat > app/impressum/page.tsx << 'EOF'
export default function Impressum() {
  return (
    <main className="mx-auto max-w-3xl px-5 py-16">
      <h1 className="text-3xl font-semibold text-navy">Impressum</h1>
      <p className="mt-6 text-ink/80">Angaben gemäß § 5 TMG:</p>
      <div className="mt-4 rounded-2xl border border-neutral-grey/60 bg-warm-beige/40 p-6 text-ink/80">
        <p>[Firmenname / Name des Verantwortlichen]</p>
        <p>[Straße und Hausnummer]</p>
        <p>[PLZ und Ort]</p>
        <p>[Land]</p>
        <p className="mt-4">E-Mail: [E-Mail-Platzhalter]</p>
        <p>Telefon: [Telefon-Platzhalter]</p>
        <p className="mt-4 text-sm text-ink-muted">USt-IdNr.: [Platzhalter] · Registergericht: [Platzhalter] · Registernummer: [Platzhalter]</p>
      </div>
      <p className="mt-6 text-sm text-ink-muted">Diese Angaben müssen vom Gründer vor Veröffentlichung ergänzt werden.</p>
    </main>
  );
}
EOF

echo "📝 app/datenschutz/page.tsx"
cat > app/datenschutz/page.tsx << 'EOF'
export default function Datenschutz() {
  return (
    <main className="mx-auto max-w-3xl px-5 py-16">
      <h1 className="text-3xl font-semibold text-navy">Datenschutzerklärung</h1>
      <div className="mt-6 space-y-4 text-ink/80">
        <p>Der Schutz personenbezogener Daten ist HomePulse wichtig. Diese Seite wird vor der öffentlichen Veröffentlichung mit einer vollständigen Datenschutzerklärung ergänzt.</p>
        <div className="rounded-2xl border border-neutral-grey/60 bg-warm-beige/40 p-6 text-sm text-ink-muted">
          <p><strong>Platzhalter:</strong> Vor der Veröffentlichung müssen folgende Angaben ergänzt werden:</p>
          <ul className="mt-3 space-y-1 list-disc list-inside">
            <li>Verantwortliche Stelle</li>
            <li>Zweck der Datenverarbeitung</li>
            <li>Rechtsgrundlagen (Art. 6 DSGVO)</li>
            <li>Empfänger der Daten (Hosting-Anbieter, etc.)</li>
            <li>Speicherdauer</li>
            <li>Rechte der Betroffenen</li>
            <li>Widerrufsmöglichkeiten</li>
            <li>Beschwerderecht bei der Aufsichtsbehörde</li>
          </ul>
        </div>
      </div>
    </main>
  );
}
EOF

echo ""
echo "✅ Готово! Тепер запустіть:"
echo "   npm install"
echo "   npm run dev"
