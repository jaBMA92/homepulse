import Link from "next/link";
import clsx from "clsx";

export function Logo({ className, variant = "default" }: { className?: string; variant?: "default" | "monochrome"; }) {
  const stroke = variant === "monochrome" ? "currentColor" : "#36B6A4";
  const houseStroke = variant === "monochrome" ? "currentColor" : "#172B46";
  const textColor = variant === "monochrome" ? "currentColor" : "text-navy";

  return (
    <Link href="#top" aria-label="HomePulse Startseite" className={clsx("inline-flex items-center gap-2.5", className)}>
      <span className="relative inline-flex h-9 w-9 items-center justify-center">
        <svg viewBox="0 0 40 40" className="h-9 w-9" aria-hidden="true">
          <path d="M20 6 L32 16 L32 33 L8 33 L8 16 Z" fill="none" stroke={houseStroke} strokeWidth="2.2" strokeLinejoin="round"/>
          <path d="M12 22 L17 22 L19 16 L21 28 L23 20 L26 22 L28 22" fill="none" stroke={stroke} strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" className="origin-center animate-pulse-soft"/>
        </svg>
      </span>
      <span className="flex flex-col leading-none">
        <span className={clsx("text-[1.15rem] font-semibold tracking-tight", textColor)}>
          Home<span className={variant === "monochrome" ? "" : "text-teal"}>Pulse</span>
        </span>
      </span>
    </Link>
  );
}
