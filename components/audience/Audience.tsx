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
