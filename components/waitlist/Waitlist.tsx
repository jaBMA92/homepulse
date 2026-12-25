"use client";
import { useState } from "react";
import { SectionReveal } from "@/components/shared/SectionReveal";
import { initialForm, validateForm, type WaitlistForm, type FormErrors } from "@/lib/validation";

export function Waitlist() {
  const [form, setForm] = useState<WaitlistForm>(initialForm);
  const [errors, setErrors] = useState<FormErrors>({});
  const [state, setState] = useState<"idle" | "loading" | "success">("idle");

  const onSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    const errs = validateForm(form);
    setErrors(errs);
    if (Object.keys(errs).length > 0) return;
    setState("loading");
    setTimeout(() => setState("success"), 800);
  };

  return (
    <section id="kontakt" className="py-20 sm:py-28">
      <div className="mx-auto max-w-3xl px-5 sm:px-8">
        <SectionReveal>
          <h2 className="text-3xl sm:text-4xl lg:text-[2.6rem] font-semibold tracking-tight text-navy">
            Werden Sie Teil der HomePulse-Entwicklung.
          </h2>
          <p className="mt-5 text-lg text-ink/85">
            Wir suchen erste Testhaushalte in Deutschland, die HomePulse gemeinsam mit uns ausprobieren und weiterentwickeln möchten.
          </p>
        </SectionReveal>

        <SectionReveal delay={0.1}>
          {state === "success" ? (
            <div className="mt-10 rounded-2xl border border-teal/40 bg-teal-soft/40 p-8 text-center">
              <p className="text-lg font-semibold text-navy">Vielen Dank für Ihr Interesse!</p>
              <p className="mt-2 text-ink/80">Dies ist eine Demonstration. In der echten Version wird Ihre Anfrage gespeichert und Sie erhalten eine Bestätigung per E-Mail.</p>
            </div>
          ) : (
            <form onSubmit={onSubmit} className="mt-10 space-y-5" noValidate>
              <div>
                <label htmlFor="firstName" className="block text-sm font-medium text-navy">Vorname</label>
                <input
                  id="firstName"
                  type="text"
                  value={form.firstName}
                  onChange={(e) => setForm({ ...form, firstName: e.target.value })}
                  aria-invalid={!!errors.firstName}
                  className="mt-1 w-full rounded-lg border border-neutral-grey bg-warm-white px-4 py-3 text-ink focus:border-teal focus:outline-none"
                />
                {errors.firstName && <p className="mt-1 text-sm text-amber">{errors.firstName}</p>}
              </div>
              <div>
                <label htmlFor="email" className="block text-sm font-medium text-navy">E-Mail-Adresse</label>
                <input
                  id="email"
                  type="email"
                  value={form.email}
                  onChange={(e) => setForm({ ...form, email: e.target.value })}
                  aria-invalid={!!errors.email}
                  className="mt-1 w-full rounded-lg border border-neutral-grey bg-warm-white px-4 py-3 text-ink focus:border-teal focus:outline-none"
                />
                {errors.email && <p className="mt-1 text-sm text-amber">{errors.email}</p>}
              </div>
              <div>
                <label htmlFor="role" className="block text-sm font-medium text-navy">Ich interessiere mich als:</label>
                <select
                  id="role"
                  value={form.role}
                  onChange={(e) => setForm({ ...form, role: e.target.value as WaitlistForm["role"] })}
                  aria-invalid={!!errors.role}
                  className="mt-1 w-full rounded-lg border border-neutral-grey bg-warm-white px-4 py-3 text-ink focus:border-teal focus:outline-none"
                >
                  <option value="">Bitte wählen…</option>
                  <option value="angehoeriger">Angehöriger</option>
                  <option value="senior">Senior / Bewohner</option>
                  <option value="pflegeorganisation">Pflegeorganisation</option>
                  <option value="sonstiges">Sonstiges</option>
                </select>
                {errors.role && <p className="mt-1 text-sm text-amber">{errors.role}</p>}
              </div>
              <div>
                <label htmlFor="message" className="block text-sm font-medium text-navy">Nachricht (optional)</label>
                <textarea
                  id="message"
                  rows={4}
                  value={form.message}
                  onChange={(e) => setForm({ ...form, message: e.target.value })}
                  className="mt-1 w-full rounded-lg border border-neutral-grey bg-warm-white px-4 py-3 text-ink focus:border-teal focus:outline-none"
                />
              </div>
              <div>
                <label className="flex items-start gap-3 text-sm text-ink/85">
                  <input
                    type="checkbox"
                    checked={form.consent}
                    onChange={(e) => setForm({ ...form, consent: e.target.checked })}
                    className="mt-1 h-4 w-4"
                  />
                  <span>Ich habe die Datenschutzhinweise gelesen und bin mit der Verarbeitung meiner Angaben zur Kontaktaufnahme einverstanden.</span>
                </label>
                {errors.consent && <p className="mt-1 text-sm text-amber">{errors.consent}</p>}
              </div>
              <button
                type="submit"
                disabled={state === "loading"}
                className="w-full rounded-full bg-navy px-6 py-4 text-sm font-medium text-warm-white hover:bg-navy-deep transition-colors disabled:opacity-60"
              >
                {state === "loading" ? "Wird gesendet…" : "Für den Pilotversuch anmelden"}
              </button>
              <p className="text-xs text-ink-muted">
                Hinweis: Das Formular befindet sich derzeit im Demonstrationsmodus. Es werden keine Daten übertragen oder gespeichert.
              </p>
            </form>
          )}
        </SectionReveal>
      </div>
    </section>
  );
}
