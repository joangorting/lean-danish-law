import DkLaw.Basic

namespace DkLaw.D.B20240158705
open DkLaw

def law : Law :=
  ⟨"B20240158705", "/eli/lta/2024/1587", "BEKH",
   "Bekendtgørelse om betaling af gebyr for behandling af sager efter skovloven", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240158705
