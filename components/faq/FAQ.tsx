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
