import DkLaw.Basic

namespace DkLaw.D.B20090056505
open DkLaw

def law : Law :=
  ⟨"B20090056505", "/eli/lta/2009/565", "BEKH",
   "Bekendtgørelse om ophævelse af diverse bekendtgørelser udstedt i henhold til skovloven", "",
   (.node .leaf "1" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090056505
