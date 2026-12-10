import DkLaw.Basic

namespace DkLaw.D.B20020080205
open DkLaw

def law : Law :=
  ⟨"B20020080205", "/eli/lta/2002/802", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forbud mod transport af fjerkræ samt om ophævelse af bekendtgørelse om forbud mod afholdelse af markeder for fjerkræ og samling af fjerkræ", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020080205
