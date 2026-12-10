import DkLaw.Basic

namespace DkLaw.D.B20100173005
open DkLaw

def law : Law :=
  ⟨"B20100173005", "/eli/lta/2010/1730", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om opgørelse af begrænsning af tab på næringsaktier", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100173005
