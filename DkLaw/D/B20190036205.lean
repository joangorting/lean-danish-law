import DkLaw.Basic

namespace DkLaw.D.B20190036205
open DkLaw

def law : Law :=
  ⟨"B20190036205", "/eli/lta/2019/362", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fund af lavpatogen aviær influenza ved Brenderup i Middelfart kommune", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190036205
