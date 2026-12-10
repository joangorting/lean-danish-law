import DkLaw.Basic

namespace DkLaw.D.B19930103905
open DkLaw

def law : Law :=
  ⟨"B19930103905", "/eli/lta/1993/1039", "BEKH",
   "Bekendtgørelse om forlængelse af friamtsregulativ for Københavns Amt", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930103905
