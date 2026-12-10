import DkLaw.Basic

namespace DkLaw.D.B20250158405
open DkLaw

def law : Law :=
  ⟨"B20250158405", "/eli/lta/2025/1584", "BEKH",
   "Bekendtgørelse om mulighed for fremstilling af cannabisslutprodukter på apoteksfilialer", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250158405
