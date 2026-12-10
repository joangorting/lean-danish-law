import DkLaw.Basic

namespace DkLaw.D.B20090104105
open DkLaw

def law : Law :=
  ⟨"B20090104105", "/eli/lta/2009/1041", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fredning af »Gammelmose« i Vangede by, Gentofte Sogn.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090104105
