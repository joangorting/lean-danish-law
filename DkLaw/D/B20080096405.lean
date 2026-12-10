import DkLaw.Basic

namespace DkLaw.D.B20080096405
open DkLaw

def law : Law :=
  ⟨"B20080096405", "/eli/lta/2008/964", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om kommunernes deltagelse i finansieringen af tilvejebringelsen og driften af indkvarteringssteder for visse udlændinge, herunder statens adgang til at yd", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080096405
