import DkLaw.Basic

namespace DkLaw.D.B20240004405
open DkLaw

def law : Law :=
  ⟨"B20240004405", "/eli/lta/2024/44", "BEKH",
   "Bekendtgørelse om stadfæstelse af bevillinger m.m.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240004405
