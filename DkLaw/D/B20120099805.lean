import DkLaw.Basic

namespace DkLaw.D.B20120099805
open DkLaw

def law : Law :=
  ⟨"B20120099805", "/eli/lta/2012/998", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om auktion over landsdækkende tilladelse til anvendelse af radiofrekvenser i radiofrekvensbåndet 3410-3800 MHz", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120099805
