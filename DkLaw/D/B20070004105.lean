import DkLaw.Basic

namespace DkLaw.D.B20070004105
open DkLaw

def law : Law :=
  ⟨"B20070004105", "/eli/lta/2007/41", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om samarbejde mellem menighedsråd om ændring af budgetproceduren m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070004105
