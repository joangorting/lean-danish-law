import DkLaw.Basic

namespace DkLaw.D.B20220085805
open DkLaw

def law : Law :=
  ⟨"B20220085805", "/eli/lta/2022/858", "BEKH",
   "Bekendtgørelse om behandling af professionelle sportsudøvere eller personer fra fremmede militære styrker, der opholder sig i her i landet i en kortere periode", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 5, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220085805
