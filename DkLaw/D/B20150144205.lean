import DkLaw.Basic

namespace DkLaw.D.B20150144205
open DkLaw

def law : Law :=
  ⟨"B20150144205", "/eli/lta/2015/1442", "BEKH",
   "Bekendtgørelse om anvendelse af blanketter i forbindelse med syn og skøn", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150144205
