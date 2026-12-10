import DkLaw.Basic

namespace DkLaw.D.B19890023405
open DkLaw

def law : Law :=
  ⟨"B19890023405", "/eli/lta/1989/234", "BEKH",
   "Bekendtgørelse om depositum ved de videregående uddannelser under Kulturministeriet", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19890023405
