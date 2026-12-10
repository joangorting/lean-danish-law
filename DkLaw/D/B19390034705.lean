import DkLaw.Basic

namespace DkLaw.D.B19390034705
open DkLaw

def law : Law :=
  ⟨"B19390034705", "/eli/lta/1939/347", "BEKH",
   "Bekendtgørelse angaaende Bestemmelser for ekstraordinær Indkvartering (Indkvarteringsbekendtgørelse)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19390034705
