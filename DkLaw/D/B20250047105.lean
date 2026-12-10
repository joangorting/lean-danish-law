import DkLaw.Basic

namespace DkLaw.D.B20250047105
open DkLaw

def law : Law :=
  ⟨"B20250047105", "/eli/lta/2025/471", "BEKH",
   "Bekendtgørelse om definitioner og kriterier i relation til miljøskadebegrebet samt om afhjælpning af visse miljøskader", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250047105
