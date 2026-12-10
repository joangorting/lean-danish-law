import DkLaw.Basic

namespace DkLaw.D.B20030118805
open DkLaw

def law : Law :=
  ⟨"B20030118805", "/eli/lta/2003/1188", "BEKH",
   "Bekendtgørelse om klager inden for lov om maritime uddannelser", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030118805
