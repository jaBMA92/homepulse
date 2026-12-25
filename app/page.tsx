import { Navbar } from "@/components/navigation/Navbar";
import { Hero } from "@/components/hero/Hero";
import { Problem } from "@/components/problem/Problem";
import { Solution } from "@/components/solution/Solution";
import { HowItWorks } from "@/components/how-it-works/HowItWorks";
import { MeterCards } from "@/components/meter-cards/MeterCards";
import { DashboardDemo } from "@/components/dashboard-demo/DashboardDemo";
import { Notifications } from "@/components/notifications/Notifications";
import { Privacy } from "@/components/privacy/Privacy";
import { Audience } from "@/components/audience/Audience";
import { FAQ } from "@/components/faq/FAQ";
import { Waitlist } from "@/components/waitlist/Waitlist";
import { FinalCTA } from "@/components/final-cta/FinalCTA";
import { Footer } from "@/components/footer/Footer";

export default function Home() {
  return (
    <>
      <Navbar />
      <main>
        <Hero />
        <Problem />
        <Solution />
        <HowItWorks />
        <MeterCards />
        <DashboardDemo />
        <Notifications />
        <Privacy />
        <Audience />
        <FAQ />
        <Waitlist />
        <FinalCTA />
      </main>
      <Footer />
    </>
  );
}
