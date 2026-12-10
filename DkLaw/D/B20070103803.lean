import DkLaw.Basic

namespace DkLaw.D.B20070103803
open DkLaw

def law : Law :=
  ⟨"B20070103803", "/eli/lta/2007/1038", "ANDH",
   "Anordning om ophævelse af anordning nr. 49 af 21. Januar 1921 om præstevielse af teologiske kandidater i visse tilfælde", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070103803
