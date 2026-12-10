import DkLaw.Basic

namespace DkLaw.D.B20090103805
open DkLaw

def law : Law :=
  ⟨"B20090103805", "/eli/lta/2009/1038", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om tilskud til investeringer i fiskerihavne og landingssteder", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090103805
