import DkLaw.Basic

namespace DkLaw.D.B19880055105
open DkLaw

def law : Law :=
  ⟨"B19880055105", "/eli/lta/1988/551", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om indførsel af varer m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19880055105
