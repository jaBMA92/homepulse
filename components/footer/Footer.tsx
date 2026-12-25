import { Logo } from "@/components/shared/Logo";
import { NAV_LINKS } from "@/lib/constants";

export function Footer() {
  return (
    <footer className="bg-warm-beige/60 border-t border-neutral-grey/60 py-12">
      <div className="mx-auto max-w-7xl px-5 sm:px-8 grid gap-8 md:grid-cols-3">
        <div>
          <Logo />
          <p className="mt-4 text-sm text-ink-muted max-w-xs">Feel the pulse of the home.</p>
        </div>
        <div>
          <p className="text-sm font-semibold text-navy mb-3">Navigation</p>
          <ul className="space-y-2">
            {NAV_LINKS.map((l) => (
              <li key={l.href}><a href={l.href} className="text-sm text-ink/80 hover:text-navy">{l.label}</a></li>
            ))}
          </ul>
        </div>
        <div>
          <p className="text-sm font-semibold text-navy mb-3">Rechtliches</p>
          <ul className="space-y-2">
            <li><a href="/impressum" className="text-sm text-ink/80 hover:text-navy">Impressum</a></li>
            <li><a href="/datenschutz" className="text-sm text-ink/80 hover:text-navy">Datenschutz</a></li>
            <li><span className="text-sm text-ink/60">[Kontakt-Platzhalter]</span></li>
          </ul>
        </div>
      </div>
      <div className="mx-auto max-w-7xl px-5 sm:px-8 mt-10 pt-6 border-t border-neutral-grey/60">
        <p className="text-xs text-ink-muted">
          HomePulse liefert Informationen über Veränderungen des Haushaltsverbrauchs. Der Dienst ist kein Notrufsystem und kann keine Aussage über den Gesundheitszustand oder die Sicherheit einer Person garantieren.
        </p>
        <p className="mt-3 text-xs text-ink-muted">© {new Date().getFullYear()} HomePulse · Platzhalter</p>
      </div>
    </footer>
  );
}
