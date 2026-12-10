import DkLaw.Basic

namespace DkLaw.D.B20020045605
open DkLaw

def law : Law :=
  ⟨"B20020045605", "/eli/lta/2002/456", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om driftsforskrifter for regelmæssig og ikke-regelmæssig, offentlig lufttrafik", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020045605
