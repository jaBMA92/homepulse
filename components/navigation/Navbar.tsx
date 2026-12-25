"use client";
import { useEffect, useState } from "react";
import { Menu, X } from "lucide-react";
import { Logo } from "@/components/shared/Logo";
import { NAV_LINKS } from "@/lib/constants";
import clsx from "clsx";

export function Navbar() {
  const [scrolled, setScrolled] = useState(false);
  const [open, setOpen] = useState(false);

  useEffect(() => {
    const onScroll = () => setScrolled(window.scrollY > 12);
    onScroll();
    window.addEventListener("scroll", onScroll, { passive: true });
    return () => window.removeEventListener("scroll", onScroll);
  }, []);

  useEffect(() => {
    document.body.style.overflow = open ? "hidden" : "";
    return () => { document.body.style.overflow = ""; };
  }, [open]);

  return (
    <header className={clsx("fixed inset-x-0 top-0 z-50 transition-all duration-300", scrolled ? "bg-warm-white/85 backdrop-blur-md border-b border-neutral-grey/60 shadow-[0_1px_20px_rgba(23,43,70,0.05)]" : "bg-transparent")}>
      <nav className="mx-auto flex max-w-7xl items-center justify-between px-5 py-3.5 sm:px-8" aria-label="Hauptnavigation">
        <Logo />
        <ul className="hidden lg:flex items-center gap-8">
          {NAV_LINKS.map((l) => (
            <li key={l.href}>
              <a href={l.href} className="text-[0.95rem] text-ink/80 hover:text-navy transition-colors">{l.label}</a>
            </li>
          ))}
        </ul>
        <div className="hidden lg:block">
          <a href="#kontakt" className="inline-flex items-center rounded-full bg-navy px-5 py-2.5 text-sm font-medium text-warm-white hover:bg-navy-deep transition-colors shadow-sm">Als Tester anmelden</a>
        </div>
        <button type="button" className="lg:hidden inline-flex h-10 w-10 items-center justify-center rounded-full text-navy hover:bg-teal-soft transition-colors" aria-label={open ? "Menü schließen" : "Menü öffnen"} aria-expanded={open} aria-controls="mobile-menu" onClick={() => setOpen((v) => !v)}>
          {open ? <X size={22} /> : <Menu size={22} />}
        </button>
      </nav>
      <div id="mobile-menu" className={clsx("lg:hidden overflow-hidden transition-[max-height,opacity] duration-300", open ? "max-h-[520px] opacity-100" : "max-h-0 opacity-0")}>
        <div className="bg-warm-white border-t border-neutral-grey/60 px-5 pb-6 pt-2">
          <ul className="flex flex-col">
            {NAV_LINKS.map((l) => (
              <li key={l.href}>
                <a href={l.href} onClick={() => setOpen(false)} className="block py-3 text-[1.05rem] text-ink hover:text-navy">{l.label}</a>
              </li>
            ))}
          </ul>
          <a href="#kontakt" onClick={() => setOpen(false)} className="mt-3 block rounded-full bg-navy px-5 py-3 text-center text-sm font-medium text-warm-white hover:bg-navy-deep">Als Tester anmelden</a>
        </div>
      </div>
    </header>
  );
}
