import DkLaw.Basic

namespace DkLaw.D.B20120081105
open DkLaw

def law : Law :=
  ⟨"B20120081105", "/eli/lta/2012/811", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om bedømmelse af ansøgere til lederstillinger i den kommunale tandpleje", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120081105
