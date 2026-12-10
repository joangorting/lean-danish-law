import DkLaw.Basic

namespace DkLaw.D.B20240050405
open DkLaw

def law : Law :=
  ⟨"B20240050405", "/eli/lta/2024/504", "BEKH",
   "Bekendtgørelse om Nævnet for Helbredsbedømmelser i Tjenestemandssager (Helbredsnævnet)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240050405
