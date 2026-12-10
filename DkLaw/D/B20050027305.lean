import DkLaw.Basic

namespace DkLaw.D.B20050027305
open DkLaw

def law : Law :=
  ⟨"B20050027305", "/eli/lta/2005/273", "BEKH",
   "Bekendtgørelse for Grønland om solvens og driftsplaner for forsikringsselskaber", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050027305
