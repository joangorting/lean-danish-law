import DkLaw.Basic

namespace DkLaw.D.B20100116005
open DkLaw

def law : Law :=
  ⟨"B20100116005", "/eli/lta/2010/1160", "BEKH",
   "Bekendtgørelse om godkendelse af oplysningsskema efter kreditaftalelovens § 7 a", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100116005
