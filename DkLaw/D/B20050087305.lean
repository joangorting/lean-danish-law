import DkLaw.Basic

namespace DkLaw.D.B20050087305
open DkLaw

def law : Law :=
  ⟨"B20050087305", "/eli/lta/2005/873", "BEKH",
   "Bekendtgørelse om betaling af værdiansættelsesnævnets afgørelser", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050087305
