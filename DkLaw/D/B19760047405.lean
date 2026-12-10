import DkLaw.Basic

namespace DkLaw.D.B19760047405
open DkLaw

def law : Law :=
  ⟨"B19760047405", "/eli/lta/1976/474", "BEKH",
   "Bekendtgørelse om anvendelse af disciplinarmidler over for civile værnepligtige", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19760047405
