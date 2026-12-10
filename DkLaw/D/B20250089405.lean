import DkLaw.Basic

namespace DkLaw.D.B20250089405
open DkLaw

def law : Law :=
  ⟨"B20250089405", "/eli/lta/2025/894", "BEKH",
   "Bekendtgørelse om kommuners og regioners indberetning af oplysninger om lægelig stofmisbrugsbehandling og om patienter i integreret behandling af en psykisk lidelse og en samtidig rusmiddelproblematik", "",
   (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250089405
