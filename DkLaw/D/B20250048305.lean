import DkLaw.Basic

namespace DkLaw.D.B20250048305
open DkLaw

def law : Law :=
  ⟨"B20250048305", "/eli/lta/2025/483", "BEKH",
   "Bekendtgørelse om håndbog om dokumentation for reduktion af drivhusgasser fra transportsektoren m.v. (HB 2025.1)", "Håndbogsbekendtgørelsen for transport",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250048305
