import DkLaw.Basic

namespace DkLaw.D.B19930118105
open DkLaw

def law : Law :=
  ⟨"B19930118105", "/eli/lta/1993/1181", "BEKH",
   "Bekendtgørelse om gebyr for udlevering af oplysning vedrørende fonde og visse foreninger", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930118105
