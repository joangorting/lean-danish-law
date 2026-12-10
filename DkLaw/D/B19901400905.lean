import DkLaw.Basic

namespace DkLaw.D.B19901400905
open DkLaw

def law : Law :=
  ⟨"B19901400905", "/eli/retsinfo/1990/14009", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om Dallund Sø Vildtreservat", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19901400905
