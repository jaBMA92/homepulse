export const NAV_LINKS = [
  { href: "#so-funktionierts", label: "So funktioniert's" },
  { href: "#vorteile", label: "Vorteile" },
  { href: "#datenschutz", label: "Datenschutz" },
  { href: "#faq", label: "FAQ" },
  { href: "#kontakt", label: "Kontakt" },
] as const;

export const FAQ_ITEMS = [
  { q: "Überwacht HomePulse Menschen?", a: "Nein. Die HomePulse-Kameras sind ausschließlich auf die Zähleranzeigen gerichtet. Das System zeichnet keine Personen auf und beobachtet keine Wohnräume." },
  { q: "Was passiert, wenn sich der Verbrauch längere Zeit nicht verändert?", a: "HomePulse kann einen ungewöhnlich langen Zeitraum ohne erkennbare Verbrauchsänderungen identifizieren und ausgewählte Angehörige informieren. Das bedeutet nicht automatisch, dass ein Problem vorliegt." },
  { q: "Kann HomePulse einen Notruf ersetzen?", a: "Nein. HomePulse ist ein Informationssystem und erkennt Notfälle nicht zuverlässig. Es ersetzt weder Notrufknöpfe noch persönlichen Kontakt, medizinische Geräte oder Rettungsdienste." },
  { q: "Welche Zähler werden unterstützt?", a: "Der Fokus liegt zunächst auf geeigneten Wasser- und Stromzählern. Die Kompatibilität muss im Einzelfall geprüft werden." },
  { q: "Muss meine Mutter oder mein Vater etwas tragen?", a: "Nein. Das Konzept benötigt keine tragbaren Geräte." },
  { q: "Wie erhalte ich Benachrichtigungen?", a: "Die erste Version ist für Telegram geplant. Weitere Benachrichtigungswege können später ergänzt werden." },
  { q: "Werden Fotos gespeichert?", a: "Die vorgesehene Architektur minimiert die Speicherdauer von Bildern und verwendet Zähleraufnahmen ausschließlich zur automatisierten Auswertung. Die konkrete Speicherfrist wird erst nach technischer Verifizierung veröffentlicht." },
  { q: "Funktioniert HomePulse ohne Internet?", a: "Die geplante Version benötigt eine Internetverbindung, um Zählerstände zu übertragen und Benachrichtigungen zuzustellen. Offline-Funktionen könnten später geprüft werden." },
  { q: "Kann ich mehrere Angehörige verbinden?", a: "Der geplante Dienst soll ausgewählte Familienmitglieder unterstützen. Die konkreten Kontogrenzen hängen von der umgesetzten Version ab." },
  { q: "Wann ist HomePulse verfügbar?", a: "Das Produkt befindet sich in Entwicklung. Interessierte Personen können sich für den Pilotversuch registrieren." },
] as const;
