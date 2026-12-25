import type { Metadata } from "next";
import { Inter } from "next/font/google";
import "./globals.css";

const inter = Inter({ subsets: ["latin"], variable: "--font-inter", display: "swap" });

export const metadata: Metadata = {
  title: "HomePulse – Mehr Sicherheit und ein gutes Gefühl für Angehörige",
  description: "HomePulse analysiert Veränderungen beim Wasser- und Stromverbrauch, damit Angehörige den Alltag ihrer Eltern besser im Blick behalten können – ohne Kameras in Wohnräumen.",
  keywords: ["Alltag älterer Menschen","Angehörige unterstützen","Eltern leben allein","Sicherheit im eigenen Zuhause","Selbstständig im Alter","Smart Home für Senioren","Verbrauchsanalyse im Haushalt","Wasserzähler überwachen","Stromverbrauch analysieren"],
  openGraph: {
    title: "HomePulse – Feel the pulse of the home.",
    description: "Sicherheit ohne Überwachung.",
    type: "website",
    locale: "de_DE",
    siteName: "HomePulse",
  },
  robots: { index: true, follow: true },
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="de" className={inter.variable}>
      <body className="font-sans bg-warm-white text-ink">{children}</body>
    </html>
  );
}
