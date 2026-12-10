import DkLaw.Basic

namespace DkLaw.D.B20040041505
open DkLaw

def law : Law :=
  ⟨"B20040041505", "/eli/lta/2004/415", "BEKH",
   "Bekendtgørelse for Færøerne om foreløbig ordning vedrørende måleteknisk kontrol", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040041505
