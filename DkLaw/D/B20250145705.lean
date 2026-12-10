import DkLaw.Basic

namespace DkLaw.D.B20250145705
open DkLaw

def law : Law :=
  ⟨"B20250145705", "/eli/lta/2025/1457", "BEKH",
   "Bekendtgørelse om gebyrer for ekspedition af Udbetaling Danmarks opgaver i forbindelse med tilbagebetaling af stats- og studielån og opkrævningen af krav om tilbagebetaling af for meget udbetalt uddan", "SU-gebyrbekendtgørelsen",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250145705
