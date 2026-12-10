import DkLaw.Basic

namespace DkLaw.D.B19720000405
open DkLaw

def law : Law :=
  ⟨"B19720000405", "/eli/lta/1972/4", "BEKH",
   "Bekendtgørelse om stadfæstelse af bevillinger m.m.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19720000405
