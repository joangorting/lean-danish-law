import DkLaw.Basic

namespace DkLaw.D.B20020069905
open DkLaw

def law : Law :=
  ⟨"B20020069905", "/eli/lta/2002/699", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om EF-direktiv om tilladeligt lydeffektniveau og lydtrykniveau på førerpladsen for tårnkraner", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020069905
