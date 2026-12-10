import DkLaw.Basic

namespace DkLaw.D.B20040070305
open DkLaw

def law : Law :=
  ⟨"B20040070305", "/eli/lta/2004/703", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om prioriterede virksomheder m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040070305
