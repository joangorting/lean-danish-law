import DkLaw.Basic

namespace DkLaw.D.B20040083905
open DkLaw

def law : Law :=
  ⟨"B20040083905", "/eli/lta/2004/839", "BEKH",
   "Bekendtgørelse for Færøerne af forvaltningsloven", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040083905
