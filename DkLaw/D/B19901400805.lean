import DkLaw.Basic

namespace DkLaw.D.B19901400805
open DkLaw

def law : Law :=
  ⟨"B19901400805", "/eli/retsinfo/1990/14008", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om Holstebro vildtreservat", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19901400805
