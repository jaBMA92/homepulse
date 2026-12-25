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
