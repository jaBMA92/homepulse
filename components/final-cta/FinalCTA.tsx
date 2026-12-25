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
