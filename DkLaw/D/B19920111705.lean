import DkLaw.Basic

namespace DkLaw.D.B19920111705
open DkLaw

def law : Law :=
  ⟨"B19920111705", "/eli/lta/1992/1117", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse af regler om indførsel af ål fra europæiske lande", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920111705
