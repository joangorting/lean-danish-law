import DkLaw.Basic

namespace DkLaw.D.B20040084005
open DkLaw

def law : Law :=
  ⟨"B20040084005", "/eli/lta/2004/840", "BEKH",
   "Bekendtgørelse for Færøerne om betaling for afskrifter og fotokopier, der udleveres i henhold til forvaltningsloven", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040084005
