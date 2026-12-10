import DkLaw.Basic

namespace DkLaw.D.B20250166005
open DkLaw

def law : Law :=
  ⟨"B20250166005", "/eli/lta/2025/1660", "BEKH",
   "Bekendtgørelse om delegation til Sundhedsstyrelsen af adgangen til udstedelse af bekendtgørelser efter lov om autorisation af sundhedspersoner og om sundhedsfaglig virksomhed", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250166005
