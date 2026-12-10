import DkLaw.Basic

namespace DkLaw.D.B20070002905
open DkLaw

def law : Law :=
  ⟨"B20070002905", "/eli/lta/2007/29", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om afgørelser fra told- og skatteforvaltningen, der ikke kan påklages til Skatteministeriet.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070002905
