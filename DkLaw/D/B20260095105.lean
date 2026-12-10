import DkLaw.Basic

namespace DkLaw.D.B20260095105
open DkLaw

def law : Law :=
  ⟨"B20260095105", "/eli/lta/2026/951", "BEKH",
   "Bekendtgørelse om fastsættelse af isafgift for 2027", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260095105
