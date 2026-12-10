import DkLaw.Basic

namespace DkLaw.D.B20010072205
open DkLaw

def law : Law :=
  ⟨"B20010072205", "/eli/lta/2001/722", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om ansættelse af EF-statsborgere i staten, folkeskolen og folkekirken på tilsvarende vilkår som tjenestemænd og bekendtgørelse om ansættelse af EFTA-stats", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010072205
