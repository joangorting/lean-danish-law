import DkLaw.Basic

namespace DkLaw.D.B20261034605
open DkLaw

def law : Law :=
  ⟨"B20261034605", "/eli/retsinfo/2026/10346", "BEKH",
   "BL 3-10 Bestemmelser om afmærkning af luftfartshindringer mv. Udgave 4, 30. november 2026", "BL 3-10, 4. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20261034605
