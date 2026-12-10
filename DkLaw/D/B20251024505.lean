import DkLaw.Basic

namespace DkLaw.D.B20251024505
open DkLaw

def law : Law :=
  ⟨"B20251024505", "/eli/retsinfo/2025/10245", "BEKH",
   "BL 6-08 Bestemmelser om radiocertifikater for betjening af radioanlæg i luftfartsradiotjeneste m.m. Udgave 5, 24. november 2025", "BL 6-08, 5. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20251024505
