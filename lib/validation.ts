export type WaitlistForm = {
  firstName: string;
  email: string;
  role: "angehoeriger" | "senior" | "pflegeorganisation" | "sonstiges" | "";
  message: string;
  consent: boolean;
};

export const initialForm: WaitlistForm = {
  firstName: "",
  email: "",
  role: "",
  message: "",
  consent: false,
};

export type FormErrors = Partial<Record<keyof WaitlistForm, string>>;

export function validateForm(form: WaitlistForm): FormErrors {
  const errors: FormErrors = {};
  if (!form.firstName.trim()) errors.firstName = "Bitte geben Sie Ihren Vornamen ein.";
  if (!form.email.trim()) errors.email = "Bitte geben Sie Ihre E-Mail-Adresse ein.";
  else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(form.email.trim())) errors.email = "Bitte geben Sie eine gültige E-Mail-Adresse ein.";
  if (!form.role) errors.role = "Bitte wählen Sie eine Option aus.";
  if (!form.consent) errors.consent = "Bitte bestätigen Sie die Datenschutzhinweise, um fortzufahren.";
  return errors;
}
