import DkLaw.Basic

namespace DkLaw.D.B19940074305
open DkLaw

def law : Law :=
  ⟨"B19940074305", "/eli/lta/1994/743", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (kontrolopgaver vedrørende arveafgiftsberegning)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940074305
