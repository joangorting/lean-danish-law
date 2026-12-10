import DkLaw.Basic

namespace DkLaw.D.B20110003505
open DkLaw

def law : Law :=
  ⟨"B20110003505", "/eli/lta/2011/35", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om tilskud til fremme af energieffektiviteten i erhvervsfiskeriet og akvakultursektoren", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110003505
