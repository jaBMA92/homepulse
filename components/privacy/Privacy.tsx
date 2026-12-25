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
