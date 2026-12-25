import { SectionReveal } from "@/components/shared/SectionReveal";
import { Droplets, Zap, Heart } from "lucide-react";

const steps = [
  { icon: Droplets, t: "Wasserzähler", d: "Kleine Module erfassen ausschließlich die Zähleranzeige." },
  { icon: Zap, t: "Stromzähler", d: "Verbrauchsmuster ergänzen die Wasserbeobachtung." },
  { icon: Heart, t: "Benachrichtigung", d: "Bei Auffälligkeiten werden Angehörige informiert." },
];

export function Solution() {
  return (
    <section id="so-funktionierts" className="py-20 sm:py-28">
      <div className="mx-auto max-w-7xl px-5 sm:px-8">
        <SectionReveal>
          <h2 className="max-w-4xl text-3xl sm:text-4xl lg:text-[2.6rem] font-semibold tracking-tight text-navy">
            Wir beobachten nicht die Menschen. Wir verstehen den Rhythmus ihres Zuhauses.
          </h2>
          <p className="mt-6 max-w-3xl text-lg text-ink/85">
            HomePulse überwacht Zählerstände, statt das Alltagsleben von Menschen aufzuzeichnen. Aus Veränderungen beim Wasser- und Stromverbrauch entsteht mit der Zeit ein individuelles Muster des Haushalts.
          </p>
        </SectionReveal>
        <div className="mt-12 grid gap-6 md:grid-cols-3">
          {steps.map(({ icon: Icon, t, d }, i) => (
            <SectionReveal key={t} delay={0.1 * i}>
              <div className="h-full rounded-2xl border border-neutral-grey/70 p-7">
                <div className="mb-4 inline-flex h-11 w-11 items-center justify-center rounded-xl bg-teal-soft text-teal">
                  <Icon size={20} />
                </div>
                <h3 className="text-lg font-semibold text-navy">{t}</h3>
                <p className="mt-2 text-ink/80">{d}</p>
              </div>
            </SectionReveal>
          ))}
        </div>
      </div>
    </section>
  );
}
