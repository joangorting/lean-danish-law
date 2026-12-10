import DkLaw.Basic

namespace DkLaw.D.B19710055605
open DkLaw

def law : Law :=
  ⟨"B19710055605", "/eli/lta/1971/556", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende Den internationale valutafond)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19710055605
