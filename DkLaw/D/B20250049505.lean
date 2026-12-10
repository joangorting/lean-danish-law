import DkLaw.Basic

namespace DkLaw.D.B20250049505
open DkLaw

def law : Law :=
  ⟨"B20250049505", "/eli/lta/2025/495", "BEKH",
   "Bekendtgørelse om Håndbog om opfyldelse af bæredygtighedskrav og krav til besparelse af drivhusgasemissioner for biomassebrændsler og flydende biobrændsler til energiformål (HB 2021)", "Håndbogsbekendtgørelsen",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250049505
