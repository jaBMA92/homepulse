"use client";

export function PulseGraph({ variant = "water", className = "" }: { variant?: "water" | "electricity"; className?: string; }) {
  const points = variant === "water"
    ? "0,60 20,55 40,50 60,58 80,45 100,52 120,40 140,48 160,38 180,42 200,30 220,36 240,28 260,32 280,24 300,30"
    : "0,55 20,40 40,48 60,32 80,44 100,26 120,38 140,30 160,42 180,22 200,34 220,20 240,28 260,18 280,26 300,20";
  const stroke = variant === "water" ? "#36B6A4" : "#E8A64A";
  const fillFrom = variant === "water" ? "#DDF3EF" : "#FFF4DF";

  return (
    <svg viewBox="0 0 300 80" className={`w-full ${className}`} role="img" aria-label={variant === "water" ? "Illustrativer Wasserverbrauch über 24 Stunden" : "Illustrativer Stromverbrauch über 24 Stunden"}>
      <defs>
        <linearGradient id={`fill-${variant}`} x1="0" y1="0" x2="0" y2="1">
          <stop offset="0%" stopColor={fillFrom} stopOpacity="0.9"/>
          <stop offset="100%" stopColor={fillFrom} stopOpacity="0"/>
        </linearGradient>
      </defs>
      <polyline points={`${points} 300,80 0,80`} fill={`url(#fill-${variant})`} stroke="none"/>
      <polyline points={points} fill="none" stroke={stroke} strokeWidth="2.5" strokeLinejoin="round" strokeLinecap="round"/>
    </svg>
  );
}
