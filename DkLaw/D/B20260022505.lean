import DkLaw.Basic

namespace DkLaw.D.B20260022505
open DkLaw

def law : Law :=
  ⟨"B20260022505", "/eli/lta/2026/225", "BEKH",
   "Bekendtgørelse om overførsel af kompetence fra Justitsministeriets departement til Styrelsen for Danmarks Fængsler i sager om fuldbyrdelse af visse strafferetlige afgørelser i EU", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260022505
