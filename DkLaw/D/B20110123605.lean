import DkLaw.Basic

namespace DkLaw.D.B20110123605
open DkLaw

def law : Law :=
  ⟨"B20110123605", "/eli/lta/2011/1236", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om statsgaranti for lån til yngre jordbrugere m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110123605
