import DkLaw.Basic

namespace DkLaw.D.B20060117405
open DkLaw

def law : Law :=
  ⟨"B20060117405", "/eli/lta/2006/1174", "BEKH",
   "Bekendtgørelse om nedsættelse af fredningsnævn", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060117405
