import DkLaw.Basic

namespace DkLaw.D.B19670047105
open DkLaw

def law : Law :=
  ⟨"B19670047105", "/eli/lta/1967/471", "BEKH",
   "Bekendtgørelse om bjærgeløn m.v. for bortdrevne sømærker.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19670047105
