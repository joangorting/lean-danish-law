import DkLaw.Basic

namespace DkLaw.D.B20220106105
open DkLaw

def law : Law :=
  ⟨"B20220106105", "/eli/lta/2022/1061", "BEKH",
   "Bekendtgørelse om opgørelsen af den særlige tilskudsordning for 2022", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220106105
