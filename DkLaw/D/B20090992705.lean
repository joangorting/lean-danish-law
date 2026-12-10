import DkLaw.Basic

namespace DkLaw.D.B20090992705
open DkLaw

def law : Law :=
  ⟨"B20090992705", "/eli/retsinfo/2009/9927", "BEKH",
   "Bestemmelser om anmeldelse, registrering og afmelding af private flyvepladser (BL 3-7, udgave 2, 24. november 2009)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090992705
