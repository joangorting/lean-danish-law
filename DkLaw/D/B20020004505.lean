import DkLaw.Basic

namespace DkLaw.D.B20020004505
open DkLaw

def law : Law :=
  ⟨"B20020004505", "/eli/lta/2002/45", "BEKH",
   "Bekendtgørelse for Færøerne om mægling i sager om separation og skilsmisse", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020004505
