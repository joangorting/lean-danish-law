import DkLaw.Basic

namespace DkLaw.D.B20220107905
open DkLaw

def law : Law :=
  ⟨"B20220107905", "/eli/lta/2022/1079", "BEKH",
   "Bekendtgørelse om krav om anvendelse af personer under oplæring i offentlige kontrakter", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220107905
