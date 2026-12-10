import DkLaw.Basic

namespace DkLaw.D.B20200930905
open DkLaw

def law : Law :=
  ⟨"B20200930905", "/eli/retsinfo/2020/9309", "BEKH",
   "BL 6-01 Bestemmelser om flyvebesætninger i civil luftfart, som ikke er omfattet af EU-FCL Udgave 2, 1. juli 2020", "BL 6-01",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200930905
