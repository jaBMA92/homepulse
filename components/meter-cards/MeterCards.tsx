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
