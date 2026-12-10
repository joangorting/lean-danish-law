import DkLaw.Basic

namespace DkLaw.D.B20050024205
open DkLaw

def law : Law :=
  ⟨"B20050024205", "/eli/lta/2005/242", "BEKH",
   "Bekendtgørelse om ophævelse af forskellige bekendtgørelser udstedt i henhold til færdselsloven", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050024205
