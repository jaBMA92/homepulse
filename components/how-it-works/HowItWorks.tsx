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
