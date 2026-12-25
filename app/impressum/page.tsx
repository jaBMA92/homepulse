export default function Impressum() {
  return (
    <main className="mx-auto max-w-3xl px-5 py-16">
      <h1 className="text-3xl font-semibold text-navy">Impressum</h1>
      <p className="mt-6 text-ink/80">Angaben gemäß § 5 TMG:</p>
      <div className="mt-4 rounded-2xl border border-neutral-grey/60 bg-warm-beige/40 p-6 text-ink/80">
        <p>[Firmenname / Name des Verantwortlichen]</p>
        <p>[Straße und Hausnummer]</p>
        <p>[PLZ und Ort]</p>
        <p>[Land]</p>
        <p className="mt-4">E-Mail: [E-Mail-Platzhalter]</p>
        <p>Telefon: [Telefon-Platzhalter]</p>
        <p className="mt-4 text-sm text-ink-muted">USt-IdNr.: [Platzhalter] · Registergericht: [Platzhalter] · Registernummer: [Platzhalter]</p>
      </div>
      <p className="mt-6 text-sm text-ink-muted">Diese Angaben müssen vom Gründer vor Veröffentlichung ergänzt werden.</p>
    </main>
  );
}
