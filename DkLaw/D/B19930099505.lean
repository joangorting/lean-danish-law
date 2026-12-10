import DkLaw.Basic

namespace DkLaw.D.B19930099505
open DkLaw

def law : Law :=
  ⟨"B19930099505", "/eli/lta/1993/995", "BEKH",
   "Bekendtgørelse om den færøske registreringsmyndigheds takster for sparekasser og andelskasser.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930099505
