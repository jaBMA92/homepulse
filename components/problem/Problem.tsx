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
