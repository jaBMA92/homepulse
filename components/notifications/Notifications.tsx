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
