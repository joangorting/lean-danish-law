import DkLaw.Basic

namespace DkLaw.D.B20060104005
open DkLaw

def law : Law :=
  ⟨"B20060104005", "/eli/lta/2006/1040", "BEKH",
   "Bekendtgørelse om tingstederne for landsretterne", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060104005
