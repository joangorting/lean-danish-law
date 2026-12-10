import DkLaw.Basic

namespace DkLaw.D.A20040083729
open DkLaw

def law : Law :=
  ⟨"A20040083729", "/eli/lta/2004/837", "LBKH",
   "Bekendtgørelse for Færøerne af lov om offentlighed i forvaltningen (Offentlighedsloven)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20040083729
