import DkLaw.Basic

namespace DkLaw.D.B20040083805
open DkLaw

def law : Law :=
  ⟨"B20040083805", "/eli/lta/2004/838", "BEKH",
   "Bekendtgørelse for Færøerne om betaling for afskrifter og fotokopier, der udleveres i henhold til lov om offentlighed i forvaltningen", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040083805
