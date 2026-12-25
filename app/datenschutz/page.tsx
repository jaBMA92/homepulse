export default function Datenschutz() {
  return (
    <main className="mx-auto max-w-3xl px-5 py-16">
      <h1 className="text-3xl font-semibold text-navy">Datenschutzerklärung</h1>
      <div className="mt-6 space-y-4 text-ink/80">
        <p>Der Schutz personenbezogener Daten ist HomePulse wichtig. Diese Seite wird vor der öffentlichen Veröffentlichung mit einer vollständigen Datenschutzerklärung ergänzt.</p>
        <div className="rounded-2xl border border-neutral-grey/60 bg-warm-beige/40 p-6 text-sm text-ink-muted">
          <p><strong>Platzhalter:</strong> Vor der Veröffentlichung müssen folgende Angaben ergänzt werden:</p>
          <ul className="mt-3 space-y-1 list-disc list-inside">
            <li>Verantwortliche Stelle</li>
            <li>Zweck der Datenverarbeitung</li>
            <li>Rechtsgrundlagen (Art. 6 DSGVO)</li>
            <li>Empfänger der Daten (Hosting-Anbieter, etc.)</li>
            <li>Speicherdauer</li>
            <li>Rechte der Betroffenen</li>
            <li>Widerrufsmöglichkeiten</li>
            <li>Beschwerderecht bei der Aufsichtsbehörde</li>
          </ul>
        </div>
      </div>
    </main>
  );
}
