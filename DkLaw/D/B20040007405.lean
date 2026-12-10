import DkLaw.Basic

namespace DkLaw.D.B20040007405
open DkLaw

def law : Law :=
  ⟨"B20040007405", "/eli/lta/2004/74", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fastsættelse af den øvre grænse for det samlede udtagne areal inden for de særligt følsomme landbrugsområder (SFL-områder)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040007405
