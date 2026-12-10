import DkLaw.Basic

namespace DkLaw.D.B20250089305
open DkLaw

def law : Law :=
  ⟨"B20250089305", "/eli/lta/2025/893", "BEKH",
   "Bekendtgørelse om kommuners og regioners indberetning af oplysninger om alkoholbehandling og om patienter i integreret behandling af en psykisk lidelse og en samtidig rusmiddelproblematik til Sundheds", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250089305
