import DkLaw.Basic

namespace DkLaw.D.B19990014805
open DkLaw

def law : Law :=
  ⟨"B19990014805", "/eli/lta/1999/148", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om støtte til smør, der sælges til nedsat pris til væbnede styrker og dermed ligestillede enheder", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990014805
