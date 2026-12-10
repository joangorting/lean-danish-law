import DkLaw.Basic

namespace DkLaw.D.B20200930705
open DkLaw

def law : Law :=
  ⟨"B20200930705", "/eli/retsinfo/2020/9307", "BEKH",
   "BL 3-8 Bestemmelser om etablering, drift og tekniske krav til helikopterflyvepladser Udgave 3, 13. maj 2020", "BL 3-8",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200930705
