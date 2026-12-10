import DkLaw.Basic

namespace DkLaw.D.B20040037005
open DkLaw

def law : Law :=
  ⟨"B20040037005", "/eli/lta/2004/370", "BEKH",
   "Bekendtgørelse om fastsættelse af tillæg i medfør af tjenestemandspensionslovens § 6, stk. 4, 1. pkt.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040037005
