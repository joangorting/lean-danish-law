import DkLaw.Basic

namespace DkLaw.D.B20260080905
open DkLaw

def law : Law :=
  ⟨"B20260080905", "/eli/lta/2026/809", "BEKH",
   "Bekendtgørelse om undtagelse fra regulering for Den Europæiske Investeringsbanks virke i Grønland", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260080905
