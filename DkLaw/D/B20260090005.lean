import DkLaw.Basic

namespace DkLaw.D.B20260090005
open DkLaw

def law : Law :=
  ⟨"B20260090005", "/eli/lta/2026/900", "BEKH",
   "Bekendtgørelse om byer omfattet af § 2 a i lov om detailsalg fra butikker m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260090005
