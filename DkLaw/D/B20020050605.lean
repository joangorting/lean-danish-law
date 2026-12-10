import DkLaw.Basic

namespace DkLaw.D.B20020050605
open DkLaw

def law : Law :=
  ⟨"B20020050605", "/eli/lta/2002/506", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om landsretspræsidenternes tilsyn med tinglysningsregistrene", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020050605
