import DkLaw.Basic

namespace DkLaw.D.B20250058605
open DkLaw

def law : Law :=
  ⟨"B20250058605", "/eli/lta/2025/586", "BEKH",
   "Bekendtgørelse om tærskel for indberetning af ledende medarbejderes transaktioner", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250058605
